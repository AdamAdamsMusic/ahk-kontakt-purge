; KONTAKT PURGE Shortcut
; v1.03
; by Adam Adams (adam@adam-adams.com)

#NoEnv
; #Warn
SendMode Input
SetWorkingDir %A_ScriptDir%
SetTitleMatchMode, 2
SetMouseDelay, 0
SetDefaultMouseSpeed, 1
CoordMode, Mouse, Client ; Use active window as a point of reference for mouse clicks
CoordMode, Pixel, Client

kontakt_purge_samples(TopOffset) {
    WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
    PixelGetColor, kontakt1, Width-39, 18+TopOffset, RGB ; Probing selected window to check if it's the KONTAKT instance
    PixelGetColor, kontakt2, Width-44, 18+TopOffset, RGB
    MsgBox, %Xpos%, %Ypos%, %Width%, %Height% ===== %kontakt1%, %kontakt2%
    if (kontakt1 = 0xC6C6C6 AND kontakt2 = 0x393939) {
        PixelGetColor, master, Width-40, 110+TopOffset ; check if the master controls are present
        MasterOffset := 0 ; set a variable for offset
        if (master = 0x282623) {
            MasterOffset := MasterOffset+52 ; move the mouse additional pixels if the master section is opened
        }
        MouseGetPos, StartX, StartY ; Save starting mouse mosition, so it can come back to it later
        MouseMove, Width-286, 143+TopOffset+MasterOffset ; Little arrow in the first instrument
        Click
        MouseMove, Width-286, 212+TopOffset+MasterOffset ; Purge samples
        Click
        MouseMove, StartX, StartY ; Return the mouse cursor to the starting position
    }
}

kontakt_purge_all_samples(TopOffset) {
    WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
    PixelGetColor, kontakt1, Width-39, 50 ; Probing selected window to check if it's the KONTAKT instance
    PixelGetColor, kontakt2, Width-44, 50
    MsgBox, %kontakt1%, %kontakt2%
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
}

#IfWinActive ahk_class SteinbergWindowClass ; We are matching Kontakt WITHIN Cubase
    +w:: ; Shift + W
        kontakt_purge_samples(0)
    return
    ^+w:: ; Ctrl + Shift + W
        kontakt_purge_all_samples(0)
    return

    #IfWinActive ;ahk_exe Vienna Ensemble Pro.exe ; We are matching Kontakt WITHIN Cubase
    +w:: ; Shift + W
        WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
        PixelGetColor, vepro1, 222, 88, RGB ; Probing selected window to check if it's the KONTAKT instance
        PixelGetColor, vepro2, 222, 94, RGB
        MouseGetPos, xpos, ypos
        PixelGetColor, color, %xpos%,%ypos%
        MsgBox, %color% ===== x: %xpos%, y: %ypos% ===== x: %Width%-%xpos%, y: %ypos%
        if (vepro1 = 0x697C8F AND vepro2 = 0x393f4D) {
            ;    MsgBox "Matched!"
            MouseMove, 222, 94 ; Unsnap instrument
            Click
            Sleep, 20
            kontakt_purge_samples(61)
            ;    PixelGetColor, master, Width-40, 110 ; check if the master controls are present
            ;    MasterOffset := 0 ; set a variable for offset
            ;    if (master = 0x282623) {
            ;        MasterOffset := MasterOffset+52 ; move the mouse additional pixels if the master section is opened
            ;    }
            ;    MouseGetPos, StartX, StartY ; Save starting mouse mosition, so it can come back to it later
            ;    MouseMove, Width-286, 143+MasterOffset ; Little arrow in the first instrument
            ;    Click
            ;    MouseMove, Width-286, 212+MasterOffset ; Purge samples
            ;    Click
            ;MouseMove, 222, 94 ; Snap instrument back
            ;Click
            ;    MouseMove, StartX, StartY ; Return the mouse cursor to the starting position

        }
    +e::
        kontakt_purge_samples(61)
    return
