perf stat -x, -o c_malloc_sizeof_int_clang.csv ./c_malloc_sizeof_int_clang
perf stat -x, -o c_malloc_sizeof_int_gcc.csv ./c_malloc_sizeof_int_gcc
perf stat -x, -o cpp_std_vector_clang++.csv ./cpp_std_vector_clang++
perf stat -x, -o cpp_std_vector_g++.csv ./cpp_std_vector_g++
perf stat -x, -o Java_test_arraylist.csv java Java_test_arraylist
perf stat -x, -o pascal_TList.csv ./pascal_TList
perf stat -x, -o pascal_plain.csv ./pascal_plain
perf stat -x, -o rust_Vec_i32.csv ./rust_Vec_i32
perf stat -x, -o nasm_stack.csv ./nasm_stack 
