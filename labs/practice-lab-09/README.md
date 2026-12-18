# Practice Lab 09

Handed in, due Dec 10, 11:59 PM. Submitted Google Doc: test. Full handed-in text below (local username path removed for the public repo); Q1.1 and Q2.1 code also saved as `part1.asm` and `part2.asm`.

Original submission: https://docs.google.com/document/d/1or30j5u0vsZFmbhdEPD9pAcU1FkjdyQteH2WkD8m4QY/edit

---

```text
Q1.1:
Code:

 section .text
global _start
_start:
mov rax, 5
push rax ; stack: [5]
mov rax, 9
push rax
mov rax, 13
push rax ; stack: [13, 9, 5] (13 on top)
pop rbx ; RBX = 13
pop rcx ; RCX = 9
pop rax ; RAX = 5
add rbx, rcx ;RBX = rbx + rcx
add rbx, rax ; RBX = 13 + 9 + 5 = 27
mov rdi, rbx ; show the answer
mov eax, 60
syscall


Q1.2
Q1.3


Part2

Q2.1 
                          part2.asm *

section .text
global _start

add_two:
    add rax, rbx
    ret

_start:
    mov rax, 30
    mov rbx, 12
    call add_two
    mov rdi, rax
    mov eax, 60
    syscall



Q2.2



Part 3

Q3.1 

(gdb) break again
Breakpoint 1 at 0x401008: file part3.asm, line 7.
(gdb) run
Starting program: ./part3

Breakpoint 1, again () at part3.asm:7
7       add rax, rcx ; total = total + counter
(gdb) display/d $rax
1: /d $rax = 0
(gdb) display/d $rcx
2: /d $rcx = 5
(gdb) continue
Continuing.

Breakpoint 1, again () at part3.asm:7
7       add rax, rcx ; total = total + counter
1: /d $rax = 5
2: /d $rcx = 4
(gdb) si
8       dec rcx
1: /d $rax = 9
2: /d $rcx = 4
(gdb) si
9       cmp rcx,0
1: /d $rax = 9
2: /d $rcx = 3
(gdb) si
10      jnz again ; RCX = RCX - 1, jump if RCX is not 0
1: /d $rax = 9
2: /d $rcx = 3
(gdb) si

Breakpoint 1, again () at part3.asm:7
7       add rax, rcx ; total = total + counter
1: /d $rax = 9
2: /d $rcx = 3
(gdb) si
8       dec rcx
1: /d $rax = 12
2: /d $rcx = 3
(gdb) si
9       cmp rcx,0
1: /d $rax = 12
2: /d $rcx = 2
(gdb) si
10      jnz again ; RCX = RCX - 1, jump if RCX is not 0
1: /d $rax = 12
2: /d $rcx = 2
(gdb) si

Breakpoint 1, again () at part3.asm:7
7       add rax, rcx ; total = total + counter
1: /d $rax = 12
2: /d $rcx = 2
(gdb) si
8       dec rcx
1: /d $rax = 14
2: /d $rcx = 2
(gdb) si
9       cmp rcx,0
1: /d $rax = 14
2: /d $rcx = 1
(gdb) si
10      jnz again ; RCX = RCX - 1, jump if RCX is not 0
1: /d $rax = 14
2: /d $rcx = 1
(gdb) si

Breakpoint 1, again () at part3.asm:7
7       add rax, rcx ; total = total + counter
1: /d $rax = 14
2: /d $rcx = 1
(gdb) si
8       dec rcx
1: /d $rax = 15
2: /d $rcx = 1
(gdb) si
9       cmp rcx,0
1: /d $rax = 15
2: /d $rcx = 0
(gdb) si
10      jnz again ; RCX = RCX - 1, jump if RCX is not 0
1: /d $rax = 15
2: /d $rcx = 0
(gdb) si
11      mov rdi, rax
1: /d $rax = 15
2: /d $rcx = 0
(gdb)


Q3.2

Q3.3
If RCX is 0 before the loop, it will become -1 after the loop that will execute it for billion of time.


Part:4
Q4.1

Q4.2
```
