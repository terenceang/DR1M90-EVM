#!/bin/bash
# Build ntpd, the BusyBox NTP client, from the BusyBox source in the DR1M90 SDK V1.1.
#   sw/rootfs/vendor/ntp/build.sh <sdk dir> [work dir]
# Writes build/ntpd. The vendor's BusyBox on the board was built without it.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=$(cd "${1:?usage: build.sh <sdk dir> [work dir]}" && pwd)
out=$(cd "$here/../../../.." && pwd)/build
work=${2:-$HOME/dr1m90-evm-build}

mkdir -p "$work" "$out"
rm -rf "$work/busybox"; mkdir "$work/busybox"
tar xf "$sdk/buildroot/dl/busybox/busybox-1.35.0.tar.bz2" -C "$work/busybox" --strip-components=1
cd "$work/busybox"
export ARCH=arm64 CROSS_COMPILE="$sdk/toolchains/aarch64-linux/bin/aarch64-linux-gnu-"
make -s allnoconfig >/dev/null
sed -i -e 's/^# \(CONFIG_\(NTPD\|FEATURE_SYSLOG\|LONG_OPTS\|LFS\)\) is not set/\1=y/' .config
yes '' | make -s oldconfig >/dev/null || true  # "yes" ends with a broken pipe
grep -q '^CONFIG_NTPD=y' .config
make -s -j"${JOBS:-$(nproc)}" busybox
cp busybox "$out/ntpd"
ls -l "$out/ntpd"
