# Graded Lab 05

Handed in, due Nov 5, 1:00 PM. Answers from `CC-210L Lab 05 Graded Tasks (100 Marks).docx` as handed in (roll number removed for the public repo). See `task3.asm` for the Task 3 source exactly as pasted in the submission.

Original submission: https://drive.google.com/file/d/1rfESS-tRJApUqMah5By1U8EK676AI5Nc/view

---

CC-210L | Lab 05: Graded Tasks (100 Marks)
Computer Organization and Architecture (Assembly Language Included) | Fall 2026
Name: Muhammad Ahmar  Instructor: Muhammad Usama
Task 1: Address Detective (30 marks)
Part A: Effective addresses (16 marks)
Given RBX = 5000, RCX = 6, RDX = 3. Show your working.
Expression
Working
Effective address
a) [rbx + 20]
Adding 20 in rbx
5020
b) [rbx + rcx*4]
Adding rcx*4 in rbx
5024
c) [rbx + rcx*8 + 16]
5000+(6*8) +16
5064
d) [rbx + rdx*2 - 4]
5000+(3*2) -4
5002
Part B: An array (6 marks)
section .datanums dd 5, 10, 15, 20, 25, 30; RDI = 5000 (address of nums), RCX = 4mov eax, dword [rdi + rcx*4]
Question
Your answer
1. What effective address is read? (2)
5016
2. Which array item is that (nums[?]) and what value goes into EAX? (2)
nums [4] = 25
3. In one sentence: why does calculating the address not tell us the value stored there? (2)
CPU cannot read the value in this calculation, it just gives us the container where the value is located
Part C: Valid or invalid? (8 marks)
Line
Valid / Invalid?
Reason and fixed line
1. mov rax, [rbx + rcx*5]
Invalid
“rcx*5” is not allowed, fixed by power 2 value
2. sub rax, ecx
Invalid
Compatibility issue, sub rax,rcx
3. mov [rdi], 7
Invalid
Size is not mentioned like how much word it would read. Mov dq [rdi], 7
4. lea rdx, [rsi + rcx*8 + 16]
Valid
lea rdx, [rsi + rcx*8 + 16] has proper syntax
Task 2: Bit and Flag Detective (30 marks)
Starting value: AL = 1100 1010 (hex CA). Fill the Predicted columns by hand first, then run task2.asm in GDB and fill the Actual column.
Part A: Cases 1 to 7 (18 marks)
Case
Instruction
Predicted binary
Predicted hex
CF
Actual hex (GDB)
1
and al, 0xF0
11000000
C0
-
C0
2
or al, 0x0F
11001111
CF
-
CF
3
xor al, 0xFF
00110101
35
-
35
4
shl al, 1
10010100
94
1
94
5
shr al, 1
01100101
65
0
65
6
sar al, 1
11100101
E5
0
E5
7
rol al, 1
10010101
95
1
95
Part B: Cases 8 and 9, add with flags (6 marks)
Case
Calculation
Result (hex)
CF
OF
SF
ZF
Actual hex (GDB)
8
250 + 10 (add al, 10)
04
1
0
0
0
04
9
100 + 100 (add al, 100)
C8
0
1
1
0
C8
Part C: Explain (3 marks)
In case 9, 100 + 100 = 200 fits in an unsigned byte (0 to 255), yet OF = 1. Explain why, using the words "signed" and "unsigned". Also say what number the result 0xC8 means when read as signed.
Answer:    signed only holds till 127, In the case of signed, 200 becomes -56 (200-256)
Task 3: Build the Program (40 marks)
Formula: total = (price + bonus) x 2 - 3 + scores[3], with price = 12, bonus = 8.
Source code (task3.asm) – paste your completed code here
section .data    price   dq 12    bonus   dq 8    scores  dd 4, 8, 15, 16, 23, 42    message db "Task 3: total calculated", 10    message_len equ $ - messagesection .bss    total resq 1section .text    global _start_start:    ; STEP 1: load price into RAX and bonus into RBX    mov rax, [rel price]
    mov rbx, [rel bonus]    ; STEP 2: add RBX to RAX    add rax,rbx    ; STEP 3: multiply RAX by 2 using a shift    shl rax, 1    ; STEP 4: subtract 3 from RAX    sub rax, 3    ; STEP 5: RDI = address of scores,RCX = 3,load scores[3] into EDX, add RDX to RAX
    lea rdi, [rel scores]
    mov rcx, 3
    mov edx, dword [rdi+rex*3]    ; STEP 6: store RAX in the variable total    mov [rel total], rax]    ; STEP 7 (given): print the message    mov eax, 1    mov edi, 1    lea rsi, [rel message]    mov edx, message_len    syscall    ; STEP 8 (given): exit with status 0    mov eax, 60    xor edi, edi    syscall
Build commands I used

GDB trace table (5 marks)
After this step
Value (RAX, decimal)
Step 2 (the add)
20
Step 3 (the shift)
40
Step 4 (the subtract)
37
Step 5 (after add rax, rdx)
53
Step 6: value of total in memory (x/gd &total)
53
Two inspection commands (4 marks)
Command
What it shows
p/d $rax
Prints rax in signed
x/gd &total
Read 8 bytes in memory
GDB screenshot
Final check: total should be a number between 50 and 60.
