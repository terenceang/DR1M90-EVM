/*
 * Page flip test: a white bar moves over a colour pattern, drawn in the hidden
 * frames. A bar with a step or break in it means tearing.
 * Usage: fbtest [seconds]
 */
#include <fcntl.h>
#include <linux/fb.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

static double now(void)
{
	struct timespec t;

	clock_gettime(CLOCK_MONOTONIC, &t);
	return t.tv_sec + t.tv_nsec / 1e9;
}

int main(int argc, char **argv)
{
	double secs = argc > 1 ? atof(argv[1]) : 10, start, t, last, worst = 0;
	struct fb_var_screeninfo v;
	struct fb_fix_screeninfo f;
	int fd = open("/dev/fb0", O_RDWR), n = 0, frames, w = 32;
	unsigned char *fb, *line, *saved;
	size_t size;

	if (fd < 0 || ioctl(fd, FBIOGET_VSCREENINFO, &v) || ioctl(fd, FBIOGET_FSCREENINFO, &f)) {
		perror("/dev/fb0");
		return 1;
	}
	frames = v.yres_virtual / v.yres;
	if (frames < 3) {
		fprintf(stderr, "only %d frame(s), cannot flip\n", frames);
		return 1;
	}
	fb = mmap(NULL, f.smem_len, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	line = malloc(f.line_length);
	size = (size_t)v.yres * f.line_length;
	saved = malloc(size);
	if (fb == MAP_FAILED || !line || !saved) {
		perror("memory");
		return 1;
	}
	memcpy(saved, fb, size);	/* the console is in frame 0 */

	start = last = now();
	do {
		int x = (n * 8) % (v.xres - w), i = (n + 1) % 3;

		for (unsigned int p = 0; p < v.xres; p++) {
			line[p * 3] = p * 255 / v.xres;
			line[p * 3 + 1] = 64;
			line[p * 3 + 2] = 255 - p * 255 / v.xres;
		}
		memset(line + x * 3, 255, w * 3);
		for (unsigned int y = 0; y < v.yres; y++)
			memcpy(fb + (i * v.yres + y) * f.line_length, line, v.xres * 3);

		v.yoffset = i * v.yres;
		if (ioctl(fd, FBIOPAN_DISPLAY, &v)) {
			perror("FBIOPAN_DISPLAY");
			return 1;
		}
		if (ioctl(fd, FBIO_WAITFORVSYNC, &(int){0})) {
			perror("FBIO_WAITFORVSYNC");
			return 1;
		}
		t = now();
		if (n && t - last > worst)
			worst = t - last;
		last = t;
		n++;
	} while (t - start < secs);

	printf("%ux%u: %.2f frames/s, longest frame %.1f ms\n",
	       v.xres, v.yres, n / (t - start), worst * 1000);
	v.yoffset = v.yres;		/* show another frame while restoring */
	ioctl(fd, FBIOPAN_DISPLAY, &v);
	ioctl(fd, FBIO_WAITFORVSYNC, &(int){0});
	memcpy(fb, saved, size);
	v.yoffset = 0;
	return ioctl(fd, FBIOPAN_DISPLAY, &v) ? 1 : 0;
}
