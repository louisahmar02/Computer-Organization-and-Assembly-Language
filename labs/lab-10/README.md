# Lab 10 & 11

Lab 10 handed in, due Dec 17, 11:59 PM. Submitted Google Doc: Lab 10 & 11. Full handed-in text below, including the Q3 GDB trace; Q1, Q2, Q4 and Lab 11 Q1 were blank in the submission.

Original submission: https://docs.google.com/document/d/1emxlxu49xZzMC1ZIZmUVZ_UnV_1OuRi9XF0NrFjdKHM/edit

---

```text
Lab Tasks

LAB 10

Q1:


Q2:


Q3: 
Reading symbols from ./q3...
(gdb) break _start
Breakpoint 1 at 0x401000: file q3.asm, line 5.
(gdb) run
Starting program: /home/test/Desktop/Lab10/q3 

Breakpoint 1, _start () at q3.asm:5
5	    call calculate_sum
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0e0      0x7fffffffe0e0
rax            0x0                 0
rbp            0x0                 0x0
(gdb) si
calculate_sum () at q3.asm:13
13	    push rbp
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0d8      0x7fffffffe0d8
rax            0x0                 0
rbp            0x0                 0x0
(gdb) si
14	    mov rbp, rsp
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0d0      0x7fffffffe0d0
rax            0x0                 0
rbp            0x0                 0x0
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0d0      0x7fffffffe0d0
rax            0x0                 0
rbp            0x0                 0x0
(gdb) si
16	    sub rsp, 16
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0d0      0x7fffffffe0d0
rax            0x0                 0
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
18	    mov qword [rbp-8], 10
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0c0      0x7fffffffe0c0
rax            0x0                 0
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
19	    mov qword [rbp-16], 20
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0c0      0x7fffffffe0c0
rax            0x0                 0
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
21	    mov rax, [rbp-8]
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0c0      0x7fffffffe0c0
rax            0x0                 0
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
22	    add rax, [rbp-16]
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0c0      0x7fffffffe0c0
rax            0xa                 10
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
24	    mov rsp, rbp
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0c0      0x7fffffffe0c0
rax            0x1e                30
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
25	    pop rbp
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0d0      0x7fffffffe0d0
rax            0x1e                30
rbp            0x7fffffffe0d0      0x7fffffffe0d0
(gdb) si
calculate_sum () at q3.asm:26
26	    ret
(gdb) info registers rsp rax rbp
rsp            0x7fffffffe0d8      0x7fffffffe0d8
rax            0x1e                30
rbp            0x0                 0x0


Q4:





Lab 11


Q1:
```
