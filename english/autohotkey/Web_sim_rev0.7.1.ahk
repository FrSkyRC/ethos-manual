#Requires AutoHotkey v2.0
#SingleInstance Force
SetTitleMatchMode(2)
#Include ImagePut.ahk

; Ethos Online screenshot capture
; rev0.6 - one script for native Windows 11 and Windows 11 in Parallels.
;
; Keep ImagePut.ahk beside this script. The INI file is read from the
; same directory as this script.
;
; The simulator window uses a fixed configured size in both environments.
; The Windows display must be large enough; this script does not scale down.

SetKeyDelay(250, 30)
CoordMode("Mouse", "Client")
CoordMode("Pixel", "Window")

; Request per-monitor DPI awareness before measuring or moving windows.
; Failure is non-fatal: Windows may already have assigned a DPI context.
try DllCall("SetProcessDpiAwarenessContext", "Ptr", -4, "Int")

; -------------------- Script settings --------------------
; Edit the requested simulator window size here, not in the INI file.
; The simulator window size is fixed in both environments.
; Ensure the Windows display resolution is large enough.
SIM_WINDOW_WIDTH  := 1900
SIM_WINDOW_HEIGHT := 1060
CHROME_TOP_OFFSET := 121

; -------------------- Configuration --------------------

configFile := A_ScriptDir "\config_web_sim.ini"
if !FileExist(configFile)
    throw Error("Configuration file not found:`n" configFile)

appPath         := IniRead(configFile, "Paths", "WebSimPath", "")
ScreenshotsPath := IniRead(configFile, "Paths", "ScreenshotsPath", "")
lang            := StrUpper(Trim(IniRead(configFile, "Lang", "RadioLanguage", "EN")))
mname           := IniRead(configFile, "Lang", "ModelName", "")

if (appPath = "")
    throw Error("WebSimPath is missing from the [Paths] section of the INI file.")
if (ScreenshotsPath = "")
    throw Error("ScreenshotsPath is missing from the [Paths] section of the INI file.")

scrollOffsets := Map(
    "DE", -1,
    "EN",  0,
    "ES",  1,
    "FR",  2,
    "IT",  4
)
if !scrollOffsets.Has(lang)
    throw Error("Unsupported RadioLanguage value: " lang)

DirCreate(ScreenshotsPath)

; Start each run with a clean set of websim output files.
; Delete every file whose name begins with "websim", regardless of extension.
; Files with other names and all subdirectories are left untouched.
Loop Files, ScreenshotsPath "\websim*" {
    if !InStr(A_LoopFileAttrib, "D")
        FileDelete(A_LoopFileFullPath)
}

outputFiles := [
    ScreenshotsPath "\websim-reset=all.png",
    ScreenshotsPath "\websim-radio-language.png",
    ScreenshotsPath "\websim-radio-language-ok.png"
]

; -------------------- UI coordinates --------------------
; Mouse coordinates retain the original AutoHotkey client-area reference.
; Pixel readiness coordinates use the window reference, as in rev0.5b.
; Coordinates are authored for a 1900 x 1060 visible Chrome window.
; The window is fixed-size; coordinates are not scaled.

class UI {
    static readyPixel          := [698, 698]
    static wizardPageBtn       := [870, 89]
    static WizardNameEnterBtn  := [870, 885]
    static MainMenuPanelsBtn   := [1510, 146]
    static MainMenuUploadBtn   := [1560, 146]
    static MainMenuDocoBtn     := [1810, 146]
    static RemoveAllSensorsBtn := [1430, 688]
    static CloseChangelogBtn   := [1285, 943]
    static radioLangOkBtn      := [672, 709]
    static radioLangDialogBtn  := [690, 636]
    static CtrlPanelEnterBtn   := [1564, 812]
}

; -------------------- Fixed display sizing --------------------

baseWidth  := SIM_WINDOW_WIDTH
baseHeight := SIM_WINDOW_HEIGHT
;chromeTopOffset := CHROME_TOP_OFFSET

MonitorGet(1, &monLeft, &monTop, &monRight, &monBottom)
availableW := monRight - monLeft
availableH := monBottom - monTop

if (availableW < baseWidth || availableH < baseHeight)
    throw Error("The primary display cannot accommodate the configured "
        . baseWidth " x " baseHeight " simulator window."
        . "`nAvailable display: " availableW " x " availableH
        . "`nIncrease the Windows display resolution before running.")

targetW := baseWidth
targetH := baseHeight

; Fixed window dimensions mean all authored UI coordinates remain unchanged.
ccordScaleX := targetW / SIM_WINDOW_WIDTH
ccordScaleY := targetH / SIM_WINDOW_HEIGHT

targetTitle := "Ethos Online"
targetHwnd := 0

