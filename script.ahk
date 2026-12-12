#Requires AutoHotkey v2.0

userProfileDir := EnvGet("USERPROFILE")
alacritty := userProfileDir "\scoop\apps\alacritty\current\alacritty.exe"
gvim := userProfileDir "\scoop\apps\vim\current\gvim.exe"
scratchpadPath := userProfileDir "\scratchPad.md"

; Use `Caps` to change language
; Capslock::Send "{Ctrl Down}{Shift Down}"
; Capslock Up::Send "{Ctrl Up}{Shift Up}"
Capslock::Ctrl

; `Win + t` to open Alacritty at ~ 
#t::{
	Run alacritty . " --working-directory " . userProfileDir
}


; `Win + shift + t` to open Alacritty as admin at ~
#+t::{
	Run "*RunAs " .  alacritty . " --working-directory " . userProfileDir
}

; `Win + Insert` to open scratchPad in vi in alacritty
#Ins::{
	Run gvim .  scratchpadPath
}
