section .text
global _start

_start:
xor r12, r12		;counter

mov rax, 123 		;vlaue
mov rcx, 10		;devisor


_loop:
div rcx                 ; rax = quotient, rdx = remainder
inc r12
xor rdx, rdx
cmp rax, 0
jne _loop

mov rdi, r12
mov rax, 60
syscall
