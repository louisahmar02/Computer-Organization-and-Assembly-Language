section .text
global _start

_start:
mov rax, 85
mov rbx, 100
mov rcx, 0


cmp rax, rbx
ja invalid

cmp rax, rcx
jb invalid


cmp rax, 80
jae grade_a

cmp rax, 70
jae grade_b

cmp rax, 60
jae grade_c

cmp rax, 50
jae grade_d

mov rdx, 1
jmp done


grade_a:
mov rdx, 5
jmp done

grade_b:
mov rdx, 4
jmp done

grade_c:
mov rdx, 3
jmp done

grade_d:
mov rdx, 2
jmp done


invalid:
mov rdx, 0


done:
mov rax, 60
xor edi, edi
syscall
