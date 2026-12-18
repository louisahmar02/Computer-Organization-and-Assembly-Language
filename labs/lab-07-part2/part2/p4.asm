section .text
global _start

_start:
    mov rax, 1              ; value
    mov rcx, 1              ; Counter

_loop:
inc rcx                 ; n++
mul rcx                 ; rax = rax * rcx
cmp rdx,0
jg OF
jmp _loop

OF:
mov rdi, rcx
mov rax, 60
syscall
