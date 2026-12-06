#!/usr/bin/env bash
# 赛马拟人游戏 客户端分包 → 还原成两个 apk
# 用法：把本仓库 git clone 或下载解压后，在本目录执行 bash merge.sh
set -euo pipefail
cd "$(dirname "$0")"

echo "[1/3] 拼接主包 main.apk ..."
cat parts/main/main.apk.part-* > main.apk

echo "[2/3] 拼接 arm64_v8a 配置分包 config.arm64_v8a.apk ..."
cat parts/config/config.arm64_v8a.apk.part-* > config.arm64_v8a.apk

echo "[3/3] 校验 sha256 ..."
sha256sum main.apk config.arm64_v8a.apk

echo
echo "期望值："
echo "  62c9206c6d02b624b9bbc0b4d8f9cfe62a54de2b7b066062c4db2b2f325d53ca  main.apk"
echo "  365755f62821a1dcc99a8bbed6230ed2eccae0b27f9ae579654e7079080f838d  config.arm64_v8a.apk"
echo
echo "安装（split APK 必须两个一起装）："
echo "  adb install-multiple -r main.apk config.arm64_v8a.apk"
