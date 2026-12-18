section .text
global _start

_start:
mov rax, 1
mov rbx, 10


loop_start:
cmp rax, rbx
jg done

inc rax
jmp loop_start


done:
mov rax, 60
xor edi, edi
syscall
