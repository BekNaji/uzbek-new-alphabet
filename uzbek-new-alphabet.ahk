#Requires AutoHotkey v2.0
#SingleInstance Force

; Left Ctrl + Left Alt + letter              -> lowercase Turkish character
; Left Ctrl + Left Alt + Left Shift + letter -> uppercase Turkish character
; Keys are bound by virtual-key code so they work in both English and Russian layouts.
TurkishKeys := [
    ["vk4F", "ö", "Ö"],  ; O
    ["vk43", "ç", "Ç"],  ; C
    ["vk53", "ş", "Ş"],  ; S
    ["vk47", "ğ", "Ğ"],  ; G
    ["vk55", "ü", "Ü"],  ; U
    ["vk49", "ı", "İ"]   ; I (dotless lowercase, dotted uppercase)
]

for entry in TurkishKeys {
    Hotkey("<^<!" entry[1], SendTurkish.Bind(entry[2]))
    Hotkey("<^<!<+" entry[1], SendTurkish.Bind(entry[3]))
}

SendTurkish(char, *) {
    ; Unassigned dummy key stops Windows from treating the held modifiers as a language switch.
    Send("{Blind}{vkE8}")
    SendText(char)
}
