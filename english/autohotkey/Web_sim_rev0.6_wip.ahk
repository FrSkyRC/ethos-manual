#Requires AutoHotkey v2.0
#SingleInstance Force ; Replace any older hidden instance immediately
SetTitleMatchMode(2)  ; Allow partial title matches
#Include ImagePut.ahk

SetKeyDelay 250, 30

; Define the wizard language dialog scroll offsets using a Map
scrollOffsets := Map(
    "DE", -1,
    "EN",  0,
    "ES",  1,
    "FR",  2,
    "IT",  4
)

class UI {
    ; Standard clicks: [x, y]
    static WizardPageBtn       := [870, 89]
    static WizardNameEnterBtn  := [870, 885]
    static MainMenuPanelsBtn   := [1510, 146]
    static MainMenuUploadBtn   := [1560, 146]
    static MainMenuDocoBtn     := [1810, 146]
    static RemoveAllSensorsBtn := [1430, 688]
    static CloseChangelogBtn   := [1285, 943] ;
    static WizardLangOkBtn     := [672, 709]
    static CtrlPanelEnterBtn := [1564, 812]

    ; Drags: [startX, startY, endX, endY, speed]
    static DebugConsoleDown := [1070, 190, 561, 1064, 10]
    static ExplorerDown     := [140, 640, 1840, 840, 10]
}

configFile := "config_web_sim.ini"

; Read paths and settings from the INI file
appPath         := IniRead(configFile, "Paths", "WebSimPath")
ScreenshotsPath := IniRead(configFile, "Paths", "ScreenshotsPath")
lang            := StrUpper(Trim(IniRead(configFile, "Lang", "WizardLanguage", "EN")))
mname           := IniRead(configFile, "Lang", "ModelName")

appName := "chrome.exe"

if ProcessExist(appName) {
    ProcessClose(appName)
    MsgBox("Closed " . appName, "Status", 64)
}

; Delete previous screenshots from this script
FileDelete(ScreenshotsPath . "\websim-*.png")

try {
    ; Inject --new-window and 100% scale factor right after chrome.exe
    launchCmd := StrReplace(appPath, "chrome.exe", "chrome.exe --new-window --force-device-scale-factor=1", , , 1)
    Run(launchCmd)

    Sleep(5000)

    ; --- Resize and snap window ---
    targetTitle := "Ethos Online"
    if WinWait(targetTitle, , 10) {
        WinRestore(targetTitle)
        WinActivate(targetTitle)
        Sleep(100)

        ; Snap the visible top-left corner to (0, 0) with visible size 1900x1060
        MoveWindowVisual(0, 0, 1900, 1060, targetTitle)

        ; Give the simulator 70s to load and redraw at the new resolution
        ;Sleep(70000)

        ; wait for the ok button to appear
        WaitForSimulatorReady(targetX := 698, targetY := 698, expectedColor := 0xFFB23A, timeoutMs := 120000)

        ; --- Screenshot 1: Startup page ---
        targetPath := ScreenshotsPath . "\websim-reset=all.png"
        CaptureActiveWindow(targetPath)

        ; Open language dialog and scroll to configured offset
        Click 690, 636
        Sleep(250)

        offset := scrollOffsets.Get(lang, 0)
        if (offset > 0) {
            Send "{WheelDown " offset "}"
        } else if (offset < 0) {
            Send "{WheelUp " Abs(offset) "}"
        }
        Sleep(500)

        ; Move to the control panel Enter button, let hover register, and press
        MouseMove(UI.CtrlPanelEnterBtn[1], UI.CtrlPanelEnterBtn[2])
        Sleep(100)
        Click "Down"
        Sleep(60)
        Click "Up"
        Sleep(2000)

        ; --- Screenshot 2: Wizard language selected ---
        targetPath := ScreenshotsPath . "\websim-wizard-language.png"
        CaptureActiveWindow(targetPath)

        Click(UI.WizardLangOkBtn*)
        Sleep(2000)

        ; --- Screenshot 3: Wizard language confirmed ---
        targetPath := ScreenshotsPath . "\websim-wizard-language-ok.png"
        CaptureActiveWindow(targetPath)

        ; *** Clean up and exit ***
        MsgBox("Script has completed.")
        ExitApp()
    }
}

Esc::ExitApp()

CaptureActiveWindow(outputPath, topOffset := 121, cropW := 1900, cropH := 939, trim := 2) {
    if FileExist(outputPath) {
        FileDelete(outputPath)
    }

    try {
        GetTrueWinPos(WinExist("A"), &winX, &winY, &winW, &winH)
        ; Shift X right by 2px, shrink width by 4px (left + right), and shrink height by 2px (bottom)
        ImagePutFile([winX + trim, winY + topOffset, cropW - (trim * 2), cropH - trim], outputPath)
    } catch Error as err {
        MsgBox("Failed to capture screenshot.`n`nInternal Error: " err.Message, "Capture Error", "Iconx")
        return false
    }

    if !FileExist(outputPath) {
        MsgBox("Failed to capture screenshot.`n`nThe file was not created at:`n" outputPath, "File Missing Error", "Iconx")
        return false
    }

    return true
}


/**
 * Moves and resizes a window so its visible outer edges match targetX, targetY, targetW, targetH,
 * automatically compensating for invisible Windows 10/11 resize borders at any DPI scaling.
 */
MoveWindowVisual(targetX, targetY, targetW, targetH, winTitle) {
    hwnd := WinExist(winTitle)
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
}

/**
 * Queries Desktop Window Manager (DWM) for the true visual bounds of a window.
 */
GetTrueWinPos(hwnd, &x, &y, &w, &h) {
    rect := Buffer(16, 0)
    ; 9 = DWMWA_EXTENDED_FRAME_BOUNDS
    if DllCall("dwmapi\DwmGetWindowAttribute", "Ptr", hwnd, "UInt", 9, "Ptr", rect, "UInt", 16) = 0 {
        x := NumGet(rect, 0, "Int")
        y := NumGet(rect, 4, "Int")
        w := NumGet(rect, 8, "Int") - x
        h := NumGet(rect, 12, "Int") - y
    } else {
        WinGetPos(&x, &y, &w, &h, hwnd)
    }
}

WaitForSimulatorReady(targetX := 950, targetY := 500, expectedColor := 0x1E1E1E, timeoutMs := 30000) {
    ; Ensure coordinates are relative to the active Chrome window
    CoordMode("Pixel", "Window")
    
    startTime := A_TickCount
    
    Loop {
        ; 1. Exit early if it takes too long (prevents an infinite hang)
        if (A_TickCount - startTime > timeoutMs) {
            throw Error("Timed out waiting for the Ethos simulator to become ready.")
        }
        
        ; 2. Check if the Chrome window is still open and active
        if !WinActive("ahk_exe chrome.exe") {
            Sleep(250)
            continue
        }
        
        ; 3. Check if the target pixel matches the loaded UI color
        currentColor := PixelGetColor(targetX, targetY)
        if (currentColor = expectedColor) {
            Sleep(300) ; Brief buffer for any final fade-in animation
            return true
        }
        
        ; 4. Pause briefly so the loop doesn't spike CPU usage
        Sleep(250)
    }
}


; Example usage: Wait for a specific button/UI pixel at (950, 500) to turn dark gray
if WaitForSimulatorReady(698, 698, 0xFFB23A) {
    MsgBox("Simulator is ready for input!")
}






TypeSlowly(text, delay := 250) {
    for char in StrSplit(text) {
        SendText(char)
        Sleep(delay)
    }
}

