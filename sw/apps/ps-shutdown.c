// Hold PS_KEY0 (SW6, MIO12) to request a normal BusyBox init shutdown.
#include <errno.h>
#include <fcntl.h>
#include <glob.h>
#include <linux/input.h>
#include <poll.h>
#include <stdint.h>
#include <string.h>
#include <sys/ioctl.h>
#include <syslog.h>
#include <time.h>
#include <unistd.h>

// Event numbers can change when a USB keyboard is present.
static int open_keys(void)
{
    glob_t paths;
    int fd = -1;
    if (glob("/dev/input/event*", 0, NULL, &paths))
        return -1;
    for (size_t i = 0; i < paths.gl_pathc; i++) {
        char name[64], phys[64];
        fd = open(paths.gl_pathv[i], O_RDONLY | O_CLOEXEC);
        if (fd < 0)
            continue;
        if (ioctl(fd, EVIOCGNAME(sizeof(name)), name) > 0 &&
            ioctl(fd, EVIOCGPHYS(sizeof(phys)), phys) > 0 &&
            !strcmp(name, "soc:keys") && !strcmp(phys, "gpio-keys/input0"))
            break;
        close(fd);
        fd = -1;
    }
    globfree(&paths);
    return fd;
}

static int64_t now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (int64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
}

static int wait_for_hold(int fd, int hold_ms)
{
    struct pollfd pfd = { .fd = fd, .events = POLLIN };
    int64_t deadline = 0;
    for (;;) {
        int64_t left = deadline - now_ms();
        int timeout = deadline ? (left > 0 ? (int)left : 0) : -1;
        int ready = poll(&pfd, 1, timeout);
        if (ready < 0 && errno == EINTR)
            continue;
        if (ready < 0 || (pfd.revents & (POLLERR | POLLHUP | POLLNVAL)))
            return -1;
        if (!ready)
            return 0;

        struct input_event ev;
        if (read(fd, &ev, sizeof(ev)) != sizeof(ev))
            return -1;
        if (ev.type == EV_SYN && ev.code == SYN_DROPPED)
            deadline = 0;
        if (ev.type != EV_KEY || ev.code != KEY_UP)
            continue;
        if (ev.value == 1)
            deadline = now_ms() + hold_ms;
        else if (ev.value == 0)
            deadline = 0;
    }
}

int main(void)
{
    int fd = open_keys();
    if (fd < 0) {
        syslog(LOG_ERR, "Cannot find DR1M90 GPIO keys");
        return 1;
    }
    while (wait_for_hold(fd, 3000) == 0) {
        // Confirm the button is still down before acting on the timeout.
        unsigned long keys[KEY_CNT / (8 * sizeof(unsigned long)) + 1] = {0};
        const unsigned bits = 8 * sizeof(unsigned long);
        if (ioctl(fd, EVIOCGKEY(sizeof(keys)), keys) < 0)
            break;
        if (!(keys[KEY_UP / bits] & (1UL << (KEY_UP % bits))))
            continue;
        syslog(LOG_NOTICE, "PS_KEY0 held for 3 seconds, requesting shutdown");
        // The DR1M90 firmware has no PSCI system-off implementation.
        execl("/sbin/halt", "halt", (char *)NULL);
        syslog(LOG_ERR, "Cannot start halt: %m");
    }
    syslog(LOG_ERR, "Lost DR1M90 GPIO key input");
    return 1;
}
