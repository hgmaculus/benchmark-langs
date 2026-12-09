clang++ cpp_read.cpp  -o cpp_read_clang++
#nasm  -f elf64 nasm_stack.asm -o nasm_stack.o && ld -o nasm_stack nasm_stack.o
g++ cpp_read.cpp  -o cpp_read_g++
clang  c_read.c -o c_read_clang
gcc  c_read.c -o c_read_gcc
javac Java_read.java 
#fpc pascal_TList.pas
fpc pascal_read.pas
rustc rust_read.rs -o rust_read