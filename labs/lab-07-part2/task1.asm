section .data
msg1 db "Hello from .data", 10
len1 equ $ - msg1
msg2 db "Address spaces are fun!", 10 ; TODO 1: check this line is here
len2 equ $ - msg2
section .text
global _start
_start:
mov rax, 1 ; sys_write (first message, given)
mov rdi, 1
mov rsi, msg1
mov rdx, len1
syscall

mov rax, 1 ; sys_write (first message, given)
mov rdi, 1
mov rsi, msg2
mov rdx, len2
syscall

mov rax, 60 ; sys_exit
xor rdi, rdi
syscall
