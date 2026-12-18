section .text
global _start

_start:
mov rax, 157
mov rbx, 50
mov rcx, 203


cmp rax,rbx
ja greater1

cmp rbx,rcx
ja grater2
mov rdx,rcx
jmp done

greater1:
cmp rax,rcx
ja a_grater
mov rdx, rcx
jmp done
a_grater:
mov rdx,rax
jmp done


grater2:
mov rdx,rbx

done:
mov rax, 60
xor edi, edi
syscall
