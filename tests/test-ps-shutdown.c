// Feed a pipe instead of a real evdev device. Never run the shutdown action.
#define main shutdown_service_main
#include "../sw/apps/ps-shutdown.c"
#undef main
#include <assert.h>
#include <sys/wait.h>

static void send_event(int fd, int type, int code, int value)
{
    struct input_event ev = { .type = type, .code = code, .value = value };
    assert(write(fd, &ev, sizeof(ev)) == sizeof(ev));
}

int main(void)
{
    int fds[2], status;
    assert(pipe(fds) == 0);
    alarm(15);
    pid_t child = fork();
    assert(child >= 0);
    if (!child) {
        close(fds[1]);
        int64_t start = now_ms();
        assert(wait_for_hold(fds[0], 3000) == 0);
        assert(now_ms() - start >= 9400);
        _exit(0);
    }
    close(fds[0]);
    send_event(fds[1], EV_KEY, KEY_UP, 1);
    send_event(fds[1], EV_KEY, KEY_UP, 0);
    usleep(3400000);
    send_event(fds[1], EV_KEY, KEY_UP, 1);
    send_event(fds[1], EV_SYN, SYN_DROPPED, 0);
    send_event(fds[1], EV_KEY, KEY_LEFT, 1);
    send_event(fds[1], EV_KEY, KEY_UP, 2);
    usleep(3400000);
    send_event(fds[1], EV_KEY, KEY_UP, 1);
    send_event(fds[1], EV_SYN, SYN_REPORT, 0);
    assert(waitpid(child, &status, 0) == child);
    assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
    return 0;
}
