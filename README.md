# uzbek-new-alphabet

Windows uchun kichik dastur: **Ö Ç Ş Ğ Ü İ ı** harflarini istalgan dasturda yozish imkonini beradi. Windows'ga turk tilini yoki yangi klaviatura qo'shish shart emas — ingliz va rus tillari o'z joyida qoladi, til almashtirish (Alt+Shift) ham o'zgarmaydi.

*A tiny Windows tool for typing Ö Ç Ş Ğ Ü İ ı in any app without adding a Turkish keyboard layout. English instructions are below.*

## Tugmalar

| Bosasiz | Chiqadi |
|---|---|
| Chap Ctrl + chap Alt + **O / C / S / G / U / I** | ö ç ş ğ ü ı |
| Chap Ctrl + chap Alt + chap Shift + **O / C / S / G / U / I** | Ö Ç Ş Ğ Ü İ |

Ingliz va rus klaviaturasida bir xil ishlaydi.

> **Eslatma:** Chap Ctrl + chap Alt + shu 6 ta harf boshqa dasturlarda (masalan, Android Studio'da Ctrl+Alt+O, Ctrl+Alt+S) buyruq bo'lsa, dastur ishlab turganda o'sha buyruqlar o'rniga harf chiqadi.

## O'rnatish

### 1-usul: o'rnatuvchi .exe (eng oson)
1. [Releases](../../releases/latest) sahifasidan `uzbek-new-alphabet.exe` faylini yuklab oling.
2. Uni ikki marta bosing va **"Ha, o'rnatilsin"** tugmasini bosing.
3. Dastur `%LOCALAPPDATA%\uzbek-new-alphabet` papkasiga o'rnatiladi va Windows yoqilganda avtomatik ishga tushadi.
4. Oxirgi oynada **"Ishga tushirish"** tugmasini bosing. Tray'da (ekranning pastki o'ng burchagida) **H** belgisi paydo bo'ladi.

Yuklab olingan faylni keyin o'chirib tashlashingiz mumkin. Yangi versiyani o'rnatish uchun ham shunchaki yangi .exe'ni ishga tushiring.

**O'chirish:** tray'dagi **H** belgisini o'ng tugma bilan bosing → **O'chirib tashlash (Uninstall)**.

Windows SmartScreen "Windows protected your PC" deb ogohlantirsa: **More info → Run anyway** bosing. Fayl raqamli imzosiz bo'lgani uchun shunday chiqadi. .exe fayl shu repodagi kod asosida GitHub Actions'da avtomatik yasaladi.

### 2-usul: .ahk skript
1. [AutoHotkey v2](https://www.autohotkey.com) ni o'rnating (yoki PowerShell'da: `winget install --id AutoHotkey.AutoHotkey -e`).
2. `uzbek-new-alphabet.ahk` faylini yuklab oling va ikki marta bosing.

.ahk skriptni avtomatik ishga tushirish uchun: **Win + R** → `shell:startup` → shu papkada skriptga yorliq (shortcut) yarating.

### To'xtatish
Tray'dagi **H** belgisini o'ng tugma bilan bosing → **Exit** (vaqtincha o'chirish uchun **Suspend Hotkeys**).

---

## English

**Keys:** Left Ctrl + Left Alt + O/C/S/G/U/I → ö ç ş ğ ü ı. Add Left Shift for Ö Ç Ş Ğ Ü İ. Works with any keyboard layout active.

**Install:** download `uzbek-new-alphabet.exe` from [Releases](../../releases/latest), run it and click *Ha, o'rnatilsin* (Yes, install). It installs to `%LOCALAPPDATA%\uzbek-new-alphabet`, starts with Windows, and can be removed from its tray menu. SmartScreen: *More info → Run anyway* (the exe is unsigned and built by GitHub Actions from this repo). Alternatively install [AutoHotkey v2](https://www.autohotkey.com) and run `uzbek-new-alphabet.ahk`.

## License

[MIT](LICENSE)
