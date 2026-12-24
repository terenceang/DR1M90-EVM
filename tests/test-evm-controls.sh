#!/bin/bash
# Exercise the compiled board description, ARM64 key logic and a simulated buzzer.
set -euo pipefail
cd "$(dirname "$0")/.."
work=${BR_WORK:-$HOME/dr1m90-evm-br}
out=$work/buildroot-2025.02.21/output
export PATH="$work/tools/usr/bin:/usr/sbin:/usr/bin:/bin"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
for script in sw/buildroot/board/{post-build.sh,S99evm}; do sh -n "$script"; done
bash -n scripts/build-rootfs.sh

dtb=${1:-build/sw/dtb.bin}
test "$(fdtget "$dtb" /soc/leds/led1 linux,default-trigger)" = heartbeat
test "$(fdtget "$dtb" /soc/leds/led2 linux,default-trigger)" = mmc1
test "$(fdtget "$dtb" /aliases mmc1)" = /soc/mmc@f804a000
test "$(fdtget "$dtb" /soc/keys label)" = hz-dr1-keys
test "$(fdtget "$dtb" /soc/beeper compatible)" = hzhy_gpio-beeper
test "$(fdtget "$dtb" /soc/keys/sw6 linux,code)" = 116
test "$(fdtget "$dtb" /soc/keys/sw7 linux,code)" = 408
porta=$(fdtget "$dtb" /soc/gpio@f8411000/gpio-controller@0 phandle)
for spec in 'leds/led1 7 0' 'leds/led2 8 0' 'keys/sw6 12 1' 'keys/sw7 11 1'; do
    read -r node pin polarity <<<"$spec"
    read -r bank line flag <<<"$(fdtget "$dtb" "/soc/$node" gpios)"
    test "$line $flag" = "$pin $polarity"
    test "$bank" = "$porta"
done

cc=$out/host/bin/aarch64-linux-gcc
"$cc" -Wall -Wextra -Werror -fsyntax-only sw/apps/evm-keys.c
"$cc" -Wall -Wextra -Werror -Isw/apps -x c -o "$tmp/test-keys" - <<'C'
#include "evm-keys.h"
#include <assert.h>

static struct buttons keys;
static unsigned key(int code, int val, int ms)
{
    struct input_event e = { .type = EV_KEY, .code = code, .value = val };
    e.input_event_sec = ms / 1000;
    e.input_event_usec = (ms % 1000) * 1000;
    return button_event(&keys, &e);
}

int main(void)
{
    unsigned codes[] = { KEY_POWER, KEY_RESTART };
    for (int i = 0; i < 2; ++i) {
        unsigned k = codes[i];
        keys = (struct buttons){ .down = 1U << i };
        assert(!key(k, 0, 5000));   /* held during boot */
        assert(!key(k, 1, 5500));
        assert(!key(k, 0, 7499));   /* short */
        assert(!key(k, 1, 7500));
        assert(!key(KEY_ENTER, 1, 7600));
        assert(!key(k, 2, 8900));   /* repeat */
        assert(key(k, 0, 9500) == k);
        assert(!key(k, 0, 9600));   /* duplicate release */
        assert(!key(k, 1, 10000));
        assert(!key(codes[1-i], 1, 11000));
        assert(!key(k, 0, 13000));
        assert(!key(codes[1-i], 0, 14000));
    }
}
C
qemu-aarch64 -L "$out/target" "$tmp/test-keys"

# Substitute only test files and a no-op service launcher. Never open host devices.
sed -e 's|/run/|./|g' -e 's|/dev/beeper|./beeper|g' -e 's/-c .\/beeper/-f .\/beeper/g' \
    -e 's|/proc/cmdline|./cmdline|' -e 's/start-stop-daemon/true/g' \
    sw/buildroot/board/S99evm > "$tmp/init"
cd "$tmp"
ash() { qemu-aarch64 -L "$out/target" "$out/target/bin/busybox" sh init "$@"; }
touch beeper
echo 'root=/dev/ram0 rw' >cmdline
ash start
test ! -s beeper
echo 'root=/dev/mmcblk1p2 rw' >cmdline
ash start
test "$(cat beeper)" = 10
: >beeper
ash start
test ! -s beeper
echo "EVM control tests passed"
