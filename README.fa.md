<div align="center">

<img src="package/contents/images/network-hub.svg" width="110" alt="IR-MB Network Hub">

# IR-MB // NETWORK HUB

### شبکه شما، در یک نگاه

ویجت سبک نمایش اطلاعات شبکه با قابلیت کنترل حریم خصوصی برای KDE Plasma 6

[![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-6-1D99F3?style=for-the-badge&logo=kde&logoColor=white)](https://kde.org/plasma-desktop/)
[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org/)
![QML](https://img.shields.io/badge/QML-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.3.2-FF3344?style=for-the-badge)
[![License](https://img.shields.io/badge/License-GPL_3.0_or_later-25D8DF?style=for-the-badge)](LICENSE)

[English](README.md) | **فارسی**

[دانلود آخرین نسخه](https://github.com/Irmb7108/IR-MB-Network-Hub/releases/latest) •
[گزارش مشکل](https://github.com/Irmb7108/IR-MB-Network-Hub/issues) •
[تاریخچه تغییرات](CHANGELOG.md)

</div>

---

## معرفی

ویجت IR-MB Network Hub برای دسترسی سریع به اطلاعات شبکه،
آدرس IP عمومی و موقعیت جغرافیایی تقریبی در محیط KDE Plasma 6
طراحی شده است.

این پروژه با زبان QML توسعه داده شده و بخشی از مجموعه
**IR-MB // RED PROTOCOL** است.

## پیش‌نمایش

<div align="center">

<img src="screenshots/preview.png" width="400" alt="پیش‌نمایش ویجت">

</div>

### نمای کامل دسکتاپ

![نمای دسکتاپ](screenshots/desktop.png)

## امکانات

- نمایش آدرس IP عمومی
- نمایش کشور و کد کشور
- نمایش پرچم کشور در پنجره ویجت
- نمایش سرویس‌دهنده اینترنت
- نمایش شهر و منطقه تقریبی
- نمایش منطقه زمانی
- نمایش نسخه IP
- حالت حریم خصوصی
- دریافت اجازه برای ارتباط آنلاین
- به‌روزرسانی دستی و هوشمند
- تشخیص تغییرات شبکه
- آیکون SVG اختصاصی
- طراحی تیره با رنگ‌های فیروزه‌ای و قرمز
- انیمیشن‌های ملایم
- نصب بدون دسترسی Root

## اطلاعات شبکه

| اطلاعات | توضیحات |
|---------|---------|
| Country | کشور تقریبی |
| Country Code | کد دوحرفی کشور |
| Flag | پرچم کشور |
| Public IP | آدرس IP عمومی |
| IP Version | نسخه IPv4 یا IPv6 |
| City | شهر تقریبی |
| Region | منطقه تقریبی |
| ISP | سرویس‌دهنده اینترنت |
| Timezone | منطقه زمانی |

## نحوه استفاده

| عملیات | عملکرد |
|--------|--------|
| کلیک چپ | باز و بسته کردن پنجره |
| کلیک وسط | به‌روزرسانی دستی |
| Refresh | دریافت اطلاعات جدید |
| Smart Refresh | تشخیص تغییرات شبکه |
| Privacy Mode | مخفی کردن اطلاعات حساس |
| Enable | فعال‌سازی ارتباط آنلاین |
| Disable | توقف درخواست‌های جدید و پاک‌سازی اطلاعات |

## به‌روزرسانی هوشمند

این قابلیت تغییرات رابط‌های شبکه، آدرس‌ها و مسیرهای شبکه
لینوکس را بررسی می‌کند.

برای کاهش درخواست‌های تکراری از فاصله زمانی کنترل‌شده
استفاده می‌شود.

همچنین یک به‌روزرسانی پشتیبان پنج‌دقیقه‌ای وجود دارد.

## حریم خصوصی

ارتباط آنلاین در نصب جدید به‌صورت پیش‌فرض غیرفعال است.

پس از تأیید کاربر، اطلاعات از سرویس
[ipwho.is](https://ipwho.is/) دریافت می‌شود.

این سرویس هنگام دریافت درخواست به IP عمومی کاربر دسترسی دارد.

- نیازی به حساب کاربری یا کلید API نیست.
- حالت Privacy اطلاعات IP، شهر، منطقه، سرویس‌دهنده و منطقه زمانی را مخفی می‌کند.
- اطلاعات کشور ممکن است همچنان نمایش داده شود.
- حالت Privacy ارتباط اینترنتی را قطع نمی‌کند.
- گزینه Disable درخواست‌های جدید را متوقف می‌کند.

موقعیت جغرافیایی براساس IP تقریبی است و ممکن است هنگام استفاده
از VPN یا پروکسی دقیق نباشد.

## پیش‌نیازها

- KDE Plasma 6
- Qt 6 و QtQuick
- Plasma5Support و موتور اجرایی آن
- قابلیت نظارت بر شبکه لینوکس برای Smart Refresh
- ابزار `/usr/bin/curl`
- مفسر Python 3 در مسیر `/usr/bin/python`
- ابزار GNU timeout
- ابزار kpackagetool6

فونت‌های پیشنهادی:

- Google Sans
- Noto Color Emoji
- Monospace

### محیط توسعه

| بخش | مشخصات |
|-----|---------|
| توزیع | Arch Linux |
| دسکتاپ | KDE Plasma 6.8.4 |
| زبان | QML |
| توسعه‌دهنده | IR-MB |

## نصب

### روش اول: دانلود فایل آماده

از بخش [Releases](https://github.com/Irmb7108/IR-MB-Network-Hub/releases) فایل plasmoid را دانلود کنید.

```bash
kpackagetool6 --type Plasma/Applet --install ./IR-MB-Network-Hub-v1.3.2.plasmoid
```

### روش دوم: نصب از GitHub

```bash
git clone https://github.com/Irmb7108/IR-MB-Network-Hub.git
cd IR-MB-Network-Hub
bash install.sh
```

اسکریپت نصب هنگام ارتقای تأییدشده از نصب قبلی نسخه پشتیبان تهیه می‌کند.

اسکریپت نصب را با دسترسی Root اجرا نکنید.

### روش سوم: نصب دستی

```bash
kpackagetool6 --type Plasma/Applet --install ./package
```

## اضافه کردن ویجت به پنل

1. روی پنل راست‌کلیک کنید.
2. وارد Edit Mode شوید.
3. گزینه Add Widgets را انتخاب کنید.
4. عبارت IR-MB Network Hub را جست‌وجو کنید.
5. ویجت را روی پنل قرار دهید.
6. از حالت ویرایش خارج شوید.

اسکریپت نصب به‌صورت خودکار چیدمان پنل را تغییر نمی‌دهد.

## به‌روزرسانی

```bash
git pull --ff-only
bash install.sh
```

یا:

```bash
kpackagetool6 --type Plasma/Applet --upgrade ./IR-MB-Network-Hub-v1.3.2.plasmoid
```

## حذف ویجت

ابتدا ویجت را از پنل حذف کنید.

```bash
bash uninstall.sh
```

یا:

```bash
kpackagetool6 --type Plasma/Applet --remove org.irmb.networkhub
```

## ساخت فایل قابل نصب

برای ساخت بسته به Python 3.9 یا جدیدتر نیاز دارید.

```bash
bash build.sh
```

فایل‌های خروجی:

```text
dist/
├── IR-MB-Network-Hub-v1.3.2.plasmoid
└── IR-MB-Network-Hub-v1.3.2.plasmoid.sha256
```

### بررسی صحت فایل

هر دو فایل انتشار را داخل یک پوشه قرار دهید.

```bash
sha256sum -c IR-MB-Network-Hub-v1.3.2.plasmoid.sha256
```

## طراحی

| بخش | رنگ |
|-----|-----|
| پس‌زمینه | `#060F16` |
| سطح | `#0B1920` |
| انتخاب | `#123039` |
| فیروزه‌ای | `#25D8DF` |
| قرمز | `#FF3344` |
| سبز | `#39E6A1` |
| کهربایی | `#FFB773` |
| متن اصلی | `#DCE6EA` |

## محدودیت‌های نسخه فعلی

- وابستگی به سرویس خارجی اطلاعات شبکه
- تقریبی بودن موقعیت جغرافیایی
- تأثیر VPN و پروکسی روی موقعیت
- وابستگی Smart Refresh به لینوکس
- وابستگی نمایش پرچم به فونت‌های نصب‌شده

## برنامه‌های آینده

- [x] ویجت KDE Plasma 6
- [x] آیکون‌های اختصاصی SVG
- [x] نمایش IP عمومی
- [x] حالت حریم خصوصی
- [x] به‌روزرسانی هوشمند
- [x] ساخت فایل نصب
- [ ] سرویس‌های اطلاعات شبکه بیشتر
- [ ] تنظیم فاصله زمانی به‌روزرسانی
- [ ] تنظیمات ظاهری بیشتر
- [ ] صفحه تنظیمات اختصاصی
- [ ] انتشار در KDE Store

## پروژه‌های دیگر

- [IR-MB Terminal Hub](https://github.com/Irmb7108/IR-MB-Terminal-Hub)
- [تنظیمات شخصی Arch Linux](https://github.com/Irmb7108/dotfiles)
- [تنظیمات Neovim](https://github.com/Irmb7108/nvim)

## مشارکت

از گزارش مشکلات و پیشنهادها استقبال می‌شود.

پیش از ارسال تصاویر و گزارش‌ها، اطلاعات شخصی و آدرس IP را حذف کنید.

## مجوز

این پروژه تحت مجوز GPL-3.0-or-later منتشر می‌شود.

برای اطلاعات بیشتر فایل [LICENSE](LICENSE) را مطالعه کنید.

---

<div align="center">

### IR-MB // RED PROTOCOL

**ساخته‌شده برای لینوکس، طراحی‌شده برای آزادی**

طراحی و توسعه توسط [IR-MB](https://github.com/Irmb7108)

`Hello, friend.`

</div>
