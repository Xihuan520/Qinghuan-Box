<div align="center">

<img src="assets/images/icon.png" alt="Qinghuan Box" width="96">

# Qinghuan Box

**An open-source local proxy toolbox built for young users**
Rule routing · Subscriptions · Per-app proxy · Request inspector
Runs entirely on-device. No ads, no data collection.

[简体中文](README_zh_CN.md) · **English** · [Español](README_es.md) · [Русский](README_ru.md) · [العربية](README_ar.md) · [Français](README_fr.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

[![Release](https://img.shields.io/github/v/release/Xihuan520/Qinghuan-Box?style=flat-square&label=release)](https://github.com/Xihuan520/Qinghuan-Box/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Xihuan520/Qinghuan-Box/total?style=flat-square&logo=github)](https://github.com/Xihuan520/Qinghuan-Box/releases)
[![License](https://img.shields.io/github/license/Xihuan520/Qinghuan-Box?style=flat-square)](LICENSE)

[Download](#download) · [Installation](#installation) · [Usage](#usage) · [Build from source](#build-from-source) · [Disclaimer](#disclaimer)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
  <img alt="Qinghuan Box real-device UI: dashboard, proxies and toolbox" src="snapshots/preview.png" width="100%">
</picture>

## Introduction

Qinghuan Box is an open-source local proxy toolbox released under the GPL-3.0 license and maintained by **Feng Qinghuan**.

It provides rule routing, subscription management, per-app proxy and request visualization. All configuration and data stay on the user's device. There are no ads, no privacy data collection, and no tracking or analytics modules.

> This software does **not** provide any proxy nodes, subscription links or network access services. Subscriptions and nodes must be purchased separately from a service provider.

## Features

- **Rule routing**: smart routing by domain, IP, GeoIP and GeoSite, with Rule / Global / Direct modes.
- **Subscriptions**: import, update and switch between multiple profiles, with a built-in editor and override scripts.
- **Per-app proxy**: assign proxy policies to individual apps (Android per-app proxy).
- **Request inspector**: live connections, requests, DNS queries and logs for troubleshooting.
- **Multiple protocols**: powered by the mihomo (Clash.Meta) core, with common protocols and UDP/QUIC forwarding.
- **Backup & restore**: local files and WebDAV backups.
- **Multi-language**: Simplified Chinese, English, Español, Русский, العربية, Français, 日本語 and 한국어; Arabic fully supports RTL layout.
- **Local-first**: all data is stored on the device; nothing is uploaded, tracked or advertised.

## Download

Get the latest build from [GitHub Releases](https://github.com/Xihuan520/Qinghuan-Box/releases).

| Platform | Current release | Notes |
| --- | --- | --- |
| Android | `Qinghuan-Box-0.9.5-arm64-ar.apk` (arm64-v8a) | Most phones use the arm64 build |
| Windows / macOS / Linux | Build from source | See the build instructions below |

> This package is signed with a debug key. If another-signed Qinghuan Box / FlClash is already installed, uninstall it first (different signatures cannot overwrite each other).

## Installation

1. Download the APK for your architecture and install it; allow "Install unknown apps" when prompted.
2. On first launch, read and accept the **disclaimer**. Some versions also require typing a confirmation sentence.
3. Import your own subscription or nodes under "Profiles", then start the proxy from the dashboard.
4. Installation, in-place upgrades and language switching have been verified on a vivo iQOO 7 (Android 12).

- Package: `com.follow.clash.dev`
- versionName: `0.9.5`
- versionCode: `2026121202`

## Usage

**Import a profile from a link.** Schemes such as `clash://install-config?url=<URL-encoded subscription link>` are supported.

```text
clash://install-config?url=<URL-encoded subscription link>
```

**Android automation.** Apps such as Tasker or MacroDroid can send these actions:

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

You can also trigger them over adb:

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## Build from source

You need [Flutter](https://docs.flutter.dev/get-started/install) 3.50, [Go](https://go.dev/dl/) 1.27 and [Rust](https://www.rust-lang.org/) (via rustup). Android can be built on any host; desktop builds must run on the matching OS.

```bash
git clone --recursive https://github.com/Xihuan520/Qinghuan-Box.git
cd Qinghuan-Box
flutter pub get
dart run tool/package.dart android   # or windows, macos, linux
```

The Android APK is produced at `build/app/outputs/flutter-apk/`. The Go core and Rust libraries are compiled during the Flutter build.

## Disclaimer

1. Qinghuan Box is an open-source local proxy toolbox built on open-source cores, licensed under GPL-3.0 and maintained by Feng Qinghuan.
2. This software does not provide any proxy nodes, subscription links or network access services. Subscriptions and nodes must be purchased separately from a service provider.
3. Users must comply with the laws and regulations of their region and use the software lawfully; it must not be used for any illegal purpose.
4. Subscriptions, node information, rule files, icons, skins and other third-party content are provided by third parties. The software does not guarantee their legality, accuracy, security or completeness.
5. The software is provided "as is" without any express or implied warranty. To the maximum extent permitted by law, the author is not liable for any direct or indirect damage arising from use of the software.
6. All configurations, subscriptions and rules are stored locally on the user's device and managed by the user. The privacy policies of third-party proxy providers are their own responsibility.

> The full in-app disclaimer shown on first launch takes precedence.

## Privacy & Data

The software does not upload any private user data. All configurations, subscriptions and rules are stored on the device. It contains no tracking or analytics modules.

## Feedback & Support

If you run into issues, open an issue on [GitHub Issues](https://github.com/Xihuan520/Qinghuan-Box/issues) (Issues must be enabled for the repository) or leave a comment on the Release page. When reporting, include your device model, Android version, app version, reproduction steps and relevant logs (redact subscription links and node details).

## Open-source License & Credits

This project is licensed under the [GPL-3.0 License](LICENSE).

- It is built on GPL-3.0 open-source software; copyright notices remain in the source file headers and the `LICENSE` file.
- The bundled mihomo (Clash.Meta) core and other open-source components are copyrighted by their respective authors.
- Third-party assets such as app icons remain the property of their respective owners.

## Author

Feng Qinghuan (GitHub: [Xihuan520](https://github.com/Xihuan520))

---

If this project helps you, consider giving it a Star ⭐.

---

## Copyright Notice

Copyright © 2026 Feng Qinghuan (Qinghuan Box, GitHub: [Xihuan520](https://github.com/Xihuan520)). All rights reserved.

- Except for the rights expressly granted under GPL-3.0 and other applicable open-source licenses, all other rights are reserved by the author.
- This project is licensed under the [GPL-3.0](LICENSE); use, modification and redistribution are subject to its terms. See [LICENSE](LICENSE) for the full text.
- Copyrights of upstream FlClash, mihomo (Clash.Meta) and other third-party components belong to their respective authors; their license and copyright notices remain in the corresponding source files.
