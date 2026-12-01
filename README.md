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

### 1-usul: .exe (eng oson)
1. [Releases](../../releases/latest) sahifasidan `uzbek-new-alphabet.exe` faylini yuklab oling.
2. Uni doimiy joyga qo'ying, masalan `C:\Tools\` papkasiga.
3. Ikki marta bosib ishga tushiring. Tray'da (ekranning pastki o'ng burchagida) **H** belgisi paydo bo'ladi.

Windows SmartScreen "Windows protected your PC" deb ogohlantirsa: **More info → Run anyway** bosing. Fayl raqamli imzosiz bo'lgani uchun shunday chiqadi. .exe fayl shu repodagi kod asosida GitHub Actions'da avtomatik yasaladi.

### 2-usul: .ahk skript
1. [AutoHotkey v2](https://www.autohotkey.com) ni o'rnating (yoki PowerShell'da: `winget install --id AutoHotkey.AutoHotkey -e`).
2. `uzbek-new-alphabet.ahk` faylini yuklab oling va ikki marta bosing.

### Kompyuter yoqilganda avtomatik ishga tushirish
1. **Win + R** bosing, `shell:startup` deb yozing, Enter bosing.
2. Ochilgan papkada: o'ng tugma → **New → Shortcut** → `.exe` (yoki `.ahk`) faylini tanlang → **Finish**.

### To'xtatish
Tray'dagi **H** belgisini o'ng tugma bilan bosing → **Exit** (vaqtincha o'chirish uchun **Suspend Hotkeys**).

---

## English

**Keys:** Left Ctrl + Left Alt + O/C/S/G/U/I → ö ç ş ğ ü ı. Add Left Shift for Ö Ç Ş Ğ Ü İ. Works with any keyboard layout active.

**Install:** download `uzbek-new-alphabet.exe` from [Releases](../../releases/latest) and run it (SmartScreen: *More info → Run anyway*; the exe is unsigned and built by GitHub Actions from this repo). Or install [AutoHotkey v2](https://www.autohotkey.com) and run `uzbek-new-alphabet.ahk`.

**Autostart:** Win + R → `shell:startup` → create a shortcut to the file there.

## License

[MIT](LICENSE)
