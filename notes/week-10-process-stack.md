# Week 10 — Process Stack (my notes)

## Concept
Every running Linux process has a stack: a region of memory used for function
calls. It grows **downward**, from high addresses to low addresses. The register
`rsp` always points to the top of the stack (the lowest address in use).

## Why it matters
The stack is how a function remembers where to return, keeps its local
variables, and passes extra arguments. Understanding `rsp` makes `call`, `ret`,
`push` and `pop` predictable instead of magic.

## Key operations
- `push rax` — `rsp = rsp - 8`, then store `rax` at `[rsp]`.
- `pop rax` — load `rax` from `[rsp]`, then `rsp = rsp + 8`.
- `call func` — push the address of the next instruction (return address),
  then jump to `func`.
- `ret` — pop the return address into `rip`, so execution continues after
  the `call`.

## Simple example
```asm
    mov rax, 42
    push rax        ; rsp moves down 8, 42 is stored on the stack
    pop rbx         ; rbx = 42, rsp moves back up 8
```

## Stack frame
When a function starts, it usually saves the caller's `rbp`, sets
`rbp = rsp`, and subtracts from `rsp` to reserve space for local variables.
Before returning it undoes this (`leave` or the manual equivalent), so the
caller's frame is restored exactly.

## Remember
- Stack grows down; heap grows up.
- Every `push` must be balanced by a `pop` (or an `rsp` adjustment),
  otherwise `ret` jumps to the wrong address.
- Local variables live below `rbp`, e.g. `[rbp-8]`, `[rbp-16]`.
