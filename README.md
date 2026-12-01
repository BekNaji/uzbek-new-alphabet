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

1. [Releases](../../releases/latest) sahifasidan **`uzbek-new-alphabet-setup.exe`** faylini yuklab oling.
2. Uni ikki marta bosing va o'rnatuvchidagi ko'rsatmalarga amal qiling (**Next → Install → Finish**). Administrator huquqi kerak emas.
3. Oxirida **Launch** belgisi qoldirilgan bo'lsa, dastur darhol ishga tushadi va "✔ Dastur ishlayapti" oynasi chiqadi.

Dastur Windows yoqilganda avtomatik ishga tushadi (jim, oynasiz). Start menyusida ham **Uzbek New Alphabet** nomi bilan bo'ladi. Yangi versiyani o'rnatish uchun shunchaki yangi `setup.exe`'ni ishga tushiring.

Windows SmartScreen "Windows protected your PC" deb ogohlantirsa: **More info → Run anyway** bosing. Fayl raqamli imzosiz bo'lgani uchun shunday chiqadi. Fayllar shu repodagi kod asosida GitHub Actions'da avtomatik yasaladi.

### O'rnatmasdan ishlatish
- Releases'dagi `uzbek-new-alphabet.exe` — o'rnatishsiz ishlaydigan oddiy dastur. Ikki marta bosing va ishlaydi (avtomatik ishga tushish qo'shilmaydi).
- Yoki [AutoHotkey v2](https://www.autohotkey.com) o'rnatib, `uzbek-new-alphabet.ahk` skriptini ishga tushiring.

## Foydalanish

Dastur fonda ishlaydi. Ekranning pastki o'ng burchagida **H** belgisi bo'ladi (ko'rinmasa, **^** tugmasini bosing). Uni o'ng tugma bilan bossangiz:
- **Tugmalar ro'yxati** — qaysi tugma qaysi harfni chiqarishini ko'rsatadi.
- **Suspend Hotkeys** — tugmalar vaqtincha o'chadi, qayta bossangiz yana yoqiladi.
- **Exit** — dastur yopiladi. Keyingi safar Windows yoqilganda yana o'zi ishga tushadi.

## O'chirish (Uninstall)

**Sozlamalar → Ilovalar → O'rnatilgan ilovalar** (Settings → Apps → Installed apps) bo'limida **Uzbek New Alphabet** ni toping → **⋯ → O'chirish (Uninstall)**.

Dastur yopiladi, avtomatik ishga tushish va Start menyusidagi yorliq o'chiriladi. Kompyuterda hech narsa qolmaydi.

---

## English

**Keys:** Left Ctrl + Left Alt + O/C/S/G/U/I → ö ç ş ğ ü ı. Add Left Shift for Ö Ç Ş Ğ Ü İ. Works with any keyboard layout active.

**Install:** download `uzbek-new-alphabet-setup.exe` from [Releases](../../releases/latest) and run it (per-user install, no admin rights needed). It adds a Start menu entry and starts silently with Windows. SmartScreen: *More info → Run anyway* (the files are unsigned and built by GitHub Actions from this repo). A portable `uzbek-new-alphabet.exe` and the `uzbek-new-alphabet.ahk` source (needs [AutoHotkey v2](https://www.autohotkey.com)) are also available.

**Uninstall:** Settings → Apps → Installed apps → *Uzbek New Alphabet* → Uninstall.

## License

[MIT](LICENSE)
