#!/bin/bash
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
src=$repo/sw/buildroot
work=${BR_WORK:-$HOME/dr1m90-evm-br}
out=${EVM_ROOTFS_OUT:-$repo/build/rootfs}
[[ "$work" = /* && "$work" != *[[:space:]]* ]] || { echo "Use an absolute BR_WORK without spaces" >&2; exit 2; }
cid=${EVM_EMMC_CID:-}
[[ -z "$cid" || "$cid" =~ ^[[:xdigit:]]{32}$ ]] || { echo "Invalid EVM_EMMC_CID" >&2; exit 2; }
mkdir -p "$work"
cd "$work"
export PATH="$work/tools/usr/bin:/usr/bin:/bin"
ver=2025.02.21
if ! command -v cpio >/dev/null; then
  apt download cpio
  dpkg-deb -x cpio*.deb tools
fi
test -f br.tar.xz || curl -fLSs "https://buildroot.org/downloads/buildroot-$ver.tar.xz" -o br.tar.xz
echo '858c945fd98894e68c0ee92ed70fe3f083eff32776da25c42605394993ac0a07  br.tar.xz' | sha256sum -c -
test -d "buildroot-$ver" || tar xf br.tar.xz
cd "buildroot-$ver"
mkdir -p board/hz-dr1-evm
install -m755 "$src/board"/{post-build.sh,ps-led,S20psled,S21psshutdown,check-fat,S25bootfs,S39evmphase,S40network} \
    "$repo/sw/rootfs/S45ntpd" board/hz-dr1-evm/
install -m644 "$repo/sw/apps/ps-shutdown.c" board/hz-dr1-evm/
install -m644 "$repo/sw/rootfs/login.sh" board/hz-dr1-evm/
# Replacing this fragment needlessly invalidates BusyBox on every rebuild.
if ! cmp -s "$src/configs/busybox.fragment" board/hz-dr1-evm/busybox.fragment; then
    install -m644 "$src/configs/busybox.fragment" board/hz-dr1-evm/
fi
printf %s "${cid,,}" > board/hz-dr1-evm/emmc.cid
if [ ! -s board/hz-dr1-evm/root.hash ]; then
    read -rs -p "Root password for this EVM: " pass
    echo
    test -n "$pass"
    (umask 077; printf '%s\n' "$pass" | openssl passwd -6 -stdin >board/hz-dr1-evm/root.hash)
    unset pass
fi
cp "$src/configs/hz_dr1_evm_defconfig" configs/
make hz_dr1_evm_defconfig
make -j"${JOBS:-$(nproc)}"
mkdir -p "$out"
cp -L output/images/rootfs.{ext2.gz,cpio.gz} "$out/"
cp .config "$out/buildroot.config"
cd "$out"
gzip -t rootfs.*.gz
sha256sum rootfs.*.gz > SHA256SUMS
sha256sum -c SHA256SUMS
