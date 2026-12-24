// SPDX-License-Identifier: GPL-2.0-only
#ifndef EVM_KEYS_H
#define EVM_KEYS_H

#include <linux/input.h>
#include <stdint.h>

struct buttons {
    unsigned down;
    unsigned candidate;
    int64_t pressed_us;
};

/* Require one uninterrupted hold and release. Never arm on an initial
 * snapshot, a key repeat or a chord. All times come from evdev. */
static inline unsigned button_event(struct buttons *state, const struct input_event *ev)
{
    unsigned bit;
    int64_t now;

    if (ev->type != EV_KEY || (ev->value != 0 && ev->value != 1))
        return 0;
    if (ev->code == KEY_POWER)
        bit = 1;
    else if (ev->code == KEY_RESTART)
        bit = 2;
    else
        return 0;

    now = (int64_t)ev->input_event_sec * 1000000 + ev->input_event_usec;
    if (ev->value) {
        if (!(state->down & bit)) {
            state->candidate = state->down ? 0 : ev->code;
            state->pressed_us = now;
            state->down |= bit;
        }
        return 0;
    }
    if (!(state->down & bit))
        return 0;
    state->down &= ~bit;
    unsigned candidate = state->candidate;
    state->candidate = 0;
    return candidate == ev->code && now - state->pressed_us >= 2000000 ? candidate : 0;
}

#endif
