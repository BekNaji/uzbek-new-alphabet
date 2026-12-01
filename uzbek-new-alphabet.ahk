#Requires AutoHotkey v2.0
#SingleInstance Force

AppName      := "Uzbek New Alphabet"
InstallDir   := EnvGet("LOCALAPPDATA") "\uzbek-new-alphabet"
InstalledExe := InstallDir "\uzbek-new-alphabet.exe"
StartupLink  := A_Startup "\uzbek-new-alphabet.lnk"

; A compiled exe started from anywhere other than the install folder acts as the installer.
if (A_IsCompiled && A_ScriptFullPath != InstalledExe) {
    ShowInstaller()
    return
}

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
if (A_ScriptFullPath = InstalledExe) {
    A_TrayMenu.Insert("1&", "O'chirib tashlash (Uninstall)", Uninstall)
    A_TrayMenu.Insert("2&")
}
for arg in A_Args {
    if (arg = "/installed")
        TrayTip("Dastur ishlayapti. Chap Ctrl + chap Alt + O → ö", AppName)
}

SendLetter(char, *) {
    ; Unassigned dummy key stops Windows from treating the held modifiers as a language switch.
    Send("{Blind}{vkE8}")
    SendText(char)
}

ShowInstaller() {
    g := Gui("-MaximizeBox -MinimizeBox", AppName " — o'rnatish")
    g.SetFont("s10", "Segoe UI")
    g.AddText("w400", "Bu dastur istalgan oynada ö ç ş ğ ü ı harflarini yozish imkonini beradi. Windows tillari va Alt+Shift o'zgarmaydi.")
    g.SetFont("s10 bold")
    g.AddText("w400 y+12", "Chap Ctrl + chap Alt + O / C / S / G / U / I   →   ö ç ş ğ ü ı")
    g.AddText("w400", "Chap Ctrl + chap Alt + chap Shift + harf   →   Ö Ç Ş Ğ Ü İ")
    g.SetFont("s10 norm")
    g.AddText("w400 y+12", "Dastur kompyuteringizga o'rnatiladi va Windows yoqilganda avtomatik ishga tushadi. O'rnatilsinmi?")
    yes := g.AddButton("w150 y+16 Default", "Ha, o'rnatilsin")
    no  := g.AddButton("w150 x+10", "Bekor qilish")
    yes.OnEvent("Click", (*) => (g.Destroy(), RunInstall()))
    no.OnEvent("Click", (*) => ExitApp())
    g.OnEvent("Close", (*) => ExitApp())
    g.Show()
}

RunInstall() {
    p := Gui("-MaximizeBox -MinimizeBox", AppName " — o'rnatilmoqda")
    p.SetFont("s10", "Segoe UI")
    status := p.AddText("w380", "Tayyorlanmoqda...")
    bar := p.AddProgress("w380 h20 y+10", 0)
    p.OnEvent("Close", (*) => true)  ; block closing mid-install
    p.Show()

    steps := [
        ["Oldingi versiya to'xtatilmoqda...",         StopInstalledCopy],
        ["Papka yaratilmoqda...",                     () => DirCreate(InstallDir)],
        ["Dastur fayllari nusxalanmoqda...",          () => FileCopy(A_ScriptFullPath, InstalledExe, 1)],
        ["Avtomatik ishga tushirish sozlanmoqda...",  () => FileCreateShortcut(InstalledExe, StartupLink, InstallDir)]
    ]

    for i, step in steps {
        status.Text := step[1]
        try {
            step[2]()
        } catch as e {
            p.Destroy()
            MsgBox("O'rnatishda xatolik:`n" e.Message, AppName, "Iconx")
            ExitApp()
        }
        ; Animate the bar so each step is visible to the user.
        target := Round(i * 100 / steps.Length)
        while (bar.Value < target) {
            bar.Value += 2
            Sleep(15)
        }
        Sleep(250)
    }

    status.Text := "Tayyor!"
    Sleep(400)
    ShowFinished(p)
}

ShowFinished(progressGui) {
    global FinishedGui
    FinishedGui := f := Gui("-MaximizeBox -MinimizeBox", AppName " — o'rnatish tugadi")
    f.SetFont("s11 bold", "Segoe UI")
    f.AddText("w400", "✔  O'rnatish tugadi!")
    f.SetFont("s10 norm")
    f.AddText("w400 y+10", "Windows yoqilganda dastur avtomatik ishga tushadi. Hozir ishlatish uchun «Ochish» tugmasini bosing.")
    f.AddText("w400 y+10", "O'chirish uchun: pastki o'ng burchakdagi H belgisini o'ng tugma bilan bosing → O'chirib tashlash.")
    launch := f.AddButton("w150 y+16 Default", "Ochish")
    close  := f.AddButton("w150 x+10", "Yopish")
    launch.OnEvent("Click", LaunchAndExit)
    close.OnEvent("Click", (*) => ExitApp())
    f.OnEvent("Close", (*) => ExitApp())
    ; Show and activate this window before closing the progress window, otherwise Windows
    ; hands focus to another app and this window opens behind it.
    f.Show()
    WinActivate(f.Hwnd)
    progressGui.Destroy()
}

LaunchAndExit(*) {
    Run('"' InstalledExe '" /installed', InstallDir)
    ExitApp()
}

StopInstalledCopy() {
    ; A compiled script's hidden main window is titled with its full exe path.
    DetectHiddenWindows(true)
    if WinExist(InstalledExe " ahk_class AutoHotkey") {
        WinClose()
        WinWaitClose(, , 3)
    }
}

Uninstall(*) {
    if (MsgBox("Dastur kompyuterdan o'chirilsinmi?", AppName, "YesNo Icon?") != "Yes")
        return
    try FileDelete(StartupLink)
    ; The running exe cannot delete itself, so remove the folder after this process exits.
    Run(A_ComSpec ' /c timeout /t 2 /nobreak >nul & rmdir /s /q "' InstallDir '"', , "Hide")
    MsgBox("Dastur o'chirildi.", AppName, "Iconi")
    ExitApp()
}
