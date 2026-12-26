; Check whether a number is even or odd.
; Exit code 0 = even, 1 = odd.
; Build: nasm -f elf64 even-or-odd.asm -o even-or-odd.o
;        ld even-or-odd.o -o even-or-odd
; Run:   ./even-or-odd ; echo $?

section .data
    number dq 37

section .text
    global _start

_start:
    mov rax, [number]
    test rax, 1        ; last bit 1 means odd
    jnz .odd

    xor rdi, rdi       ; even -> exit 0
    jmp .exit

.odd:
    mov rdi, 1         ; odd -> exit 1

.exit:
    mov rax, 60
    syscall
