#perf stat -x, -o c_malloc_sizeof_int_clang.csv ./c_malloc_sizeof_int_clang
#perf stat -x, -o c_malloc_sizeof_int_gcc.csv ./c_malloc_sizeof_int_gcc
#perf stat -x, -o cpp_read_clang++.csv ./cpp_read_clang++
#perf stat -x, -o cpp_read_g++.csv ./cpp_read_g++
#perf stat -x, -o Java_test_arraylist.csv java Java_test_arraylist
#perf stat -x, -o pascal_TList.csv ./pascal_TList
#perf stat -x, -o pascal_plain.csv ./pascal_plain
#perf stat -x, -o rust_Vec_i32.csv ./rust_Vec_i32
#perf stat -x, -o nasm_stack.csv ./nasm_stack 

dd if=/dev/urandom of=/tmp/input.txt bs=1M count=1000

perf stat -x, -o cpp_read_clang.csv ./cpp_read_clang++ /tmp/input.txt  > /dev/null
perf stat -x, -o cpp_read_g++.csv ./cpp_read_g++ /tmp/input.txt  > /dev/null
perf stat -x, -o Java_read.csv java Java_read /tmp/input.txt  > /dev/null
perf stat -x, -o pascal_read.csv ./pascal_read /tmp/input.txt  > /dev/null
perf stat -x, -o c_read_clang.csv ./c_read_clang /tmp/input.txt  > /dev/null
perf stat -x, -o c_read_gcc.csv ./c_read_gcc /tmp/input.txt  > /dev/null
perf stat -x, -o rust_read.csv ./rust_read /tmp/input.txt  > /dev/null
perf stat -x, -o golang.csv go run golang_read.go /tmp/input.txt  > /dev/null

rm -v /tmp/input.txt