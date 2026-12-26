; Sum the numbers 1 to N with a loop.
; Exit code = the sum. For N = 10, sum = 55.
; Build: nasm -f elf64 sum-one-to-n.asm -o sum-one-to-n.o
;        ld sum-one-to-n.o -o sum-one-to-n
; Run:   ./sum-one-to-n ; echo $?

section .text
    global _start

_start:
    xor rax, rax       ; sum = 0
    mov rcx, 10        ; counter = N

.loop:
    add rax, rcx       ; sum += counter
    dec rcx
    jnz .loop          ; repeat until counter = 0

    mov rdi, rax       ; exit code = sum
    mov rax, 60
    syscall
