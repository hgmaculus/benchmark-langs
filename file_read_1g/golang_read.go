package main

import (
	"errors"
	"fmt"
	"io"
	"os"
)

const bufSize = 8192

func main() {
	path := "input.txt"
	if len(os.Args) > 1 {
		path = os.Args[1]
	}

	in, err := os.Open(path)
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error: could not open file '%s': %v\n", path, err)
		os.Exit(1)
	}

	buf := make([]byte, bufSize)

	for {
		nread, readErr := in.Read(buf)
		if nread > 0 {
			nwritten, writeErr := os.Stdout.Write(buf[:nread])
			if writeErr != nil || nwritten < nread {
				fmt.Fprintln(os.Stderr, "Error: failed while writing to stdout")
				_ = in.Close()
				os.Exit(1)
			}
		}

		if readErr != nil {
			if errors.Is(readErr, io.EOF) {
				break
			}
			fmt.Fprintf(os.Stderr, "Error: failed while reading '%s'\n", path)
			_ = in.Close()
			os.Exit(1)
		}
	}

	if err := in.Close(); err != nil {
		fmt.Fprintf(os.Stderr, "Error: failed while closing '%s'\n", path)
		os.Exit(1)
	}
}