#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define BUF_SIZE 8192

int main(int argc, char *argv[]) {
    const char *path = (argc > 1) ? argv[1] : "input.txt";

    FILE *in = fopen(path, "rb");
    if (!in) {
        fprintf(stderr, "Error: could not open file '%s': %s\n", path, strerror(errno));
        return 1;
    }

    unsigned char buf[BUF_SIZE];
    size_t nread;

    while ((nread = fread(buf, 1, sizeof(buf), in)) > 0) {
        size_t nwritten = fwrite(buf, 1, nread, stdout);
        if (nwritten < nread) {
            fprintf(stderr, "Error: failed while writing to stdout\n");
            fclose(in);
            return 1;
        }
    }

    if (ferror(in)) {
        fprintf(stderr, "Error: failed while reading '%s'\n", path);
        fclose(in);
        return 1;
    }

    if (fflush(stdout) != 0) {
        fprintf(stderr, "Error: failed while flushing stdout\n");
        fclose(in);
        return 1;
    }

    if (fclose(in) != 0) {
        fprintf(stderr, "Error: failed while closing '%s'\n", path);
        return 1;
    }

    return 0;
}