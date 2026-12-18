section .data
msg db "AIK", 10
len equ $ - msg

section .text
global _start

_start:
mov r12, 1

_loop:
cmp r12,10
jg _end
mov rax, 1
mov rdi, 1
mov rsi, msg
mov rdx, len
syscall
inc r12
jmp _loop
_end:
mov rax, 60
xor rdi, rdi
syscall
