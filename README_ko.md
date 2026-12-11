<div align="center">

<img src="assets/images/icon.png" alt="Qinghuan Box" width="96">

# Qinghuan Box

**청년을 위한 오픈소스 로컬 프록시 도구상자**
규칙 라우팅 · 구독 관리 · 앱별 프록시 · 요청 시각화
모든 것이 기기에서 실행됩니다. 광고 없음, 데이터 수집 없음.

[简体中文](README_zh_CN.md) · [English](README.md) · [Español](README_es.md) · [Русский](README_ru.md) · [العربية](README_ar.md) · [Français](README_fr.md) · [日本語](README_ja.md) · **한국어**

[![Release](https://img.shields.io/github/v/release/Xihuan520/Qinghuan-Box?style=flat-square&label=release)](https://github.com/Xihuan520/Qinghuan-Box/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Xihuan520/Qinghuan-Box/total?style=flat-square&logo=github)](https://github.com/Xihuan520/Qinghuan-Box/releases)
[![License](https://img.shields.io/github/license/Xihuan520/Qinghuan-Box?style=flat-square)](LICENSE)

[다운로드](#다운로드) · [설치](#설치) · [사용법](#사용법) · [소스에서 빌드](#소스에서-빌드) · [면책 조항](#면책-조항)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
  <img alt="Qinghuan Box 실제 기기 화면: 대시보드, 프록시, 도구" src="snapshots/preview.png" width="100%">
</picture>

## 소개

Qinghuan Box(청환박스)는 GPL-3.0 라이선스로 배포되며 **풍청환(Feng Qinghuan)** 이 유지 관리하는 오픈소스 로컬 프록시 도구상자입니다.

규칙 라우팅, 구독 관리, 앱별 프록시, 요청 시각화 기능을 제공합니다. 모든 설정과 데이터는 사용자 기기에 저장되며, 광고, 개인정보 수집, 추적 또는 분석 모듈이 없습니다.

> 본 소프트웨어는 프록시 노드, 구독 링크, 네트워크 접속 서비스를 **제공하지 않습니다**. 구독과 노드는 별도로 서비스 제공업체에서 구매해야 합니다.

## 주요 기능

- **규칙 라우팅**: 도메인, IP, GeoIP, GeoSite 기반 스마트 라우팅, 규칙/전역/직접 모드 전환.
- **구독 관리**: 구독 가져오기, 업데이트, 여러 프로필 전환, 내장 편집기와 오버라이드 스크립트.
- **앱별 프록시**: 앱마다 프록시 정책을 개별 설정(Android per-app proxy).
- **요청 시각화**: 연결, 요청, DNS 쿼리, 로그를 실시간으로 확인.
- **다양한 프로토콜**: mihomo(Clash.Meta) 코어 기반, 일반적인 프로토콜과 UDP/QUIC 전달 지원.
- **백업 및 복원**: 로컬 파일과 WebDAV.
- **다국어**: 간체 중국어, 영어, 스페인어, 러시아어, 아랍어, 프랑스어, 일본어, 한국어. 아랍어는 RTL 레이아웃을 완전 지원.
- **로컬 우선**: 데이터는 기기에 저장되며 업로드, 추적, 광고가 없습니다.

## 다운로드

최신 버전은 [GitHub Releases](https://github.com/Xihuan520/Qinghuan-Box/releases)에서 받을 수 있습니다.

| 플랫폼 | 현재 릴리스 | 비고 |
| --- | --- | --- |
| Android | `Qinghuan-Box-0.9.5-arm64-ar.apk`(arm64-v8a) | 대부분의 휴대폰은 arm64 버전 |
| Windows / macOS / Linux | 소스에서 빌드 | 아래 빌드 안내 참고 |

> 이 패키지는 디버그 서명으로 되어 있습니다. 서명이 다른 Qinghuan Box / FlClash가 이미 설치되어 있다면 먼저 제거하세요(서명이 다르면 덮어쓰기 설치가 불가능합니다).

## 설치

1. 아키텍처에 맞는 APK를 다운로드하여 설치하고, "알 수 없는 앱 설치"를 허용하세요.
2. 첫 실행 시 **면책 조항**을 읽고 동의합니다. 일부 버전에서는 확인 문장을 입력해야 합니다.
3. "프로필"에서 본인의 구독 또는 노드를 가져온 뒤 대시보드에서 프록시를 시작합니다.
4. vivo iQOO 7(Android 12)에서 설치, 덮어쓰기 업그레이드, 언어 전환을 검증했습니다.

- 패키지: `com.follow.clash.dev`
- versionName: `0.9.5`
- versionCode: `2026121202`

## 사용법

**링크로 프로필 가져오기.** `clash://install-config?url=<URL 인코딩된 구독 링크>` 등의 스키마를 지원합니다.

```text
clash://install-config?url=<URL 인코딩된 구독 링크>
```

**Android 자동화.** Tasker, MacroDroid 같은 앱에서 다음 액션을 보낼 수 있습니다.

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

adb로도 실행할 수 있습니다.

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## 소스에서 빌드

[Flutter](https://docs.flutter.dev/get-started/install) 3.50, [Go](https://go.dev/dl/) 1.27, [Rust](https://www.rust-lang.org/)(rustup 사용)가 필요합니다. Android는 어떤 OS에서도 빌드할 수 있지만, 데스크톱 버전은 해당 OS에서 빌드해야 합니다.

```bash
git clone --recursive https://github.com/Xihuan520/Qinghuan-Box.git
cd Qinghuan-Box
flutter pub get
dart run tool/package.dart android   # 또는 windows, macos, linux
```

Android APK는 `build/app/outputs/flutter-apk/`에 생성됩니다. Go 코어와 Rust 라이브러리는 Flutter 빌드 과정에서 함께 컴파일됩니다.

## 면책 조항

1. Qinghuan Box는 오픈소스 코어를 기반으로 한 로컬 프록시 도구상자이며 GPL-3.0 라이선스로 배포되고 풍청환이 유지 관리합니다.
2. 본 소프트웨어는 프록시 노드, 구독 링크, 네트워크 접속 서비스를 제공하지 않습니다. 이들은 별도로 서비스 제공업체에서 구매해야 합니다.
3. 사용자는 거주 지역의 법률과 규정을 준수하고 합법적으로 사용해야 하며, 어떠한 불법 목적으로도 사용할 수 없습니다.
4. 구독, 노드 정보, 규칙 파일, 아이콘, 스킨 등 제3자 콘텐츠는 제3자가 제공하며, 본 소프트웨어는 이들의 합법성, 정확성, 보안, 완전성을 보장하지 않습니다.
5. 본 소프트웨어는 명시적이거나 묵시적인 보증 없이 "있는 그대로" 제공됩니다. 법이 허용하는 최대 범위 내에서 사용으로 인한 직접적·간접적 손해에 대해 저자는 책임을 부담하지 않습니다.
6. 모든 설정, 구독, 규칙은 사용자 기기에 로컬로 저장되고 사용자가 관리합니다. 제3자 프록시 제공업체의 개인정보 처리방침은 해당 제공업체의 책임입니다.

> 첫 실행 시 표시되는 앱 내 전체 면책 조항이 우선합니다.

## 개인정보 및 데이터

본 소프트웨어는 사용자의 개인정보를 업로드하지 않습니다. 모든 설정, 구독, 규칙은 기기에 저장되며 추적이나 분석 모듈이 없습니다.

## 피드백 및 지원

문제가 발생하면 [GitHub Issues](https://github.com/Xihuan520/Qinghuan-Box/issues)에 이슈를 등록하거나(Issues 활성화 필요) 릴리스 페이지에 댓글을 남겨주세요. 신고 시 기기 모델, Android 버전, 앱 버전, 재현 단계, 관련 로그를 함께 제공해 주세요(구독 링크와 노드 정보는 마스킹하세요).

## 오픈소스 라이선스 및 감사

본 프로젝트는 [GPL-3.0 라이선스](LICENSE)로 배포됩니다.

- GPL-3.0 오픈소스 소프트웨어를 기반으로 구축되었으며, 저작권 표시는 각 소스 파일 헤더와 `LICENSE` 파일에 유지됩니다.
- 내장된 mihomo(Clash.Meta) 코어 및 기타 오픈소스 구성 요소의 저작권은 각 원저작자에게 있습니다.
- 앱 아이콘 등 제3자 소재의 저작권은 원소유자에게 있습니다.

## 저자

풍청환(GitHub: [Xihuan520](https://github.com/Xihuan520))

---

이 프로젝트가 도움이 되었다면 Star ⭐를 눌러주세요.
