// SPDX-License-Identifier: GPL-2.0-only
#include "evm-keys.h"
#include <errno.h>
#include <fcntl.h>
#include <glob.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <time.h>
#include <unistd.h>

static int open_keys(void)
{
    glob_t paths = {0};
    int fd = -1;

    if (glob("/dev/input/event*", 0, NULL, &paths) == 0) {
        for (size_t i = 0; i < paths.gl_pathc; ++i) {
            char name[64], phys[64];
            fd = open(paths.gl_pathv[i], O_RDONLY | O_CLOEXEC);
            if (fd < 0)
                continue;
            if (ioctl(fd, EVIOCGNAME(sizeof(name)), name) > 0 &&
                strcmp(name, "hz-dr1-keys") == 0 &&
                ioctl(fd, EVIOCGPHYS(sizeof(phys)), phys) > 0 &&
                strcmp(phys, "gpio-keys/input0") == 0)
                break;
            close(fd);
            fd = -1;
        }
    }
    globfree(&paths);
    return fd;
}

static int snapshot(int fd, struct buttons *state)
{
    unsigned char held[(KEY_CNT + 7) / 8] = {0};

    if (ioctl(fd, EVIOCGKEY(sizeof(held)), held) < 0)
        return -1;
    *state = (struct buttons){0};
    if (held[KEY_POWER / 8] & (1 << (KEY_POWER % 8)))
        state->down |= 1;
    if (held[KEY_RESTART / 8] & (1 << (KEY_RESTART % 8)))
        state->down |= 2;
    return 0;
}

int main(void)
{
    int fd = open_keys();
    int clock_id = CLOCK_MONOTONIC;
    struct buttons state;
    int dropped = 0;

    if (fd < 0) {
        fprintf(stderr, "evm-keys: missing hz-dr1-keys input, check the DTB\n");
        return 1;
    }
    if (ioctl(fd, EVIOCSCLOCKID, &clock_id) < 0 || snapshot(fd, &state) < 0) {
        perror("evm-keys: input setup");
        return 1;
    }
    for (;;) {
        struct input_event ev;
        ssize_t n = read(fd, &ev, sizeof(ev));
        if (n < 0 && errno == EINTR)
            continue;
        if (n != sizeof(ev)) {
            fprintf(stderr, "evm-keys: lost input device\n");
            return 1;
        }
        if (ev.type == EV_SYN && ev.code == SYN_DROPPED)
            dropped = 1;
        if (dropped) {
            if (ev.type == EV_SYN && ev.code == SYN_REPORT) {
                if (snapshot(fd, &state) < 0) {
                    perror("evm-keys: resync");
                    return 1;
                }
                dropped = 0;
            }
            continue;
        }
        unsigned action = button_event(&state, &ev);
        if (action) {
            const char *cmd = action == KEY_POWER ? "/sbin/poweroff" : "/sbin/reboot";
            /* BusyBox asks init to run rcK and unmount filesystems. */
            execl(cmd, cmd, (char *)NULL);
            perror(cmd);
        }
    }
}
