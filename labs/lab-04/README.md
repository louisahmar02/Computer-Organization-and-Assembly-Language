# Lab 04 — NASM + GDB Report

Handed in, due Oct 29. Text of `Lab04_NASM_GDB_Report_Muhammad_Ahmar_Redesigned.docx` as handed in (screenshots/figures in the original; roll number removed for the public repo).

Original submission: https://drive.google.com/file/d/1NpZNI6OLY2SaK5MYN4jDruLK0rz8mJrm/view

---

COMPUTER ORGANIZATION & ASSEMBLY LANGUAGE  |  LAB 04
NASM + GDB: In-Depth Understanding of Registers
Lab Report  -  Part 1

Student
Muhammad Ahmar
Instructor
Sir Naeem Akhtar
Date
29 October 2026
Course
Computer Organization & Assembly Language
Platform
Linux x86-64, NASM, GDB, GNU ld
1  Objectives
Become comfortable with the 64-bit x86 assembly workflow on Linux and use GDB to observe how registers change during execution. The student should be able to:
Install NASM and GDB, then assemble and link a 64-bit program with DWARF debug information.
Set breakpoints, single-step (stepi/nexti) and inspect registers, RIP, RSP, flags and memory (x).
Explain the Linux x86-64 system call convention using write and exit.
Resolve common problems: PIE/ASLR, missing debug info, 32-bit vs 64-bit mismatch.
2  Introduction
Assembly maps almost one-to-one onto machine instructions, so the effect of each instruction is visible in processor state. NASM turns assembly into an object file, ld links it into an executable, and GDB pauses it at any instruction to show registers and memory. A key prerequisite: writing a 32-bit register such as EAX zero-extends into the full 64-bit RAX.
Group
Registers
Purpose
General purpose
RAX, RBX, RCX, RDX, RSI, RDI, RBP, RSP, R8-R15
Arithmetic, addressing, arguments; RSP = stack pointer, RBP = frame pointer
Instruction pointer
RIP ($pc)
Address of the next instruction to execute
Flags
RFLAGS / EFLAGS
Status bits (ZF, PF, IF) set by instructions
Segment
CS, SS, DS, ES, FS, GS
Segment selectors (CS = 0x33 for 64-bit user code)
Table 1: Main x86-64 register groups
3  Installing NASM and GDB
Distribution
Update
Install NASM and GDB
Ubuntu / Debian
sudo apt update && sudo apt upgrade
sudo apt install nasm gdb
Fedora
sudo dnf upgrade
sudo dnf install nasm gdb
CentOS 7 / 8
sudo yum update
sudo yum install nasm gdb  (enable EPEL if not found)
Arch Linux
sudo pacman -Sy
sudo pacman -S nasm gdb
Table 2: Installation commands per distribution
Verify with nasm -v and gdb -v:

Fig. 1: Installed versions
A successful installation reports NASM 2.14 or later and GDB 7.x or later.
4  Assembling, Linking and a Test Program
GDB can relate machine code to source lines only if the program is assembled with DWARF debug data:
nasm -f elf64 -g -F dwarf -o prog.o prog.asm
ld -o prog prog.o

Option
Meaning
-f elf64
Produce a 64-bit ELF object file (use -f elf and ld -m elf_i386 for 32-bit code)
-g -F dwarf
Generate debug information in DWARF format
-o prog.o  /  -l prog.lst
Output object name  /  optional listing file with addresses and opcodes
Table 3: NASM options (with GCC use -no-pie -nostdlib for stable addresses)
The first test program (hello.asm) only exits with code 0, giving two instructions to step through:
; hello.asm
section .text
global _start
_start:
  mov rax, 60   ; SYS_exit
  mov rdi, 0    ; status 0
  syscall

Fig. 2: Build and run of the lab program
NASM needs square brackets for memory operands (mov rax, [rbx]) and is case-sensitive for labels.

Directive
Description
section .text / .data
Declares the code or data section
global / extern
Exports a label (global _start = entry point) / imports an external symbol
db, dw, dd, dq
Define 1, 2, 4 or 8-byte data;  resb, resw, resd, resq reserve uninitialised space
equ / times
Constant, e.g. len equ $ - msg / repeat, e.g. times 4 db 0
Table 4: Common NASM directives
5  GDB Basics
Start with gdb ./prog. In GDB the $ prefix denotes a register: $pc/$rip, $sp/$rsp, $eflags.
Command
Action
Command
Action
break _start
Breakpoint at label (*0xADDR for address)
x/i $pc
Disassemble instruction at PC
run (r)
Start the program
info registers
All general registers and flags
stepi (si)
One instruction, into calls
p/x $rax  p/d  p/t
Print in hex / decimal / binary
nexti (ni)
One instruction, over calls
x/8xb $rsp
8 bytes at top of stack
continue (c)
Resume to next breakpoint
x/s msg
Print NUL-terminated string
disassemble
Disassemble a function or label
bt, watch, list
Call stack, watchpoint, source
Table 5: Essential GDB commands
5.1  Start-up script (.gdbinit)
GDB reads ~/.gdbinit (or ~/.config/gdb/gdbinit) at launch, so setup is not retyped. Turning pagination off avoids the "Type &lt;RET&gt; for more" prompt when info registers fills the screen.
set pagination off      # no pauses
set disassemble-next-line on
layout regs             # regs + source


