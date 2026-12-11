#SingleInstance Force
#Include %A_ScriptDir%\..\mainscripts\default.ahk
SetWorkingDir %A_ScriptDir%
SetWorkingDir ..\

configPath := ".\config.ini"
allThumbnails := ["trickytracks", "glacialtrail", "darkdungeons", "sanctuary", "ravine", "floodedvalley", "infernal", "bloodypuddles", "workshop", "quad", "darkcastle", "muddypuddles", "ouch"]
cashThumbnails := ["bloodypuddles", "darkdungeons", "glacialtrail", "workshop"]
noCashThumbnails := ["darkcastle", "floodedvalley", "trickytracks", "infernal", "muddypuddles", "ouch", "quad", "ravine", "sanctuary"]

WinActivate, BloonsTD6
WinGetActiveStats, winT, winW, winH, winX, winY

;===============================START===============================================================================

sleep 1000
openboxes()								; Check for boxes to open

UpdateStatus("is_there_popup?")
imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\dlcpopup.png		; Check for annoying popup ads for DLCs
if (ErrorLevel = 0)
	click, %x% %y%

imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\bossrushok.png	; Check for team boss rush over popup
if (ErrorLevel = 0)
	click, %x% %y%

sleep 500
Click, 963, 28
sleep 500

UpdateStatus("equip_benjamin")						; Is benjamin equipped?
imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\benjaminequipped.png
if (ErrorLevel = 1)
        {
	imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\benjaminequipped2.png	
	if (ErrorLevel = 1)
        	{
		imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\benjaminequipped3.png
		if (ErrorLevel = 1)
			{
			imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\heroes.png	; Go select him if not
			click, %x% %y%
			sleep 500
			click, 534, 550  	; click on benjamin (image rec not working?)
			sleep 500
	
			imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\select.png
			click, %x% %y%
			sleep 500

			send {escape}							; Exit hero menu
			sleep 500
			}
		}
	}

UpdateStatus("select_play")						; Enter map selection screen
imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\play.png
click, %x% %y%
sleep 500

UpdateStatus("select_expert")						; Click expert
imagesearch, x, y, 0, 0, winW, winH, *60 .\assets\expert.png
click, %x% %y%
MouseMove, 0, 0
sleep 500

IniRead, ignoringEvent, %configPath%, EventSettings, ignoreEvent, false
if (ignoringEvent = "true")						; If not farming event:
	goto, nonEventSelection							; Skip to non-event map selection
else
	{
	IniRead, ignoringEvent, %configPath%, EventSettings, testingMode, false
	if (ignoringEvent = "true")
		goto, nonEventSelection
	else
		WinShow, InstaCounter					; If config changes during runtime, put GUI back
	}

UpdateStatus("find_bonus_indicator")					; Find bonus indicator
loop 3 {
	loop 7 {
		noTotemFound := true
		eventPath := ".\assets\totem" . A_Index . ".png"
		sleep 500
		imagesearch, x, y, 0, 0, 2560, 1440, % "*100 " . eventPath
		if (ErrorLevel = 0)
			goto, findmap
	}
imagesearch, e, f, 0, 0, 2560, 1440, *60 .\assets\expert.png
click, %e% %f%
}

goto, nonEventSelection							; If indicator not found, will go to non-event map selection

findmap:

;==========Finding=and=picking=map=and=difficulty=based=on=config===============================================================================

IniRead, onlyImpoppable, %configPath%, eventSettings, onlyImpoppable, false		; Read config file for preset configuration states
IniRead, onlyEasy, %configPath%, eventSettings, onlyEasy, false
IniRead, noCashDrops, %configPath%, eventSettings, noCashDrops, false

