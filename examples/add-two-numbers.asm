; Add two numbers and exit with the result as the exit code.
; Build: nasm -f elf64 add-two-numbers.asm -o add-two-numbers.o
;        ld add-two-numbers.o -o add-two-numbers
; Run:   ./add-two-numbers ; echo $?

section .text
    global _start

_start:
    mov rax, 25        ; first number
    add rax, 17        ; rax = 25 + 17 = 42

    mov rdi, rax       ; exit code = result
    mov rax, 60        ; exit syscall
    syscall
