; Task 3 source exactly as pasted in the handed-in submission
section .data
    price   dq 12
    bonus   dq 8
    scores  dd 4, 8, 15, 16, 23, 42
    message db "Task 3: total calculated", 10
    message_len equ $ - message
section .bss
    total resq 1
section .text
    global _start
_start:
    ; STEP 1: load price into RAX and bonus into RBX
    mov rax, [rel price]
    mov rbx, [rel bonus]
    ; STEP 2: add RBX to RAX
    add rax,rbx
    ; STEP 3: multiply RAX by 2 using a shift
    shl rax, 1
    ; STEP 4: subtract 3 from RAX
    sub rax, 3
    ; STEP 5: RDI = address of scores,RCX = 3,load scores[3] into EDX, add RDX to RAX
    lea rdi, [rel scores]
    mov rcx, 3
    mov edx, dword [rdi+rex*3]
    ; STEP 6: store RAX in the variable total
    mov [rel total], rax]
    ; STEP 7 (given): print the message
    mov eax, 1
    mov edi, 1
    lea rsi, [rel message]
    mov edx, message_len
    syscall
    ; STEP 8 (given): exit with status 0
    mov eax, 60
    xor edi, edi
    syscall
