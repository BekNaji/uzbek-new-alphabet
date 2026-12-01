#Requires AutoHotkey v2.0
#SingleInstance Force

AppName := "Uzbek New Alphabet"

; Left Ctrl + Left Alt + letter              -> lowercase character
; Left Ctrl + Left Alt + Left Shift + letter -> uppercase character
; Keys are bound by virtual-key code so they work in both English and Russian layouts.
LetterKeys := [
    ["vk4F", "ö", "Ö"],  ; O
    ["vk43", "ç", "Ç"],  ; C
    ["vk53", "ş", "Ş"],  ; S
    ["vk47", "ğ", "Ğ"],  ; G
    ["vk55", "ü", "Ü"],  ; U
    ["vk49", "ı", "İ"]   ; I (dotless lowercase, dotted uppercase)
]

for entry in LetterKeys {
    Hotkey("<^<!" entry[1], SendLetter.Bind(entry[2]))
    Hotkey("<^<!<+" entry[1], SendLetter.Bind(entry[3]))
}

A_IconTip := AppName " — Ctrl+Alt+O → ö"
A_TrayMenu.Insert("1&", "Tugmalar ro'yxati", (*) => ShowRunningInfo())
A_TrayMenu.Insert("2&")
A_TrayMenu.Default := "Tugmalar ro'yxati"

; Stay silent when started with Windows; otherwise show that the app is running.
isAutostart := false
for arg in A_Args {
    if (arg = "/autostart")
        isAutostart := true
}
if (A_IsCompiled && !isAutostart)
    ShowRunningInfo()

SendLetter(char, *) {
    ; Unassigned dummy key stops Windows from treating the held modifiers as a language switch.
    Send("{Blind}{vkE8}")
    SendText(char)
}

ShowRunningInfo() {
    global InfoGui
    try InfoGui.Destroy()
    InfoGui := Gui("-MaximizeBox -MinimizeBox +AlwaysOnTop", AppName)
    InfoGui.SetFont("s12 bold", "Segoe UI")
    InfoGui.AddText("x20 y15 w400", "✔  Dastur ishlayapti")
    InfoGui.SetFont("s10 norm")
    InfoGui.AddText("x20 y+10 w400", "Endi istalgan oynada yozishingiz mumkin:")
    InfoGui.SetFont("s10 bold")
    InfoGui.AddText("x20 y+8 w400", "Chap Ctrl + chap Alt + O / C / S / G / U / I   →   ö ç ş ğ ü ı")
    InfoGui.AddText("x20 y+4 w400", "Chap Ctrl + chap Alt + chap Shift + harf   →   Ö Ç Ş Ğ Ü İ")
    InfoGui.SetFont("s10 norm")
    InfoGui.AddText("x20 y+12 w400", "Dastur fonda ishlaydi: pastki o'ng burchakdagi H belgisi (ko'rinmasa, ^ tugmasini bosing). Kompyuter yoqilganda o'zi ishga tushadi.")
    okBtn := InfoGui.AddButton("x20 y+16 w150 h30 Default", "OK")
    okBtn.OnEvent("Click", (*) => InfoGui.Destroy())
    InfoGui.OnEvent("Close", (*) => InfoGui.Destroy())
    InfoGui.Show("w440")
}
