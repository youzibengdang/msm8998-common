#!/usr/bin/env bash
# 用 dtc 从原厂 runtime.dtb 生成 SoC 设备树层 dts/msm8998-v2.1.dtsi。
#
#   tools/regenerate-dtsi.sh [runtime.dtb 的路径]
#
# 不传参数就用仓库根目录的 runtime.dtb。生成结果是派生物，已被 .gitignore 忽略。
set -euo pipefail
HERE=$(cd "$(dirname "$0")/.." && pwd)
STOCK=${1:-$HERE/runtime.dtb}

if ! command -v dtc >/dev/null 2>&1; then
    echo "dtc 不存在：Debian/Ubuntu 用 apt install device-tree-compiler，macOS 用 brew install dtc" >&2
    exit 1
fi
if [ ! -f "$STOCK" ]; then
    echo "找不到原厂 DTB：$STOCK" >&2
    exit 1
fi

mkdir -p "$HERE/dts"
dtc -I dtb -O dts -o "$HERE/dts/msm8998-v2.1.dtsi" "$STOCK"
echo "生成 $HERE/dts/msm8998-v2.1.dtsi（$(( $(wc -c < "$HERE/dts/msm8998-v2.1.dtsi") / 1024 )) KB）"
