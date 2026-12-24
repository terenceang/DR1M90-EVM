// SPDX-License-Identifier: GPL-2.0+
/* HZ-DR1-EVM powered standby. Only resident EL3 code/data are available. */
#include <asm/io.h>
#include <asm/secure.h>
#include <asm/system.h>

#define GPIO_EXT_PORTA	((void *)0xf8411050)
#define S5		BIT(12)
#define S6		BIT(11)

void __noreturn psci_system_reset(void);

/* Linux leaves the 16550 console configured. Never block wake on its FIFO. */
static void __secure standby_prompt(void)
{
	static char __secure_data prompt[] = "Standby. Hold S6 for 2 seconds to restart.\r\n";
	void *uart = (void *)CONFIG_DEBUG_UART_BASE;
	const char *p;

	for (p = prompt; *p; ++p) {
		unsigned int tries = 100000;

		while (!(readl(uart + (5 << CONFIG_DEBUG_UART_SHIFT)) & BIT(5)))
			if (!--tries)
				return;
		writel(*p, uart);
	}
}

void __secure __noreturn psci_system_off(void)
{
	unsigned long freq, ctl, now, since;
	unsigned int keys, previous = S5;
	bool armed = false, announced = false;

	/* The kernel has parked CPU1 and paused WDT0. Leave both alone.
	 * Wake WFE every 65536 physical ticks (~2 ms) without a Linux IRQ.
	 */
	asm volatile("mrs %0, cntfrq_el0" : "=r" (freq));
	asm volatile("mrs %0, cnthctl_el2" : "=r" (ctl));
	ctl |= CNTHCTL_EL2_EVNT_EN | CNTHCTL_EL2_EVNT_I(15);
	asm volatile("msr cnthctl_el2, %0\n\tisb" : : "r" (ctl));

	since = 0;
	for (;;) {
		wfe();
		keys = ~readl(GPIO_EXT_PORTA) & (S5 | S6);
		asm volatile("isb\n\tmrs %0, cntpct_el0" : "=r" (now));
		if (keys != previous) {
			previous = keys;
			since = now;
		}

		/* Require 50 ms with both keys up after entry or a chord. */
		if (keys & S5) {
			armed = false;
		} else if (!keys && now - since >= freq / 20) {
			armed = true;
			if (!announced) {
				standby_prompt();
				announced = true;
			}
		} else if (keys == S6 && armed && now - since >= 2 * freq) {
			psci_system_reset();
		}
	}
}
