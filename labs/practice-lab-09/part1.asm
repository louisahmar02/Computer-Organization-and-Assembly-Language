section .text
global _start
_start:
mov rax, 5
push rax ; stack: [5]
mov rax, 9
push rax
mov rax, 13
push rax ; stack: [13, 9, 5] (13 on top)
pop rbx ; RBX = 13
pop rcx ; RCX = 9
pop rax ; RAX = 5
add rbx, rcx ;RBX = rbx + rcx
add rbx, rax ; RBX = 13 + 9 + 5 = 27
mov rdi, rbx ; show the answer
mov eax, 60
syscall
