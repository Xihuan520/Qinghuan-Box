# Android arm64 构建说明（阿拉伯语版）

本 fork 在官方 FlClash 基础上新增了**阿拉伯语（ar）**，并保留汉语、英语、俄语、西班牙语等语言切换。语言在「设置 → 语言」中选择，阿拉伯语界面自动 RTL 镜像。

## 已验证的工具链

| 组件 | 版本 |
| --- | --- |
| Flutter | 3.50.1（Dart 3.14.0） |
| Go | 1.27.x（`core/` 与 Clash.Meta 子模块） |
| Rust | 1.99.x（`rust_api` / rquickjs） |
| JDK | 17 |
| Android SDK | platform 37、build-tools 37.0.0 |
| NDK | r28c（`28.2.13676358`） |
| Gradle / AGP | 9.8.0 / 9.4.1（由 wrapper 与 `android/settings.gradle.kts` 决定） |

> 低内存机器（≤4GB、无 swap）建议在 `android/gradle.properties` 中降低 Gradle 堆与并发：
> `org.gradle.jvmargs=-Xmx1024m -XX:MaxMetaspaceSize=384m`、
> `org.gradle.workers.max=1`、`org.gradle.daemon=false`，
> 并在构建前 `export GOMAXPROCS=1 CARGO_BUILD_JOBS=1 GOFLAGS=-p=1`。

## 构建步骤

```bash
# 1. 拉取源码与子模块（注意：本 fork 把 .gitmodules 的 SSH 地址改成了 HTTPS）
git clone --recursive https://github.com/Xihuan520/FlClash.git
cd FlClash

# 2. 安装 Dart 依赖并生成本地化代码（会生成 lib/l10n/l10n_ar.dart）
flutter pub get
flutter gen-l10n

# 3. NDK r28 兼容补丁（见下一节）。每次 cargo 重新拉取 rquickjs-sys 后重跑即可，幂等。
python3 scripts/patch-rquickjs-ndk28.py --api 35

# 4. 构建 arm64 release APK
flutter build apk --release --target-platform android-arm64
# 产物：build/app/outputs/flutter-apk/app-release.apk
```

若 `android/local.properties` 未自动生成，手动写入：

```properties
sdk.dir=/path/to/Android/Sdk
flutter.sdk=/path/to/flutter
```

## NDK r28 与 rquickjs-sys 的 stdbool.h 问题

NDK r28 移除了顶层 `sysroot/usr/include/stdbool.h` 包装头，C 标准头文件改到 clang 资源目录
`toolchains/llvm/prebuilt/<host>/lib/clang/<ver>/include`。`rquickjs-sys` 的 bindgen 在 rustc
进程内运行，无法自行推导该 resource-dir，会报错：

```
quickjs.h:30:10: fatal error: 'stdbool.h' file not found
```

`scripts/patch-rquickjs-ndk28.py` 会在 cargo registry 中找到 `rquickjs-sys-*/build.rs`，
为 Android 目标追加 `--target=aarch64-linux-android<api>` 与 clang 内置 include 目录。
脚本只修改本机 cargo 缓存，不改动仓库源码；重复执行安全（以 `xihuan-ndk28-clang-inc`
标记判断是否已打补丁）。

## 签名与包名

- 上游 release 构建默认使用 debug 签名，`applicationId` 为 `com.follow.clash`，
  本 fork 的开发包为 `com.follow.clash.dev`（见 `android/app/build.gradle.kts`）。
- 正式分发请配置自己的 keystore，并遵守 GPL-3.0：保留 LICENSE 与版权声明、
  以相同协议开源修改后的源码，不得冒用 FlClash 官方名称或商标。

## 合规提示

本项目仅为客户端软件，不内置、不提供任何节点或订阅，也不提供翻墙运营服务。
请遵守所在国家/地区的法律法规与网络使用规定。
