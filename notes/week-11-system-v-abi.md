# Week 11 — System V ABI Calling Convention (my notes)

## Concept
The System V AMD64 ABI is the agreement Linux programs follow when one
function calls another: which registers carry arguments, where the return
value goes, and which registers a function may overwrite.

## Why it matters
My NASM code only works with C library functions (like `printf`) if I follow
the same agreement the library expects. Wrong register = wrong value printed,
or a crash.

## Argument registers (integer / pointer)
In order: `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9`.
Arguments after the sixth go on the stack, pushed right to left.
Floating-point arguments use `xmm0`–`xmm7`.

## Return value
- Integer / pointer: `rax`
- Floating point: `xmm0`

## Caller-saved vs callee-saved
- **Caller-saved** (a call may destroy them): `rax`, `rcx`, `rdx`, `rsi`,
  `rdi`, `r8`–`r11`. If I need a value after a call, I save it myself.
- **Callee-saved** (the called function must restore them): `rbx`, `rbp`,
  `r12`–`r15`. If my function uses them, it must push/pop them.

## Alignment rule
Before a `call`, `rsp` must be 16-byte aligned after the return address is
pushed — in practice, `rsp` is 16-byte aligned immediately before the `call`
instruction executes in a correctly set-up frame. Misalignment crashes some
library functions that use SSE instructions.

## Simple example
```asm
    mov rdi, msg        ; 1st argument: format string address
    mov rsi, 42         ; 2nd argument: the number
    xor rax, rax        ; printf is variadic: rax = number of vector regs used
    call printf
```

## Remember
- Variadic functions (`printf`, `scanf`): set `rax` to the count of `xmm`
  registers used, usually 0.
- A function call is not a syscall: syscalls use `rax` for the syscall
  number and `rdi, rsi, rdx, r10, r8, r9` for arguments.
