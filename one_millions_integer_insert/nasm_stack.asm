; nasm_stack_regs.asm
; Ensamblar: nasm -f elf64 nasm_stack_regs.asm -o nasm_stack_regs.o
; Enlazar:   ld nasm_stack_regs.o -o nasm_stack_regs
; Ejecutar:  ./nasm_stack_regs

section .text
    default rel
    global _start

LIMIT equ 1000000

_start:
    xor rcx, rcx              ; Contador inicializado en 0

push_loop:
    inc rcx                   ; Incrementa en 1 (1, 2, ..., 1,000,000)
    push rcx                  ; Guarda el valor actual en el stack
    cmp rcx, LIMIT            ; ¿Llegamos a 1,000,000?
    jl push_loop              ; Si RCX < 1,000,000, continúa

    mov rcx, LIMIT            ; Prepara RCX con 1,000,000 pops a realizar

pop_loop:
    pop rax                   ; Extrae el tope del stack (1,000,000 -> ... -> 1)
    dec rcx                   ; Decrementa el contador de pops
    jnz pop_loop              ; Repite hasta que RCX llegue a 0

    ; Salida limpia mediante syscall sys_exit (60)
    mov rax, 60
    xor rdi, rdi
    syscall