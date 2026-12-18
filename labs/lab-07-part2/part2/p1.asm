section .text
global _start

_start:
mov r12, 12		;length

mov rax, 5		;width
mov rcx, rax		;temp


mul r12		;Now RAX contains Area

mov r13, rax		;Area in r13

mov rax, rcx
add rax, r12		;length+width

shl rax,1		;multiply by 2  2(length+width)




mov rax, 60
xor rdi, rdi
syscall
