#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${OUT_DIR:-out}"
CONFIG_FILE="${1:-vayu_defconfig}"
DEFCONFIG_PATH="arch/arm64/configs/${CONFIG_FILE}"

cleanup() {
  rm -rf "$OUT_DIR"
}
trap cleanup EXIT

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"

make -j"$(nproc)" O="$OUT_DIR" ARCH=arm64 SUBARCH=arm64 LLVM=1 \
  vendor/sm8150-perf_defconfig \
  vendor/debugfs.config \
  vendor/xiaomi/sm8150-common.config \
  vendor/xiaomi/vayu.config

make -j"$(nproc)" O="$OUT_DIR" ARCH=arm64 SUBARCH=arm64 LLVM=1 olddefconfig
make -j"$(nproc)" O="$OUT_DIR" ARCH=arm64 SUBARCH=arm64 LLVM=1 savedefconfig
cp "$OUT_DIR/defconfig" "$DEFCONFIG_PATH"

echo "Saved $DEFCONFIG_PATH and cleaned $OUT_DIR"
