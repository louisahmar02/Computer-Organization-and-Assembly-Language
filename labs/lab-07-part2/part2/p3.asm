section .text
global _start

_start:
xor r12, r12		;sum

mov rax, 9867		;vlaue
mov rbx, 10		;devisor


_loop:
cmp rax, 0              ; if quotient is empty
je _done
xor rdx, rdx
div rbx                 ; rax = quotient, rdx = remainder
add r12, rdx            ; Adding remainder to sum
jmp _loop

_done:


mov rax, 60
xor rdi, rdi
syscall
