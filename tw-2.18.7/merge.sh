#!/usr/bin/env bash
# 台服 2.18.7 split APK 合并
set -e
cd "$(dirname "$0")"
cat parts/main/main.apk.part-*               > main.apk
cat parts/config/config.arm64_v8a.apk.part-* > config.arm64_v8a.apk
sha256sum main.apk config.arm64_v8a.apk
echo "--- 与 SHA256SUMS 对照，一致即可安装 ---"
