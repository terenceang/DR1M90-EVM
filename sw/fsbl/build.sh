#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=$1
work=$2
hpf=$here/../../hw/HZ_DR1_B2B.hpf
git clone -q --shared --no-checkout "$sdk/fsbl" "$work/fsbl"
git -C "$work/fsbl" checkout -q --detach 49f82c5fa83ab4a3c9180495b77e9ef8c20e5b3e
cp "$hpf" "$work/design.hpf"  # the SDK makefile cannot take a path with spaces
fsbl=(make -C "$work/fsbl/solutions/demo/fsbl" CHIP=dr1m90 OUTPUT_DEV=UART0
	COMPILE_PREFIX="$sdk/toolchains/aarch64-bm/bin/aarch64-none-elf-"
	PLAT_DIR="$work/fsbl/solutions/boards/board_dr1x90")
"${fsbl[@]}" HPF_PATH="$work/design.hpf" hpf
"${fsbl[@]}"
"$sdk/toolchains/aarch64-bm/bin/aarch64-none-elf-strip" -o "$work/fsbl.elf" \
	"$work/fsbl/solutions/demo/fsbl/fsbl_dr1m90_PINMUX_MODE1.elf"