try {
    ; Launch/open the configured simulator URL or Chrome command.
    ; Do not close arbitrary Chrome windows: the user's other Chrome
    ; sessions may contain unrelated work.
    Run(appPath)

    targetHwnd := WinWait(targetTitle, , 30)
    if !targetHwnd
        throw Error("Ethos Online window was not found within 30 seconds.")

    hwndTitle := "ahk_id " targetHwnd
    WinRestore(hwndTitle)
    WinActivate(hwndTitle)

    if !WinWaitActive(hwndTitle, , 10)
        throw Error("Could not activate the Ethos Online window.")

    ; Position and size the visible Chrome frame to the fixed configured size.
    MoveWindowVisual(monLeft, monTop, targetW, targetH, targetHwnd)
    WinActivate(hwndTitle)
    if !WinWaitActive(hwndTitle, , 5)
        throw Error("Ethos Online lost focus after window positioning.")

    ; Wait for the simulator's known ready-state pixel to remain stable.
    WaitForSimulatorReady(UI.readyPixel, 0xFFB238, 120000, targetHwnd)

    ; Allow the transient toast to disappear.
    Sleep(3500)

    ; Screenshot : startup/reset page.
    targetPath := ScreenshotsPath . "\websim-reset=all.png"
    CaptureWindow(targetHwnd, targetPath, 0)

    ; Open the radio-language dialog.
    ClickAt(UI.radioLangDialogBtn)
    Sleep(250)

    offset := scrollOffsets[lang]
    if (offset > 0)
        Send("{WheelDown " offset "}")
    else if (offset < 0)
        Send("{WheelUp " Abs(offset) "}")
    Sleep(500)

    ; Enter the control panel, preserving the original press/release action.
    ;MoveTo(UI.CtrlPanelEnterBtn)
    ;MoveTo(UI.CtrlPanelEnterBtn[1], UI.CtrlPanelEnterBtn[2])
    MouseMove(ScaleX(UI.CtrlPanelEnterBtn[1]), ScaleY(UI.CtrlPanelEnterBtn[2]))
    Sleep(100)
    Click("Down")
    Sleep(60)
    Click("Up")
    Sleep(2000)

    ; Screenshot : radio language selected.
    targetPath := ScreenshotsPath . "\websim-radio-language.png"
    CaptureWindow(targetHwnd, targetPath, 0)

    ClickAt(UI.radioLangOkBtn)
    Sleep(2000)

    ; Screenshot : radio language confirmed.
    targetPath := ScreenshotsPath . "\websim-radio-language-ok.png"
    CaptureWindow(targetHwnd, targetPath, 0)

    ; Verify all expected output files exist and are non-empty.
    for filePath in outputFiles {
        if !FileExist(filePath)
            throw Error("Expected screenshot was not created:`n" filePath)
        if (FileGetSize(filePath) = 0)
            throw Error("Screenshot file is empty:`n" filePath)
    }

    MsgBox(
        "Screenshot capture completed successfully."
        . "`n`nEnvironment-independent window size: " targetW " x " targetH
        . "`nRadio language: " lang
        . "`nScreenshots saved to:`n" ScreenshotsPath,
        "Ethos Online capture",
        "Iconi"
    )
} catch Error as err {
    MsgBox(
        "Ethos Online screenshot capture failed."
        . "`n`n" err.Message,
        "Capture error",
        "Iconx"
    )
}

Esc::ExitApp


; -------------------- Helpers --------------------

ScaleX(x) {
    global ccordScaleX
    return Round(x * ccordScaleX)
}

ScaleY(y) {
    global ccordScaleY
    return Round(y * ccordScaleY)
}

ClickAt(pt) {
    Click(ScaleX(pt[1]), ScaleY(pt[2]))
}

MoveTo(pt) {
    MouseMove(ScaleX(pt[1]), ScaleY(pt[2]))
}

/**
 * Capture the known Ethos window, not whichever window happens to be active.
 * cropCoords is an optional [left, top, right, bottom] rectangle relative to
 * the DWM visual top-left. If omitted, capture the full window below the
 * browser chrome using CHROME_TOP_OFFSET.
 */
CaptureWindow(hwnd, outputPath, cropCoords := 0) {
    if !WinExist("ahk_id " hwnd)
        throw Error("The Ethos Online window no longer exists.")

    GetTrueWinPos(hwnd, &winX, &winY, &winW, &winH)

    if (cropCoords = 0) {
        cropX := 0
        cropY := CHROME_TOP_OFFSET
        cropRight := winW
        cropBottom := winH
    } else {
        if !(cropCoords is Array) || cropCoords.Length != 4
            throw Error("CaptureWindow crop must be [left, top, right, bottom].")
        cropX := cropCoords[1]
        cropY := cropCoords[2]
        cropRight := cropCoords[3]
        cropBottom := cropCoords[4]
    }

    cropW := cropRight - cropX
    cropH := cropBottom - cropY

    if (cropX < 0 || cropY < 0 || cropW <= 0 || cropH <= 0
        || cropRight > winW || cropBottom > winH)
        throw Error("Invalid screenshot crop: [" cropX ", " cropY ", "
            . cropRight ", " cropBottom "] for window size "
            . winW " x " winH)

    if FileExist(outputPath)
        FileDelete(outputPath)

    try {
        ImagePutFile([winX + cropX, winY + cropY, cropW, cropH], outputPath)
    } catch Error as err {
        throw Error("Screenshot capture failed for:`n" outputPath
            . "`n`nImagePut error: " err.Message)
    }

    if !FileExist(outputPath)
        throw Error("Screenshot file was not created:`n" outputPath)
    if (FileGetSize(outputPath) = 0)
        throw Error("Screenshot file is empty:`n" outputPath)

    return true
}

