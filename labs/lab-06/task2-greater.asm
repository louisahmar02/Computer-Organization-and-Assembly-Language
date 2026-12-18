section .text
global _start
_start:


mov rax, 10
mov rbx,10

cmp rax,rbx
jg equal1
mov rcx,rbx
jmp done1

equal1:
mov rcx,rax

done1:

mov rax, 50
mov rbx,-10

cmp rax,rbx
jg equal2
mov rcx,rbx
jmp done2

equal2:
mov rcx,rax

done2:

mov rax, 10
mov rbx,15

cmp rax,rbx
jg equal3
mov rcx,rbx
jmp done3

equal3:
mov rcx,rax

done3:

mov rax, -10
mov rbx,50

cmp rax,rbx
jg equal4
mov rcx,rbx
jmp done4

equal4:
mov rcx,rax

done4:

mov rax, -10
mov rbx, -80

cmp rax,rbx
jg equal5
mov rcx,rbx
jmp done5

equal5:
mov rcx,rax

done5:

mov rax,60
xor edi, edi
syscall