if (onlyImpoppable = "true") {								; If onlyImpoppable is selected
	UpdateStatus("playing_impoppable")
	Loop, % allThumbnails.MaxIndex()						; Find which map is next to the bonus indicator
		{
    		mapName := allThumbnails[A_Index]
    		thumbPath := ".\assets\" . mapName . "thumb.png"
		scriptPath := ".\mapscripts\" . mapName . "imp.ahk"
    		imagesearch, a, b, x-500, y-300, x, y+300, % "*60 " . thumbPath
    		if (ErrorLevel = 0)
        		{
			click, %a% %b%
			imp()								; Play the map on impoppable
			Run %scriptPath%
			goto, foundmap
			}
		}
}
if (onlyEasy = "true") {								; If onlyEasy is selected
	UpdateStatus("playing_easy")
	Loop, % allThumbnails.MaxIndex()						; Find which map is next to the bonus indicator
		{
    		mapName := allThumbnails[A_Index]
    		thumbPath := ".\assets\" . mapName . "thumb.png"
		scriptPath := ".\mapscripts\" . mapName . "easy.ahk"
    		imagesearch, a, b, x-500, y-300, x, y+300, % "*60 " . thumbPath
    		if (ErrorLevel = 0)
        		{
			click, %a% %b%
			easy()								; Play the map on easy
			Run %scriptPath%
			goto, foundmap
			}
		}
}
if (noCashDrops = "true") {								; if noCashDrops is enabled
	UpdateStatus("no_cash_drop_mode")
	Loop, % cashThumbnails.MaxIndex()						; Find which map is next to the bonus indicator
		{
    		mapName := cashThumbnails[A_Index]
    		thumbPath := ".\assets\" . mapName . "thumb.png"
		scriptPath := ".\mapscripts\" . mapName . "easy.ahk"
    		imagesearch, a, b, x-500, y-300, x, y+300, % "*60 " . thumbPath
    		if (ErrorLevel = 0)
        		{
			click, %a% %b%
			easy()								; Play easy if it requires a cash drop
			Run %scriptPath%
			goto, foundmap
			}
		}
	Loop, % noCashThumbnails.MaxIndex()
		{
    		mapName := noCashThumbnails[A_Index]
    		thumbPath := ".\assets\" . mapName . "thumb.png"
		scriptPath := ".\mapscripts\" . mapName . "imp.ahk"
    		imagesearch, a, b, x-500, y-300, x, y+300, % "*60 " . thumbPath
    		if (ErrorLevel = 0)
        		{
			click, %a% %b%
			imp()								; Play impoppable if it does not require a cash drop
			Run %scriptPath%
			goto, foundmap
			}
		}
}
if (onlyImpoppable != "true" && onlyEasy != "true" && noCashDrops != "true") {		; If no presets are selected
	UpdateStatus("per_map_configurations")
	Loop, % allThumbnails.MaxIndex()						; Play the map next to the indicator
		{
    		mapName := allThumbnails[A_Index]
    		thumbPath := ".\assets\" . mapName . "thumb.png"
		IniRead, mapDifficulty, %configPath%, eventSettings, %mapName%, easy
		scriptPath := ".\mapscripts\" . mapName . mapDifficulty . ".ahk"
    		imagesearch, a, b, x-500, y-300, x, y+300, % "*60 " . thumbPath
    		if (ErrorLevel = 0)
        		{
			click, %a% %b%
			%mapDifficulty%()						; Play on the difficulty specified in config
			Run %scriptPath%
			goto, foundmap
			}
		}
}

nonEventSelection:										; If ignoring event or in testing mode

IniRead, testingMode, %configPath%, EventSettings, testingMode, false				; If ignoring the event
if (testingMode != "true")
	{
	UpdateStatus("random_map")
	WinHide, InstaCounter									; Don't need counter GUI
	randMapDifficulty := "null"
	while (randMapDifficulty = "null") {							; Find a random map that is not null
		Random, randInt, 1, allThumbnails.MaxIndex()
		randMap := allThumbnails[randInt]
		IniRead, randMapDifficulty, %configPath%, nonEventSettings, %randMap%, null
	}
	thumbPath := ".\assets\" . randMap . "thumb.png"
	scriptPath := ".\mapscripts\" . randMap . randMapDifficulty . ".ahk"
	loop 3 {										; Find the map by switching pages until it is found
		sleep 500
		imagesearch, a, b, 0, 0, 2560, 1440, % "*60 " . thumbPath
		if (ErrorLevel = 0)
			{
			click, %a% %b%
			%randMapDifficulty%()							; Play on difficulty specified in config
			Run %scriptPath%
			goto, foundmap
			}
		else 
			{
			imagesearch, e, f, 0, 0, 2560, 1440, *60 .\assets\expert.png
			click, %e% %f%
			}
		}
	}
if (testingMode = "true")									; If testing all maps
	{
	UpdateStatus("next_map")
	WinHide, InstaCounter
	FileRead, currentIter, .\textfiles\currentIter.txt
        if (currentIter > allThumbnails.length() * 2)
		{
		UpdateStatus("test_complete")
		imagesearch, x, y, 0, 0, 2560, 1440, *60 .\assets\back.png
		click, %x% %y%
		goto, foundmap
		}
	if (currentIter <= allThumbnails.length())
		{
		testingMapDifficulty := "imp"
		testingMap := allThumbnails[currentIter]
		}
	else											; Get difficulty - first run through is imp then easy
		{
		testingMapDifficulty := "easy"
		testingMap := allThumbnails[currentIter-13]
		}	
	thumbPath := ".\assets\" . testingMap . "thumb.png"
	scriptPath := ".\mapscripts\" . testingMap . testingMapDifficulty . ".ahk"
	loop 3 {										; Find the map by switching pages until it is found
		sleep 500
		imagesearch, a, b, 0, 0, 2560, 1440, % "*60 " . thumbPath
		if (ErrorLevel = 0)
			{
			click, %a% %b%
			%testingMapDifficulty%()						; Play on difficulty specified in config
			Run %scriptPath%
			goto, foundmap
			}
		else 
			{
			imagesearch, e, f, 0, 0, 2560, 1440, *60 .\assets\expert.png
			click, %e% %f%
			}
		}
	}

foundmap:

UpdateStatus("!UNLOCK")									; Unlock status GUI because it's locked during fail resets

;=========================Safeguards======================================================================================

loop											; Do not need break because script is supposed to reload after map
{
	sleep 500
	resetfailsafe()
	levelup()
}

#Inputlevel, 1
=::ExitApp
#Inputlevel, 0
