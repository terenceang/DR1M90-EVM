# U-Boot

`upstream/` contains the EVM port, defconfig, environment, PSCI handoff and
RAM test for U-Boot 2026.10. The implementation imports low-level hardware support
from the pinned Anlogic source using `vendor/prepare.sh`. The `vendor/` directory
also holds the older SDK patches and full, lean and legacy build profiles.

See [build instructions](../../docs/build.md) and [board recovery](../../docs/board.md).
