section .text
global _start
_start:


mov rax, 10

cmp rax,0
jg grater1
jl less1
mov rcx,0
jmp done1

grater1:
mov rcx,1
jmp done1

less1:
mov rcx,-1

done1:

mov rax, -10

cmp rax,0
jg grater2
jl less2
mov rcx,0
jmp done2

grater2:
mov rcx,1 
jmp done2

less2:
mov rcx,-1

done2:


mov rax, 10

cmp rax,0
jg grater3
jl less3
mov rcx,0
jmp done3

grater3:
mov rcx,1 
jmp done3

less3:
mov rcx,-1

done3:


mov rax, 10

cmp rax,0
jg grater4
jl less4
mov rcx,0
jmp done4

grater4:
mov rcx,1 
jmp done4

less4:
mov rcx,-1

done4:


mov rax, 10

cmp rax,0
jg grater5
jl less5
mov rcx,0
jmp done5

grater5:
mov rcx,1 
jmp done5

less5:
mov rcx,-1

done5:


mov rax, 10

cmp rax,0
jg grater6
jl less6
mov rcx,0
jmp done6

grater6:
mov rcx,1 
jmp done6 

less6:
mov rcx,-1

done6:


mov rax,60
xor edi, edi
syscall
