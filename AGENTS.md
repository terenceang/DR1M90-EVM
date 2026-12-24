# HZ-DR1-EVM project base

This repository is the shared starting point for projects on the 1 GiB DR1M90-EVM.

**Treat the DR1M90-EVM base as read-only when working on another project.**
Do not edit the base checkout through a link or script, write build outputs
there, or push to the base remote from another project. Keep changes in the
derived project's own repository. Make shared updates directly in the base
repository only when explicitly requested.

Keep the reusable board support independent of application branding, a particular
checkout, private credentials, and removable media. Put application code in
`sw/apps/` and FPGA logic in `hw/rtl/`. Follow the existing TD project hierarchy.

## Hardware and processor handoff

* `hw/HZ_DR1_B2B.al` lists the FPGA sources. `hw/build.tcl` mirrors TD's run settings.
  TD can exit zero after a failure. `scripts/build-fpga.ps1` checks its success
  marker and the final setup and hold slacks.
* The block design contains hand edits for the VDMA and video clocks. Inspect changes
  to `hw/design_0/` after TD regeneration. See `CLAUDE.md` for the HDMI architecture.
* Keep `hw/HZ_DR1_B2B.hpf`, the bitstream and the Linux device tree synchronized.
  Develop kernel changes in the Linux work tree, then regenerate the patch as
  described in [the build guide](docs/build.md). The SDK and linked vendor folder
  are reference inputs.
* Keep generated images, build trees, backups, vendor downloads, root password
  hashes and TD licences out of Git.

## Reusable board services

Keep the HZ-DR1-EVM login, HDMI console, SSH/SFTP, gigabit DHCP and recovery
paths usable without an application or a particular card. Keep credentials and
per-unit CIDs, MAC overrides and data UUIDs out of shared source. Buildroot
2025.02.21 installs the board services. Update both the staging script and
post-build hook when changing the set of files.

Keep the GPIO keys, watchdog and PSCI code together. Linux owns S5 shutdown
and S6 reboot after a two-second hold and release. During power-off Linux
pauses WDT0 and resident U-Boot firmware waits for S6. Standby must run
entirely from secure code and data. Preserve normal reset, WDT0 startup
(60 seconds, serviced every five), LED triggers and the single startup beep.

## Verification

Use `scripts/build-system.ps1` for the complete build. Individual test commands
are in [docs/build.md](docs/build.md). Distinguish host checks and simulation
from a successful on-board boot. The full system output is `build/system/`.
See [the board guide](docs/board.md) for boot stages, storage and recovery.
Building does not flash, reboot or change the attached board.

Run the PS, rootfs, offline filesystem and control tests in `tests/`. On a
board, back up first, verify the target and RAM-test U-Boot before flashing.
Keep QSPI writes below `0x500000` and preserve the SPI environment at
`0x520000`. Install the matching checker, kernel and DTB on eMMC p1.
Preserve the partition layout, user data and microSD. Verify both reboot
and powered standby beyond the watchdog timeout, then S6 restart. Record
any untested physical behavior separately from software observations.
