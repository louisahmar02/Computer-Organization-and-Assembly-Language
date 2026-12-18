section .data
section .bss

section .text
global _start

_start:
mov r12, 5000             ;seconds
mov rbx, 60
mov rax, r12

div rbx
; RAX stores hours
; RDX stores min




mov rax, 60
xor rdi, rdi
syscall
