/* SPDX-License-Identifier: GPL-2.0+ */
/* Temporary RAM chain-load only. FSBL loads the actual u-boot.bin directly. */
.section .text.start,"ax"
.global _start
_start:
 mrs x0, CurrentEL
 cmp x0, #12
 b.ne wrong_el
 msr daifset, #0xf
 mov x0, #0
 bl __asm_dcache_all
 dsb sy
 mrs x0, sctlr_el3
 bic x0, x0, #1
 bic x0, x0, #4
 bic x0, x0, #0x1000
 msr sctlr_el3, x0
 isb
 tlbi alle3
 ic iallu
 dsb sy
 isb
 mov x0, #0
 mov x1, #0
 mov x2, #0
 mov x3, #0
 mov x9, #0x200000
 br x9
wrong_el:
 mov x0, #1
 ret
