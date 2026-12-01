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
4. "O'rnatish tugadi" oynasida **"Ochish"** tugmasini bosing. Tray'da (ekranning pastki o'ng burchagida) **H** belgisi paydo bo'ladi.

Yuklab olingan faylni keyin o'chirib tashlashingiz mumkin. Yangi versiyani o'rnatish uchun ham shunchaki yangi .exe'ni ishga tushiring.

Windows SmartScreen "Windows protected your PC" deb ogohlantirsa: **More info → Run anyway** bosing. Fayl raqamli imzosiz bo'lgani uchun shunday chiqadi. .exe fayl shu repodagi kod asosida GitHub Actions'da avtomatik yasaladi.

### 2-usul: .ahk skript
1. [AutoHotkey v2](https://www.autohotkey.com) ni o'rnating (yoki PowerShell'da: `winget install --id AutoHotkey.AutoHotkey -e`).
2. `uzbek-new-alphabet.ahk` faylini yuklab oling va ikki marta bosing.

.ahk skriptni avtomatik ishga tushirish uchun: **Win + R** → `shell:startup` → shu papkada skriptga yorliq (shortcut) yarating.

## Vaqtincha to'xtatish
Tray'dagi **H** belgisini o'ng tugma bilan bosing:
- **Suspend Hotkeys** — tugmalar vaqtincha o'chadi, qayta bossangiz yana yoqiladi.
- **Exit** — dastur yopiladi. Keyingi safar Windows yoqilganda yana o'zi ishga tushadi.

## O'chirish (Uninstall)

### Oddiy usul
1. Ekranning pastki o'ng burchagidagi **H** belgisini toping (ko'rinmasa, **^** tugmasini bosing).
2. Uni o'ng tugma bilan bosing → **O'chirib tashlash (Uninstall)**.
3. **Yes** ni bosing.

Dastur yopiladi, avtomatik ishga tushish o'chiriladi va `%LOCALAPPDATA%\uzbek-new-alphabet` papkasi o'chiriladi. Kompyuterda hech narsa qolmaydi.

### Qo'lda o'chirish (H belgisi bo'lmasa)
1. **Ctrl + Shift + Esc** bilan Task Manager'ni oching, `uzbek-new-alphabet.exe` ni toping → **End task**.
2. **Win + R** → `%LOCALAPPDATA%` → Enter. Ochilgan papkadagi `uzbek-new-alphabet` papkasini o'chiring.
3. **Win + R** → `shell:startup` → Enter. Ochilgan papkadagi `uzbek-new-alphabet` yorlig'ini o'chiring.

Yoki PowerShell'da bitta buyruq bilan:

```powershell
Stop-Process -Name uzbek-new-alphabet -ErrorAction SilentlyContinue; Remove-Item "$env:LOCALAPPDATA\uzbek-new-alphabet" -Recurse -Force; Remove-Item "$([Environment]::GetFolderPath('Startup'))\uzbek-new-alphabet.lnk" -Force
```

### .ahk skriptni o'chirish
Tray'dagi **H** → **Exit**, keyin `shell:startup` papkasidagi yorliqni (agar yaratgan bo'lsangiz) va `.ahk` faylni o'chiring.

---

## English

**Keys:** Left Ctrl + Left Alt + O/C/S/G/U/I → ö ç ş ğ ü ı. Add Left Shift for Ö Ç Ş Ğ Ü İ. Works with any keyboard layout active.

**Install:** download `uzbek-new-alphabet.exe` from [Releases](../../releases/latest), run it and click *Ha, o'rnatilsin* (Yes, install). It installs to `%LOCALAPPDATA%\uzbek-new-alphabet`, starts with Windows, and can be removed from its tray menu. SmartScreen: *More info → Run anyway* (the exe is unsigned and built by GitHub Actions from this repo). Alternatively install [AutoHotkey v2](https://www.autohotkey.com) and run `uzbek-new-alphabet.ahk`.

**Uninstall:** right-click the **H** tray icon → *O'chirib tashlash (Uninstall)* → *Yes*. This stops the app and removes its folder and Startup shortcut. Manual alternative: end `uzbek-new-alphabet.exe` in Task Manager, then delete `%LOCALAPPDATA%\uzbek-new-alphabet` and the `uzbek-new-alphabet` shortcut in `shell:startup` (or run the PowerShell command above).

## License

[MIT](LICENSE)
