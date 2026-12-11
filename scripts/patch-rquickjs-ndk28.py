#!/usr/bin/env python3
"""Idempotent build fix for rquickjs-sys on Android NDK r28+.

NDK r28 removed the top-level ``sysroot/usr/include/stdbool.h`` wrapper; the
C standard headers now live in the clang resource directory
(``toolchains/llvm/prebuilt/<host>/lib/clang/<ver>/include``). When bindgen
runs inside rustc it cannot derive that resource directory, so generating
the QuickJS bindings fails with::

    quickjs.h:30:10: fatal error: 'stdbool.h' file not found

This script patches the vendored ``rquickjs-sys`` build script in the cargo
registry so that, for an Android target, it adds the clang builtin include
directory and the matching ``--target`` to bindgen.

It is safe to run multiple times (a marker comment is inserted). It only
modifies the local cargo registry cache, never the project source tree.

Usage:
    python3 scripts/patch-rquickjs-ndk28.py [--cargo-home DIR] [--api 35]
"""

from __future__ import annotations

import argparse
import glob
import os
import sys

MARKER = "xihuan-ndk28-clang-inc"
ANCHOR = '        .blocklist_function("JS_DumpMemoryUsage");'

# __API__ is replaced at runtime; Rust braces are kept literal.
PATCH = """
    // xihuan-ndk28-clang-inc: NDK r28 moved stdbool.h/stddef.h into the clang
    // resource dir (lib/clang/<ver>/include). bindgen runs inside rustc and
    // cannot derive that resource dir, so add it explicitly with the target.
    if env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("android") {
        if let Ok(cc) = env::var("CC_aarch64_linux_android") {
            if let Some(bin_dir) = std::path::Path::new(&cc).parent() {
                if let Some(prebuilt) = bin_dir.parent() {
                    let clang_root = prebuilt.join("lib").join("clang");
                    if let Ok(entries) = std::fs::read_dir(&clang_root) {
                        for entry in entries.flatten() {
                            let inc = entry.path().join("include");
                            if inc.join("stdbool.h").exists() {
                                builder = builder
                                    .clang_arg("--target=aarch64-linux-android__API__")
                                    .clang_arg("-isystem")
                                    .clang_arg(inc.to_string_lossy().into_owned());
                            }
                        }
                    }
                }
            }
        }
    }
"""


def find_build_scripts(cargo_home: str) -> list[str]:
    pattern = os.path.join(
        cargo_home, "registry", "src", "*", "rquickjs-sys-*", "build.rs"
    )
    return sorted(glob.glob(pattern))


def patch_file(path: str, api: str) -> bool:
    with open(path, "r", encoding="utf-8") as f:
        src = f.read()

    if MARKER in src:
        print(f"[skip] already patched: {path}")
        return False

    if ANCHOR not in src:
        print(f"[warn] anchor not found, unsupported rquickjs-sys layout: {path}")
        return False

    block = PATCH.replace("__API__", api)
    if not src.endswith("\n"):
        src += "\n"
    src = src.replace(ANCHOR, ANCHOR + "\n" + block, 1)

    with open(path, "w", encoding="utf-8") as f:
        f.write(src)

    print(f"[patched] {path}")
    return True


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument(
        "--cargo-home",
        default=os.environ.get("CARGO_HOME") or os.path.expanduser("~/.cargo"),
    )
    ap.add_argument(
        "--api",
        default=os.environ.get("ANDROID_API", "35"),
        help="Android API level used by the NDK clang target (default: 35)",
    )
    args = ap.parse_args()

    scripts = find_build_scripts(args.cargo_home)
    if not scripts:
        print(
            f"[info] no rquickjs-sys build.rs under {args.cargo_home} "
            "(run `cargo fetch` / `flutter pub get` first)"
        )
        return 0

    changed = 0
    for path in scripts:
        if patch_file(path, args.api):
            changed += 1

    print(f"done: {changed} file(s) patched, {len(scripts)} found")
    return 0


if __name__ == "__main__":
    sys.exit(main())
