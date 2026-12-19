<div align="center">

<img src="package/contents/images/network-hub.svg" width="110" alt="IR-MB Network Hub">

# IR-MB // NETWORK HUB

### Your network. One glance.

A lightweight, privacy-conscious network information widget for KDE Plasma 6.

[![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-6-1D99F3?style=for-the-badge&logo=kde&logoColor=white)](https://kde.org/plasma-desktop/)
[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org/)
![QML](https://img.shields.io/badge/QML-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.3.2-FF3344?style=for-the-badge)
[![License](https://img.shields.io/badge/License-GPL_3.0_or_later-25D8DF?style=for-the-badge)](LICENSE)

**English** | [فارسی](README.fa.md)

[Download](https://github.com/Irmb7108/IR-MB-Network-Hub/releases/latest) •
[Report an Issue](https://github.com/Irmb7108/IR-MB-Network-Hub/issues) •
[Changelog](CHANGELOG.md)

</div>

---

## Overview

IR-MB Network Hub provides quick access to public IP and
approximate network location information directly from your
KDE Plasma 6 desktop panel.

Built with QML and designed around a dark carbon, cyan and
crimson color palette.

Part of the **IR-MB // RED PROTOCOL** desktop collection.

## Preview

<div align="center">

<img src="screenshots/preview.png" width="400" alt="Network Hub popup">

</div>

### Desktop Integration

![Desktop Preview](screenshots/desktop.png)

## Features

- Compact network information popup
- Custom SVG globe panel icon
- Optional country-code display
- Country flag in the popup
- Public IP and IP version information
- Approximate IP-based geolocation
- Privacy Mode
- Explicit online consent
- Manual and smart refresh
- Linux network-change detection
- Smooth hover animations
- Adaptive panel presentation
- No separate persistent background daemon
- Local installation without root privileges

## Network Information

| Information | Description |
|-------------|-------------|
| Country | Approximate country location |
| Country code | Two-letter country code |
| Flag | Country flag |
| Public IP | Public-facing IP address |
| IP version | IPv4 or IPv6 |
| City | Approximate city |
| Region | Approximate region |
| ISP | Internet service provider |
| Timezone | Reported timezone |

Information availability depends on the external provider.

## Controls

| Action | Function |
|--------|----------|
| Left click | Toggle the popup |
| Middle click | Request a manual refresh |
| Refresh | Update network information |
| Smart Refresh | Monitor network changes |
| Privacy Mode | Hide sensitive displayed information |
| Enable | Allow online requests |
| Disable | Stop new requests and clear displayed data |

## Smart Refresh

Smart Refresh monitors supported Linux network interface,
address and routing changes.

It uses a debounce interval to reduce redundant requests
and includes a five-minute fallback refresh.

## Privacy and Data Usage

Online requests are disabled by default on a fresh installation.

The widget asks for permission before enabling online requests.

When enabled, it contacts [ipwho.is](https://ipwho.is/) over HTTPS.

The external service receives your public IP address.

- No account or API key is required.
- Privacy Mode hides IP, city, region, ISP and timezone.
- Country information may remain visible.
- Privacy Mode does not disable network requests.
- Use Disable to stop new requests and clear displayed data.

IP-based location is approximate and may be inaccurate,
particularly when using VPNs, proxies or shared connections.

## Requirements

- KDE Plasma 6
- Qt 6 and QtQuick
- Plasma5Support executable data engine
- Linux network-monitoring support for Smart Refresh
- `/usr/bin/curl`
- `/usr/bin/python` with Python 3
- GNU `timeout`
- `kpackagetool6` for command-line installation

Optional fonts:

- Google Sans
- Noto Color Emoji
- A monospace font

### Development Environment

| Component | Details |
|-----------|---------|
| Distribution | Arch Linux |
| Desktop | KDE Plasma 6.8.4 |
| Language | QML |
| Author | IR-MB |

Other distributions and Plasma versions have not been
independently verified.

## Installation

### Method 1 — Download a Release

Download the package from the [Releases](https://github.com/Irmb7108/IR-MB-Network-Hub/releases) page.

```bash
kpackagetool6 --type Plasma/Applet --install ./IR-MB-Network-Hub-v1.3.2.plasmoid
```

Alternatively, use Plasma's local widget installation dialog.

### Method 2 — Install from Source

```bash
git clone https://github.com/Irmb7108/IR-MB-Network-Hub.git
cd IR-MB-Network-Hub
bash install.sh
```

The installer backs up an existing local installation before
an approved upgrade.

Do not run the installer as root.

### Method 3 — Manual Installation

From a clean repository checkout:

```bash
kpackagetool6 --type Plasma/Applet --install ./package
```

## Adding the Widget

1. Right-click your Plasma panel.
2. Enter Edit Mode.
3. Select Add Widgets.
4. Search for `IR-MB Network Hub`.
5. Drag the widget onto your panel.
6. Exit Edit Mode.

The installer does not automatically modify your panel layout.

## Updating

```bash
git pull --ff-only
bash install.sh
```

Alternatively, upgrade a downloaded package:

```bash
kpackagetool6 --type Plasma/Applet --upgrade ./IR-MB-Network-Hub-v1.3.2.plasmoid
```

If Plasma continues using an older version, logging out and
back in may be necessary.

## Uninstallation

Remove the widget from your panel first.

```bash
bash uninstall.sh
```

Or:

```bash
kpackagetool6 --type Plasma/Applet --remove org.irmb.networkhub
```

## Building a Release

Python 3.9 or newer is required.

```bash
bash build.sh
```

Generated files:

```text
dist/
├── IR-MB-Network-Hub-v1.3.2.plasmoid
└── IR-MB-Network-Hub-v1.3.2.plasmoid.sha256
```

### Checksum Verification

Download both release assets into the same directory.

```bash
sha256sum -c IR-MB-Network-Hub-v1.3.2.plasmoid.sha256
```

For locally built files, run verification from `dist/`.

## Design

The widget follows the IR-MB RED PROTOCOL visual identity.

| Element | Color |
|---------|-------|
| Background | `#060F16` |
| Surface | `#0B1920` |
| Hover | `#123039` |
| Cyan | `#25D8DF` |
| Crimson | `#FF3344` |
| Green | `#39E6A1` |
| Amber | `#FFB773` |
| Foreground | `#DCE6EA` |
| Muted | `#829BA6` |

## Project Structure

```text
IR-MB-Network-Hub/
├── package/
│   ├── metadata.json
│   └── contents/
│       ├── config/
│       │   └── main.xml
│       ├── images/
│       │   ├── network-globe.svg
│       │   └── network-hub.svg
│       └── ui/
│           ├── main.qml
│           ├── NetworkEngine.qml
│           └── HubButton.qml
├── screenshots/
│   ├── desktop.png
│   └── preview.png
├── install.sh
├── uninstall.sh
├── build.sh
├── CHANGELOG.md
├── LICENSE
├── README.md
└── README.fa.md
```

## Known Limitations

- Information depends on an external service.
- IP-based geolocation is approximate.
- Provider availability and usage limits may affect updates.
- VPNs and proxies may affect reported locations.
- Smart network monitoring requires Linux.
- Emoji rendering depends on installed fonts.

## Roadmap

- [x] KDE Plasma 6 widget
- [x] Custom SVG icons
- [x] Public IP information
- [x] Country flag and country code
- [x] Privacy Mode
- [x] Smart Refresh
- [x] Release package builder
- [ ] Additional geolocation providers
- [ ] Configurable refresh intervals
- [ ] Additional appearance settings
- [ ] Plasma configuration page
- [ ] KDE Store publication

## Related Projects

- [IR-MB Terminal Hub](https://github.com/Irmb7108/IR-MB-Terminal-Hub)
- [My Dotfiles](https://github.com/Irmb7108/dotfiles)
- [My Neovim Configuration](https://github.com/Irmb7108/nvim)

## Contributing

Issues, suggestions and pull requests are welcome.

Please include your distribution, Plasma version and a description
of the issue.

Remove private information from screenshots and logs before sharing.

## License

GNU General Public License v3.0 or later.

See [LICENSE](LICENSE) for details.

The external information service, desktop wallpapers and third-party
application icons are not distributed as part of the widget package.

---

<div align="center">

### IR-MB // RED PROTOCOL

**Built for Linux. Designed for freedom.**

[GitHub](https://github.com/Irmb7108) •
[Dotfiles](https://github.com/Irmb7108/dotfiles)

`Hello, friend.`

</div>