/**
 * Move/resize a window so its visible DWM frame matches the requested bounds.
 */
MoveWindowVisual(targetX, targetY, targetW, targetH, hwnd) {
    if !WinExist("ahk_id " hwnd)
        throw Error("Cannot position Ethos Online: window handle is invalid.")

    WinGetPos(&wx, &wy, &ww, &wh, hwnd)
    GetTrueWinPos(hwnd, &vx, &vy, &vw, &vh)

    leftBorder   := vx - wx
    topBorder    := vy - wy
    rightBorder  := (wx + ww) - (vx + vw)
    bottomBorder := (wy + wh) - (vy + vh)

    WinMove(
        targetX - leftBorder,
        targetY - topBorder,
        targetW + leftBorder + rightBorder,
        targetH + topBorder + bottomBorder,
        hwnd
    )

    Sleep(300)
    GetTrueWinPos(hwnd, &actualX, &actualY, &actualW, &actualH)

    ; Small tolerances account for frame rounding and DPI conversion.
    if (Abs(actualW - targetW) > 3 || Abs(actualH - targetH) > 3)
        throw Error("Chrome did not reach the requested visible size."
            . "`nRequested: " targetW " x " targetH
            . "`nActual: " actualW " x " actualH)
}

/**
 * Query Desktop Window Manager for the true visual bounds of a window.
 */
GetTrueWinPos(hwnd, &x, &y, &w, &h) {
    rect := Buffer(16, 0)
    ; DWMWA_EXTENDED_FRAME_BOUNDS = 9.
    if (DllCall("dwmapi\DwmGetWindowAttribute",
        "Ptr", hwnd, "UInt", 9, "Ptr", rect, "UInt", 16) = 0) {
        x := NumGet(rect, 0, "Int")
        y := NumGet(rect, 4, "Int")
        w := NumGet(rect, 8, "Int") - x
        h := NumGet(rect, 12, "Int") - y
    } else {
        WinGetPos(&x, &y, &w, &h, hwnd)
    }
}

/**
 * Wait until the expected simulator pixel matches repeatedly.
 * Pixel coordinates are window-relative. Requiring several consecutive
 * matches avoids accepting a brief/transient loading-state colour.
 */
WaitForSimulatorReady(pt, expectedColor, timeoutMs := 30000, hwnd := 0) {
    targetX := ScaleX(pt[1])
    targetY := ScaleY(pt[2])
    startTime := A_TickCount
    consecutiveMatches := 0
    lastColor := "Not sampled"
    lastError := ""

    while (A_TickCount - startTime <= timeoutMs) {
        if (hwnd && !WinExist("ahk_id " hwnd))
            throw Error("Ethos Online closed while waiting for simulator.")

        if (hwnd && !WinActive("ahk_id " hwnd)) {
            WinActivate("ahk_id " hwnd)
            Sleep(250)
            continue
        }

        try {
            currentColor := PixelGetColor(targetX, targetY)
            lastColor := Format("0x{:06X}", currentColor)
            lastError := ""

            if (ColorWithinTolerance(currentColor, expectedColor, 12)) {
                consecutiveMatches += 1
                if (consecutiveMatches >= 4) {
                    Sleep(300)
                    return true
                }
            } else {
                consecutiveMatches := 0
            }
        } catch Error as err {
            consecutiveMatches := 0
            lastError := err.Message
        }

        Sleep(250)
    }

    throw Error(
        "Timed out waiting for the Ethos simulator."
        . "`n`nExpected colour: "
        . Format("0x{:06X}", expectedColor)
        . "`nActual colour: " lastColor
        . "`nSample coordinates: " targetX ", " targetY
        . "`nConsecutive matches: " consecutiveMatches
        . "`nPixel error: " lastError
    )
}

;
; Checks whether the colour of the readyPixel is within tolerance
ColorWithinTolerance(actual, expected, tolerance := 12) {
    r1 := (actual >> 16) & 0xFF
    g1 := (actual >> 8)  & 0xFF
    b1 := actual & 0xFF

    r2 := (expected >> 16) & 0xFF
    g2 := (expected >> 8)  & 0xFF
    b2 := expected & 0xFF

    return (
        Abs(r1 - r2) <= tolerance
        && Abs(g1 - g2) <= tolerance
        && Abs(b1 - b2) <= tolerance
    )
}

