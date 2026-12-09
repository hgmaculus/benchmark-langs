clang++ cpp_std_vector.cpp  -o cpp_std_vector_clang++
nasm  -f elf64 nasm_stack.asm -o nasm_stack.o && ld -o nasm_stack nasm_stack.o
g++ cpp_std_vector.cpp  -o cpp_std_vector_g++
clang  c_malloc_sizeof_int.c -o c_malloc_sizeof_int_clang
gcc  c_malloc_sizeof_int.c -o c_malloc_sizeof_int_gcc
javac Java_test_arraylist.java
fpc pascal_TList.pas
fpc pascal_plain.pas