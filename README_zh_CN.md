<div align="center">

<img src="assets/images/icon.png" alt="Qinghuan Box" width="96">

# Qinghuan Box（清欢盒子）

**一款为年轻人打造的开源本地代理工具箱**
规则分流 · 订阅管理 · 应用分流 · 请求可视化
全部在本地运行，无广告、不收集数据

**简体中文** · [English](README.md) · [Español](README_es.md) · [Русский](README_ru.md) · [العربية](README_ar.md) · [Français](README_fr.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

[![Release](https://img.shields.io/github/v/release/Xihuan520/Qinghuan-Box?style=flat-square&label=release)](https://github.com/Xihuan520/Qinghuan-Box/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Xihuan520/Qinghuan-Box/total?style=flat-square&logo=github)](https://github.com/Xihuan520/Qinghuan-Box/releases)
[![License](https://img.shields.io/github/license/Xihuan520/Qinghuan-Box?style=flat-square)](LICENSE)

[下载](#下载) · [安装说明](#安装说明) · [使用指南](#使用指南) · [从源码构建](#从源码构建) · [免责声明](#免责声明)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
  <img alt="Qinghuan Box 真机界面：仪表盘、代理节点与工具箱" src="snapshots/preview.png" width="100%">
</picture>

## 简介

Qinghuan Box（清欢盒子）是一款开源的本地代理工具箱，基于 GPL-3.0 协议发布，由作者**风清欢**维护。

软件提供规则分流、订阅管理、应用分流、请求可视化等功能，全部配置与数据均保存在用户设备本地，无广告、不收集任何隐私数据，也不含用户追踪或数据分析模块。

> 本软件**不提供任何代理节点、订阅链接或网络接入服务**，订阅与节点需自行向服务商购买获取。

## 功能特性

- **规则分流**：支持按域名、IP、GeoIP、GeoSite 等规则智能分流，可切换规则 / 全局 / 直连模式。
- **订阅管理**：支持订阅链接导入、更新、多配置切换，内置配置编辑器与覆写脚本。
- **应用分流**：可按应用单独设置代理策略（Android 分应用代理）。
- **请求可视化**：实时查看连接、请求、DNS 查询与日志，便于排查问题。
- **多协议支持**：基于 mihomo（Clash.Meta）内核，支持常见代理协议与 UDP / QUIC 转发。
- **备份恢复**：支持本地文件与 WebDAV 备份。
- **多语言**：简体中文、English、Español、Русский、العربية、Français、日本語、한국어；阿拉伯语完整支持 RTL 从右到左布局。
- **本地优先**：所有数据保存在本机，不上传、不追踪、无广告。

## 下载

前往 [GitHub Releases](https://github.com/Xihuan520/Qinghuan-Box/releases) 下载最新版本。

| 平台 | 当前发布 | 说明 |
| --- | --- | --- |
| Android | `Qinghuan-Box-0.9.5-arm64-ar.apk`（arm64-v8a） | 绝大多数手机选择 arm64 版本 |
| Windows / macOS / Linux | 可从源码自行构建 | 桌面端构建方式见下方说明 |

> 本包使用 debug 签名。若手机已安装其他签名的 Qinghuan Box / FlClash，需先卸载旧版（签名不同无法覆盖安装）。

## 安装说明

1. 下载对应架构的 APK 并安装，安装时需允许「未知来源应用」。
2. 首次启动会展示**免责声明**，需阅读并同意；部分版本还需复述一句确认语。
3. 进入后在「配置」中导入自己的订阅或节点，即可在仪表盘开启代理。
4. 已在 vivo iQOO 7（Android 12）真机完成安装、覆盖升级与多语言切换验证。

- 包名：`com.follow.clash.dev`
- versionName：`0.9.5`
- versionCode：`2026121202`

## 使用指南

**通过链接导入配置。** 支持 `clash://install-config?url=<URL 编码后的订阅链接>` 等唤起方式。

```text
clash://install-config?url=<经过 URL 编码的订阅链接>
```

**Android 自动化。** 可通过 Tasker、MacroDroid 等应用发送以下 Action：

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

也可通过 adb 触发：

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## 从源码构建

需要 [Flutter](https://docs.flutter.dev/get-started/install) 3.50、[Go](https://go.dev/dl/) 1.27 与 [Rust](https://www.rust-lang.org/)（通过 rustup 安装）。Android 可在任意系统构建，桌面端需在对应系统上构建。

```bash
git clone --recursive https://github.com/Xihuan520/Qinghuan-Box.git
cd Qinghuan-Box
flutter pub get
dart run tool/package.dart android   # 或 windows、macos、linux
```

Android 构建产物位于 `build/app/outputs/flutter-apk/`。Go 内核与 Rust 库会在 Flutter 构建过程中一并编译。

## 免责声明

1. Qinghuan Box 是一款开源的本地代理工具箱，基于开源内核开发，遵循 GPL-3.0 协议，由作者风清欢维护。
2. 本软件不提供任何代理节点、订阅链接或网络接入服务，订阅与节点需自行向服务商购买获取。
3. 用户应遵守所在地区的法律法规，合理合规使用本软件，不得用于任何非法用途。
4. 订阅链接、节点信息、规则文件、图标、外观皮肤等第三方内容由第三方提供，本软件不保证其合法性、准确性、安全性与完整性。
5. 本软件按「现状」提供，不附带任何明示或暗示的担保；在法律允许的最大范围内，作者不对因使用本软件造成的直接或间接损害承担责任。
6. 所有配置、订阅、规则等数据均保存在用户设备本地，由用户自行管理；第三方代理服务商的隐私政策由其自行负责。

> 首次启动时以应用内展示的完整免责声明为准。

## 隐私与数据

本软件不会上传用户的任何隐私数据，所有配置、订阅、规则均保存在设备本地。软件不含用户追踪或数据分析模块。

## 反馈与支持

如遇到问题，可在 [GitHub Issues](https://github.com/Xihuan520/Qinghuan-Box/issues) 提交（需仓库开启 Issues），或在 Release 页面留言。反馈时建议附上：设备型号、Android 版本、应用版本号、复现步骤与相关日志（注意脱敏订阅链接与节点信息）。

## 开源许可与致谢

本项目遵循 [GPL-3.0 许可证](LICENSE) 开源。

- 本软件基于 GPL-3.0 开源软件构建，相关源码版权声明保留在各源文件头部与 `LICENSE` 文件中。
- 内置的 mihomo（Clash.Meta）内核及其他开源组件，其版权归各自原作者所有。
- 应用图标等第三方素材的版权归原作者所有。

## 作者

风清欢（GitHub：[Xihuan520](https://github.com/Xihuan520)）

---

如果这个项目对你有帮助，欢迎点一个 Star ⭐。

---

## 版权声明

Copyright © 2026 风清欢（Qinghuan Box，GitHub：[Xihuan520](https://github.com/Xihuan520)）。保留所有权利（All Rights Reserved）。

- 除 GPL-3.0 等开源许可明确授予的权利外，本项目的其他权利由作者保留；未经书面许可，不得擅自复制、修改、传播、反向工程或用于商业用途。
- 本项目基于 [GPL-3.0](LICENSE) 开源，使用、修改与再分发须遵守 GPL-3.0 条款，完整许可文本见 [LICENSE](LICENSE)。
- 上游 FlClash、mihomo（Clash.Meta）及其他第三方组件的版权归各自原作者所有，相关许可与版权声明保留在对应源文件中。
