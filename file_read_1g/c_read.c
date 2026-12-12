#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

#define BUF_SIZE 8192

int main(int argc, char *argv[]) {
    const char *path = (argc > 1) ? argv[1] : "input.txt";

    int fd = open(path, O_RDONLY);
    if (fd < 0) {
        fprintf(stderr, "Error: could not open file '%s': %s\n", path, strerror(errno));
        return 1;
    }

    unsigned char buf[BUF_SIZE];
    ssize_t nread;

    while ((nread = read(fd, buf, sizeof(buf))) > 0) {
        size_t total_written = 0;
        while (total_written < (size_t)nread) {
            ssize_t nwritten = write(STDOUT_FILENO, buf + total_written, (size_t)nread - total_written);
            if (nwritten < 0) {
                if (errno == EINTR) {
                    continue;
                }
                fprintf(stderr, "Error: failed while writing to stdout: %s\n", strerror(errno));
                close(fd);
                return 1;
            }
            total_written += (size_t)nwritten;
        }
    }

    if (nread < 0) {
        fprintf(stderr, "Error: failed while reading '%s': %s\n", path, strerror(errno));
        close(fd);
        return 1;
    }

    if (close(fd) < 0) {
        fprintf(stderr, "Error: failed while closing '%s': %s\n", path, strerror(errno));
        return 1;
    }

    return 0;
}