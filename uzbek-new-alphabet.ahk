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
    A_TrayMenu.Insert("1&", "Tugmalar ro'yxati", (*) => ShowRunningInfo())
    A_TrayMenu.Insert("2&", "O'chirib tashlash (Uninstall)", Uninstall)
    A_TrayMenu.Insert("3&")
    A_TrayMenu.Default := "Tugmalar ro'yxati"

    ; Stay silent when started with Windows; otherwise show that the app is running.
    isAutostart := false
    for arg in A_Args {
        if (arg = "/autostart")
            isAutostart := true
    }
    if !isAutostart
        ShowRunningInfo()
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

SendLetter(char, *) {
    ; Unassigned dummy key stops Windows from treating the held modifiers as a language switch.
    Send("{Blind}{vkE8}")
    SendText(char)
}

; ---------------------------------------------------------------------------
; Installer: one window whose content switches between three pages
; (confirm -> progress -> finished), so the window never closes mid-flow.
; ---------------------------------------------------------------------------

ShowInstaller() {
    global Wiz, Pages, StatusText, Bar, YesBtn, OpenBtn, Installing := false

    Wiz := Gui("-MaximizeBox -MinimizeBox", AppName " — o'rnatish")
    Wiz.SetFont("s10", "Segoe UI")
    Wiz.OnEvent("Close", OnWizardClose)

    ; Page 1: confirm
    p1 := []
    p1.Push(Wiz.AddText("x20 y15 w400", "Bu dastur istalgan oynada ö ç ş ğ ü ı harflarini yozish imkonini beradi. Windows tillari va Alt+Shift o'zgarmaydi."))
    Wiz.SetFont("s10 bold")
    p1.Push(Wiz.AddText("x20 y+12 w400", "Chap Ctrl + chap Alt + O / C / S / G / U / I   →   ö ç ş ğ ü ı"))
    p1.Push(Wiz.AddText("x20 y+4 w400", "Chap Ctrl + chap Alt + chap Shift + harf   →   Ö Ç Ş Ğ Ü İ"))
    Wiz.SetFont("s10 norm")
    p1.Push(Wiz.AddText("x20 y+12 w400", "Dastur kompyuteringizga o'rnatiladi va Windows yoqilganda avtomatik ishga tushadi. O'rnatilsinmi?"))
    YesBtn := Wiz.AddButton("x20 y215 w150 h30 Default", "Ha, o'rnatilsin")
    noBtn  := Wiz.AddButton("x+10 yp w150 h30", "Bekor qilish")
    YesBtn.OnEvent("Click", RunInstall)
    noBtn.OnEvent("Click", (*) => ExitApp())
    p1.Push(YesBtn, noBtn)

    ; Page 2: progress
    p2 := []
    Wiz.SetFont("s12 bold")
    p2.Push(Wiz.AddText("x20 y60 w400", "O'rnatilmoqda..."))
    Wiz.SetFont("s10 norm")
    StatusText := Wiz.AddText("x20 y100 w400", "")
    Bar := Wiz.AddProgress("x20 y130 w400 h22", 0)
    p2.Push(StatusText, Bar)

    ; Page 3: finished
    p3 := []
    Wiz.SetFont("s12 bold")
    p3.Push(Wiz.AddText("x20 y30 w400", "✔  O'rnatish tugadi!"))
    Wiz.SetFont("s10 norm")
    p3.Push(Wiz.AddText("x20 y75 w400", "Windows yoqilganda dastur avtomatik ishga tushadi. Hozir ishlatish uchun «Ochish» tugmasini bosing."))
    p3.Push(Wiz.AddText("x20 y+12 w400", "O'chirish uchun: pastki o'ng burchakdagi H belgisini o'ng tugma bilan bosing → O'chirib tashlash."))
    OpenBtn  := Wiz.AddButton("x20 y215 w150 h30", "Ochish")
    closeBtn := Wiz.AddButton("x+10 yp w150 h30", "Yopish")
    OpenBtn.OnEvent("Click", LaunchAndExit)
    closeBtn.OnEvent("Click", (*) => ExitApp())
    p3.Push(OpenBtn, closeBtn)

    Pages := [p1, p2, p3]
    ShowPage(1)
    Wiz.Show("w440 h260")
}

ShowPage(n) {
    for i, page in Pages {
        for ctrl in page
            ctrl.Visible := (i = n)
    }
}

OnWizardClose(*) {
    if Installing
        return true  ; block closing mid-install
    ExitApp()
}

RunInstall(*) {
    global Installing := true
    ShowPage(2)

    steps := [
        ["Oldingi versiya to'xtatilmoqda...",         StopInstalledCopy],
        ["Papka yaratilmoqda...",                     () => DirCreate(InstallDir)],
        ["Dastur fayllari nusxalanmoqda...",          () => FileCopy(A_ScriptFullPath, InstalledExe, 1)],
        ["Avtomatik ishga tushirish sozlanmoqda...",  () => FileCreateShortcut(InstalledExe, StartupLink, InstallDir, "/autostart")]
    ]

    for i, step in steps {
        StatusText.Text := step[1]
        try {
            step[2]()
        } catch as e {
            Wiz.Opt("+OwnDialogs")
            MsgBox("O'rnatishda xatolik:`n" e.Message, AppName, "Iconx")
            ExitApp()
        }
        ; Animate the bar so each step is visible to the user.
        target := Round(i * 100 / steps.Length)
        while (Bar.Value < target) {
            Bar.Value += 2
            Sleep(15)
        }
        Sleep(250)
    }

    Installing := false
    YesBtn.Opt("-Default")
    OpenBtn.Opt("+Default")
    ShowPage(3)
    OpenBtn.Focus()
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
