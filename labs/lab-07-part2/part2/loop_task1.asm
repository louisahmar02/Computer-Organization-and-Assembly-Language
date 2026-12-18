section .text
global _start

_start:
mov r12, r12		;length
mov rcx, 4		; will multiply with rax
mov rax, 5		; initialized with 5 but stores the result

_loop:
mul rcx			; rax = rax * rcx
dec  rcx
cmp rcx, 1
je _end
mov rdx, rax
jmp _loop

_end:
mov rdi, rax
mov rax, 60
syscall
