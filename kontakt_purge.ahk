; KONTAKT PURGE Shortcut
; v1.02
; by Adam Adams (adam@adam-adams.com)

#NoEnv
; #Warn
SendMode Input
SetWorkingDir %A_ScriptDir%
SetTitleMatchMode, 2
SetMouseDelay, 0
SetDefaultMouseSpeed, 1

#IfWinActive ahk_class SteinbergWindowClass ; We are matching Kontakt WITHIN Cubase
    +w:: ; Shift + W
        CoordMode, Mouse, Client ; Use active window as a point of reference for mouse clicks
        WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
        PixelGetColor, kontakt1, Width-34, 50 ; Probing selected window to check if it's the KONTAKT instance
        PixelGetColor, kontakt2, Width-40, 50
        if (kontakt1 = 0x605D5B AND kontakt2 = 0x2B2825) {
            PixelGetColor, master, Width-40, 110 ; check if the master controls are present
            MasterOffset := 0 ; set a variable for offset
            if (master = 0x282623) {
                MasterOffset := MasterOffset+52 ; move the mouse additional pixels if the master section is opened
            }
            MouseGetPos, StartX, StartY ; Save starting mouse mosition, so it can come back to it later
            MouseMove, Width-286, 143+MasterOffset ; Little arrow in the first instrument
            Click
            MouseMove, Width-286, 212+MasterOffset ; Purge samples
            Click
            MouseMove, StartX, StartY ; Return the mouse cursor to the starting position
        }
    return
    ^+w:: ; Ctrl + Shift + W
        CoordMode, Mouse, Client ; Use active window as a point of reference for mouse clicks
        WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
        PixelGetColor, kontakt1, Width-34, 50 ; Probing selected window to check if it's the KONTAKT instance
        PixelGetColor, kontakt2, Width-40, 50
        if (kontakt1 = 0x605D5B AND kontakt2 = 0x2B2825) {
            MouseGetPos, StartX, StartY ; Save starting mouse mosition, so it can come back to it later
            MouseMove, Width-330, 50 ; Kontakt Menu
            Click
            MouseMove, Width-330, 345 ; Global purge
            Sleep, 1 ;wait 1ms seconds (needed because the menu behaves weirdly and doesn't register the clicks)
            MouseMove, Width-330, 355 ; Making sure the menu registers the mouse movement
            Sleep, 450 ; wait 450ms seconds
            MouseMove, Width-380, 345 ; onto the shown menu
            Sleep, 1 ;wait 1ms seconds (needed because the menu behaves weirdly and doesn't register the clicks)
            MouseMove, Width-380, 390 ; Purge all samples
            Click
            MouseMove, StartX, StartY ; Return the mouse cursor to the starting position
        }
    return
