section .text
global _start

add_two:
    add rax, rbx
    ret

_start:
    mov rax, 30
    mov rbx, 12
    call add_two
    mov rdi, rax
    mov eax, 60
    syscall
