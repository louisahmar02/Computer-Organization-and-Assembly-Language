section .text
global _start
_start:


mov rax, 10
mov rbx,10

cmp rax,rbx
je equal1
mov rcx,0
jmp done1

equal1:
mov rcx,1

done1:

mov rax, 50
mov rbx,10

cmp rax,rbx
je equal2
mov rcx,0
jmp done2

equal2:
mov rcx,1

done2:

mov rax, 150
mov rbx,15

cmp rax,rbx
je equal3
mov rcx,0
jmp done3

equal3:
mov rcx,1

done3:

mov rax, -10
mov rbx,50

cmp rax,rbx
je equal4
mov rcx,0
jmp done4

equal4:
mov rcx,1

done4:

mov rax, -10
mov rbx, -80

cmp rax,rbx
je equal5
mov rcx,0
jmp done5

equal5:
mov rcx,1

done5:

mov rax,60
xor edi, edi
syscall
