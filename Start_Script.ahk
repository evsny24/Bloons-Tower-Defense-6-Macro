#SingleInstance Force
SetWorkingDir .\
run .\mainscripts\gui.ahk
WinActivate, BloonsTD6
sleep 500
run .\mainscripts\collection_event_farm.ahk
FileDelete, .\textfiles\currentIter.txt
FileAppend, 1, .\textfiles\currentIter.txt
