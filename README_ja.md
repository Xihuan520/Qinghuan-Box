<div align="center">

<img src="assets/images/icon.png" alt="Qinghuan Box" width="96">

# Qinghuan Box

**若者のためのオープンソース・ローカルプロキシツールボックス**
ルール振り分け · サブスク管理 · アプリ別プロキシ · リクエスト可視化
すべて端末上で動作。広告なし、データ収集なし。

[简体中文](README_zh_CN.md) · [English](README.md) · [Español](README_es.md) · [Русский](README_ru.md) · [العربية](README_ar.md) · [Français](README_fr.md) · **日本語** · [한국어](README_ko.md)

[![Release](https://img.shields.io/github/v/release/Xihuan520/Qinghuan-Box?style=flat-square&label=release)](https://github.com/Xihuan520/Qinghuan-Box/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Xihuan520/Qinghuan-Box/total?style=flat-square&logo=github)](https://github.com/Xihuan520/Qinghuan-Box/releases)
[![License](https://img.shields.io/github/license/Xihuan520/Qinghuan-Box?style=flat-square)](LICENSE)

[ダウンロード](#ダウンロード) · [インストール](#インストール) · [使い方](#使い方) · [ソースからビルド](#ソースからビルド) · [免責事項](#免責事項)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
  <img alt="Qinghuan Box 実機画面：ダッシュボード、プロキシ、ツール" src="snapshots/preview.png" width="100%">
</picture>

## はじめに

Qinghuan Box（清欢盒子）は、GPL-3.0 ライセンスで公開され、**風清歓（Feng Qinghuan）** がメンテナンスするオープンソースのローカルプロキシツールボックスです。

ルール振り分け、サブスクリプション管理、アプリ別プロキシ、リクエストの可視化を提供します。すべての設定とデータはユーザーの端末に保存され、広告、プライバシーデータの収集、トラッキングや分析モジュールはありません。

> 本ソフトウェアはプロキシノード、サブスクリプションリンク、ネットワーク接続サービスを**一切提供しません**。サブスクリプションとノードは別途サービスプロバイダーから購入する必要があります。

## 主な機能

- **ルール振り分け**：ドメイン、IP、GeoIP、GeoSite によるスマートな振り分け。ルール / グローバル / 直接接続モードを切り替え可能。
- **サブスク管理**：サブスクリプションのインポート・更新・複数プロファイルの切り替え、内蔵エディタとオーバーライドスクリプト。
- **アプリ別プロキシ**：アプリごとにプロキシポリシーを設定（Android の per-app proxy）。
- **リクエスト可視化**：接続、リクエスト、DNS クエリ、ログをリアルタイム表示。
- **複数プロトコル**：mihomo（Clash.Meta）コアを搭載し、一般的なプロトコルと UDP/QUIC 転送に対応。
- **バックアップと復元**：ローカルファイルと WebDAV。
- **多言語**：簡体字中国語、English、Español、Русский、العربية、Français、日本語、한국어。アラビア語は RTL レイアウトに完全対応。
- **ローカルファースト**：データは端末に保存され、アップロード・追跡・広告は行いません。

## ダウンロード

最新版は [GitHub Releases](https://github.com/Xihuan520/Qinghuan-Box/releases) から入手できます。

| プラットフォーム | 現在のリリース | 備考 |
| --- | --- | --- |
| Android | `Qinghuan-Box-0.9.5-arm64-ar.apk`（arm64-v8a） | ほとんどのスマホは arm64 版 |
| Windows / macOS / Linux | ソースからビルド | 下記のビルド手順を参照 |

> このパッケージはデバッグ署名です。別の署名の Qinghuan Box / FlClash がインストールされている場合は、先にアンインストールしてください（署名が異なると上書きインストールできません）。

## インストール

1. アーキテクチャに合った APK をダウンロードしてインストールし、「不明なアプリのインストール」を許可します。
2. 初回起動時に**免責事項**を読み、同意します。バージョンによっては確認文の入力が必要です。
3. 「プロファイル」で自分のサブスクリプションまたはノードをインポートし、ダッシュボードからプロキシを開始します。
4. vivo iQOO 7（Android 12）でインストール、上書きアップグレード、言語切り替えを検証済みです。

- パッケージ名：`com.follow.clash.dev`
- versionName：`0.9.5`
- versionCode：`2026121202`

## 使い方

**リンクからプロファイルをインポート。** `clash://install-config?url=<URL エンコードされたサブスクリプションリンク>` などのスキームに対応します。

```text
clash://install-config?url=<URL エンコードされたサブスクリプションリンク>
```

**Android 自動化。** Tasker や MacroDroid などから次のアクションを送信できます。

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

adb からも起動できます。

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## ソースからビルド

[Flutter](https://docs.flutter.dev/get-started/install) 3.50、[Go](https://go.dev/dl/) 1.27、[Rust](https://www.rust-lang.org/)（rustup 経由）が必要です。Android は任意の OS でビルドできますが、デスクトップ版は対応する OS 上でビルドしてください。

```bash
git clone --recursive https://github.com/Xihuan520/Qinghuan-Box.git
cd Qinghuan-Box
flutter pub get
dart run tool/package.dart android   # または windows、macos、linux
```

Android の成果物は `build/app/outputs/flutter-apk/` に出力されます。Go コアと Rust ライブラリは Flutter のビルド中にコンパイルされます。

## 免責事項

1. Qinghuan Box はオープンソースのコアを用いたローカルプロキシツールボックスで、GPL-3.0 ライセンスの下、風清歓がメンテナンスしています。
2. 本ソフトウェアはプロキシノード、サブスクリプションリンク、ネットワーク接続サービスを提供しません。これらは別途サービスプロバイダーから購入してください。
3. 利用者は所在地の法令を遵守し、本ソフトウェアを合法的に使用するものとし、いかなる違法目的にも使用してはなりません。
4. サブスクリプション、ノード情報、ルールファイル、アイコン、スキンなどの第三者コンテンツは第三者により提供され、その合法性・正確性・安全性・完全性を保証しません。
5. 本ソフトウェアは「現状のまま」提供され、明示または黙示の保証はありません。法律で認められる最大限の範囲で、利用により生じた直接・間接の損害について作者は責任を負いません。
6. すべての設定、サブスクリプション、ルールは利用者の端末にローカル保存され、利用者自身が管理します。第三者プロキシプロバイダーのプライバシーポリシーはその提供者の責任です。

> 初回起動時に表示されるアプリ内の完全な免責事項が優先されます。

## プライバシーとデータ

本ソフトウェアは利用者のプライバシーデータをアップロードしません。すべての設定・サブスクリプション・ルールは端末に保存され、トラッキングや分析モジュールは含まれません。

## フィードバックとサポート

問題がある場合は [GitHub Issues](https://github.com/Xihuan520/Qinghuan-Box/issues) に issue を作成するか（Issues の有効化が必要）、リリースページにコメントしてください。報告時は端末モデル、Android バージョン、アプリバージョン、再現手順、関連ログを添えてください（サブスクリプションリンクやノード情報はマスクしてください）。

## オープンソースライセンスと謝辞

本プロジェクトは [GPL-3.0 ライセンス](LICENSE) の下で公開されています。

- GPL-3.0 のオープンソースソフトウェアを基に構築されており、著作権表示は各ソースファイルのヘッダーと `LICENSE` ファイルに残しています。
- 同梱の mihomo（Clash.Meta）コアおよびその他のオープンソースコンポーネントの著作権は各作者に帰属します。
- アプリアイコンなどの第三者素材の著作権は元の所有者に帰属します。

## 作者

風清歓（GitHub：[Xihuan520](https://github.com/Xihuan520)）

---

このプロジェクトが役に立った場合は、ぜひ Star ⭐ をお願いします。
