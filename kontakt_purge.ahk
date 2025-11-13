; KONTAKT PURGE Shortcut
; v1.01
; by Adam Adams (adam@adam-adams.com)

#NoEnv
; #Warn
SendMode Input
SetWorkingDir %A_ScriptDir%
SetTitleMatchMode, 2

IfWinActive ahk_class SteinbergWindowClass ; We are matching Kontakt WITHIN Cubase
    +w:: ; Shift + W
    CoordMode, Mouse, Client ; Use active window as a point of reference for mouse clicks
    WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
    MouseGetPos, StartX, StartY ; Save starting mouse mosition, so it can come back to it later
    MouseMove, Width-286, 195 ; Little arrow in the first instrument
    Click
    MouseMove, Width-286, 260 ; Purge samples
    Click
    MouseMove, StartX, StartY ; Return the mouse cursor to the starting position
return
^+w:: ; Ctrl + Shift + W
    CoordMode, Mouse, Client ; Use active window as a point of reference for mouse clicks
    WinGetPos, Xpos, Ypos, Width, Height ; Use the ActiveWindow (the script only works in Kontakt within Cubase anyway, so your active window will be that Kontakt instance.)
    MouseGetPos, StartX, StartY ; Save starting mouse mosition, so it can come back to it later
    MouseMove, Width-330, 50 ; Kontakt Menu
    Click
    MouseMove, Width-330, 355 ; Global purge
    Sleep, 200 ;wait 0,2 seconds
    MouseMove, Width-380, 355 ; onto the shown menu
    Sleep, 10 ;wait 0,01 seconds (needed because the menu behaves weirdly and doesn't register the clicks)
    MouseMove, Width-380, 390 ; Purge all samples
    Click
    MouseMove, StartX, StartY ; Return the mouse cursor to the starting position
return
