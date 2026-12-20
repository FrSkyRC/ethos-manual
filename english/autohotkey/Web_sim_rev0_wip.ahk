#Requires AutoHotkey v2.0
#SingleInstance Force ; the older hidden background instance of the script is instantly terminated and replaced by the new one
SetTitleMatchMode(2) ; Allow partial title matches
#Include ImagePut.ahk

; SetKeyDelay Delay, PressDuration (in milliseconds)
; This sets a 100ms delay between keys, and holds each key down for 30ms
SetKeyDelay 250, 30 
;SendMode "Event" ; Forces all standard 'Send' commands to behave like 'SendEvent'

class UI {
    ; Standard clicks: [x, y]
    static WizardPageBtn  := [880, 894]
    static WizardNameEnterBtn  := [880, 894]
    static MainMenuPanelsBtn := [1515, 148]
    static MainMenuUploadBtn := [1564, 148]
    static MainMenuDocoBtn := [1814, 148]
    static RemoveAllSensorsBtn := [1430, 688]
    static CloseChangelogBtn := [1288, 955]

    ; Drags: [startX, startY, endX, endY, speed]
    static DebugConsoleDown  := [1070, 190, 561, 1064, 10]    
    static ExplorerDown  := [140, 640, 1840, 840, 10]    
}








configFile := "config_web_sim.ini"

; Read paths from the INI file
appPath := IniRead(configFile, "Paths", "WebSimPath")
ScreenshotsPath := IniRead(configFile, "Paths", "ScreenshotsPath")

; Read model name from the INI file
mname := IniRead(configFile, "Lang", "ModelName")





appName := "chrome.exe"  ; app's process name

if ProcessExist(appName) {
    ProcessClose(appName)
    MsgBox("Closed " . appName, "Status", 64)
} 

; delete previous screenshots from this script
FileDelete(ScreenshotsPath . "\websim-*.png")

; Run the executable execution loop
try {
    ; Kill all Chrome processes silently and wait until they exit
    ;RunWait "taskkill /F /IM chrome.exe /T",, "Hide"

    ; --- Launch Chrome web browser ---
    ; Launch Chrome at the desired position and size
    ;Run 'chrome.exe --new-window --window-position=-8,0 --window-size=1200,800'
    Run(appPath)
    
    ; Wait for it to load
    Sleep(5000)

    ; --- Close alert if it exists ---
    ;SendEvent("{Tab}{Enter}")
    ;Sleep(300) ; Ensure alert closes

    ; --- Resize window ---
    targetTitle := "Ethos Online"
    if WinWait(targetTitle, , 10) {
        WinRestore(targetTitle) ; Ensure not maximized
        WinActivate(targetTitle) ; Bring to front
        Sleep(100) ; Let activation settle

        ; Use "unset" for X and Y so the window stays put, 
        ; and changes ONLY Width (1800) and Height (1040)
        WinMove(unset, unset, 19200, 1080, targetTitle)
        
        ; Give Windows 60s to redraw the inner interface elements at the
        ; new larger resolution before snapping the screenshot.
        Sleep(70000) 

    ; --- Screenshot web sim startup page  ---
        ; Define the path and name for screenshot
        targetPath := ScreenshotsPath "\websim-reset=all.png"        
        ; Call the standalone save function, it handles its own error messages
        CaptureActiveWindow(targetPath)

        ;Click 690,636 ; click to open language dialog
        ;Sleep(250) ; wait 
        SendEvent "{Enter}" ; ok to language
        Sleep(2000) ; wait 

        MsgBox ("Script has completed.")


        CloseChromeCleanly() {
            ; Get a list of all open Chrome window IDs
            chromeWindows := WinGetList("ahk_exe chrome.exe")

            for hwnd in chromeWindows {
                WinClose(hwnd)
            }

            ; Wait up to 5 seconds for all chrome.exe processes to finish closing
            if !ProcessWaitClose("chrome.exe", 5) {
                ; Optional fallback: force close only if it hangs
                ; while ProcessExist("chrome.exe")
                ;     ProcessClose("chrome.exe")
            }
        }


    ; *** Clean up back to start then close app
        MsgBox ("Script has completed.")
        ;WinClose("A")
        ExitApp()

    }

} 
; Press Escape to instantly close the script
Esc::ExitApp()


/**
 * Captures the currently active window and saves it directly to disk.
 * Bypasses the clipboard entirely, verifies file creation, and alerts on failure.
 * @param {String} outputPath - The full file path where the image should be saved.
 * @returns {Boolean} - Returns true if the file exists on disk, false otherwise.
 */
CaptureActiveWindow(outputPath) {
    ; Delete an existing file at the path to prevent false positive checks
    if FileExist(outputPath) {
        FileDelete(outputPath)
    }

    try {
        ; "A" targets the active window natively via ImagePut
        ;ImagePutFile("A", outputPath)


        ; Captures the active window and crops it starting at (100, 50) with a size of 400x300
        ;ImagePutFile({window: "A", crop: [0, 121, 1920, 1080]}, outputPath)

        x1 := 0, y1 := 121
        x2 := 1900, y2 := 1072
        ;ImagePutFile({window: "A", crop: [x1, y1, x2 - x1, y2 - y1]}, outputPath)
        ; Captures a rectangular region directly from the screen
        ImagePutFile([x1, y1, x2 - x1, y2 - y1], outputPath)

    } catch Error as err {
        MsgBox("Failed to capture screenshot.`n`nInternal Error: " err.Message, "Capture Error", "Iconx")
        return false
    }

    ; Explicit check: Verify the file actually exists on the hard drive
    if !FileExist(outputPath) {
        MsgBox("Failed to capture screenshot.`n`nThe file was not created at:`n" outputPath, "File Missing Error", "Iconx")
        return false
    }

    return true
}

TypeSlowly(text, delay := 250) {
    for char in StrSplit(text) {
        SendText(char)
        Sleep(delay)
    }
}