Fig. 3: Loading the program in GDB

Fig. 4: info registers at program start
6  Experiment: Observing Registers
6.1  Procedure
Assemble and link as in Section 4, then start gdb ./hello.
Run break _start and run; display registers with info registers.
Show the next instruction with x/i $pc; execute one instruction with stepi; display $pc and registers again.
6.2  Observed output

Fig. 5: Breakpoint at _start, then run
(gdb) x/i $pc
=&gt; 0x401000 &lt;_start&gt;:  mov $0x3c,%eax
(gdb) stepi
0x0000000000401005 in _start ()
(gdb) x/i $pc
=&gt; 0x401005 &lt;_start+5&gt;: mov $0x0,%edi

Register
Value at breakpoint
Comment
RAX - RDX, RSI, RDI, RBP, R8 - R15
0x0
Cleared by the kernel at process start; no arguments or frame yet
RSP
0x7fffffffe160
Top of the process stack (high user-space address)
RIP
0x401000 &lt;_start&gt;
Entry point; first instruction about to run
EFLAGS
0x202 [ IF ]
Only interrupt-enable (and reserved bit 1) set
CS / SS / DS
0x33 / 0x2b / 0x0
64-bit user code and stack selectors; DS unused in 64-bit mode
Table 6: Register state at the breakpoint on _start

Fig. 6: stepi

Fig. 7: Register value set after stepping (set $rax = 10)
6.3  Analysis
RIP advanced 0x401000 to 0x401005 (5 bytes): opcode B8 plus a 4-byte immediate.
RAX = 60 is the exit syscall number; RDI (first argument) is still 0 because mov rdi, 0 has not yet run.
GDB shows AT&T syntax (mov $0x3c,%eax); use set disassembly-flavor intel for NASM-style output.
The 32-bit form %eax is the shorter mov r32, imm32 encoding and zero-extends into RAX. RSP is unchanged since neither instruction touches the stack.
7  Example: Hello World (write and exit)
section .data
msg db "Hello, NASM World!", 0Ah
len equ $ - msg
 
section .text
global _start
_start:
  mov rax, 1      ; SYS_write
  mov rdi, 1      ; stdout
  mov rsi, msg    ; buffer
  mov rdx, len    ; length
  syscall
  mov rax, 60     ; SYS_exit
  xor rdi, rdi    ; status 0
  syscall

Fig. 8: Source in the editor (lab file)
The string has 17 characters plus newline, so len = 18 (0x12).

Register
Role
Value in this program
RAX
Syscall number
1 (write), later 60 (exit)
RDI
1st argument
1 = stdout; later exit status 0
RSI
2nd argument
Address of msg
RDX
3rd argument
18 (string length including newline)
Table 7: Registers used for write and exit
GDB session and observations
(gdb) break _start
(gdb) run
(gdb) stepi 4     # the four mov
(gdb) info registers rax rdi rsi rdx
(gdb) x/s msg
(gdb) stepi 2     # syscall, mov rax,60
(gdb) info registers rax rdi
(gdb) continue
Step
RAX
RDI
Break _start (exit prog.)
0x0
0x0
After 1st stepi (exit prog.)
0x3c (60)
0x0
Hello World, stepi 4
0x1
0x1
Hello World, stepi 6
0x3c (60)
0x1
Hello World, stepi 7
0x3c (60)
0x0
Table 8: Register values at different stages
8  Common Pitfalls and Troubleshooting
Problem
Cause
Remedy
Architecture mismatch
32-bit objects mixed with 64-bit tools
Match -f to the target; ld -m elf_i386 for 32-bit; set architecture i386 in GDB if needed
Permission denied
Missing execute bit or ptrace restrictions
chmod +x prog; set /proc/sys/kernel/yama/ptrace_scope to 0 (root) when attaching
Changing addresses (ASLR/PIE)
Address randomisation, position-independent executables
GDB disables ASLR by default; link with -no-pie, or sysctl -w kernel.randomize_va_space=0
No source or symbols
Assembled without debug info
Rebuild with -g -F dwarf
"No symbol table is loaded"
Program not loaded in GDB
Start with gdb ./prog or use file ./prog
Table 9: Troubleshooting guide
Optional: debugging in VS Code
The C/C++ extension (cpptools) can drive GDB. Point program at the linked executable; DWARF data lets breakpoints be placed directly in the .asm file.
{ "name": "Debug NASM", "type": "cppdbg", "request": "launch",
  "program": "${workspaceFolder}/prog",
  "miDebuggerPath": "gdb", "stopAtEntry": true }
Copied.
