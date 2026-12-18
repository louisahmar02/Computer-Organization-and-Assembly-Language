global _start
section .text
_start:
mov rax, 1
mov rbx, 2
mov rcx, 3
push rax ; push 1
; TODO 1: push rbx (2)
; TODO 2: push rcx (3)
pop rax ; first pop gets the LAST value pushed
; TODO 3: pop rbx
; TODO 4: pop rcx
mov rdi, rax ; exit code = RAX
mov eax, 60
syscall
