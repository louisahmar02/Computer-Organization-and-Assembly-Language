# Addressing Modes (my notes)

## Concept
An addressing mode says where an instruction's operand comes from. In the
NASM code I write, the common ones are:

| Mode | Example | Meaning |
| --- | --- | --- |
| Immediate | `mov rax, 42` | The value itself is in the instruction |
| Register | `mov rax, rbx` | The value is in another register |
| Direct memory | `mov rax, [count]` | The value is in memory at label `count` |
| Register indirect | `mov rax, [rbx]` | `rbx` holds the address; load from that address |
| Base + displacement | `mov rax, [rbp-8]` | Address is `rbp - 8` (a local variable) |
| Base + index × scale | `mov rax, [arr + rcx*8]` | Address is `arr + rcx*8` (array element `rcx`) |
| RIP-relative | `lea rdi, [rel msg]` | Address relative to the instruction pointer |

The square brackets are the key signal: `[rbx]` means "the memory at the
address in `rbx`", while `rbx` alone means "the value in `rbx`".

## Why it matters
Most lab bugs with arrays and strings come from mixing these up: loading an
address when I wanted the value, or forgetting the scale when each element
is 8 bytes. `lea` loads an address without touching memory, so it is the
right tool for passing a string address to `printf` or computing
`base + index*scale` into a register.

## Simple example
```asm
section .data
    arr dq 10, 20, 30      ; three 8-byte values

section .text
    mov rcx, 1             ; index 1
    mov rax, [arr + rcx*8] ; rax = arr[1] = 20 (scale 8 = element size)
    lea rbx, [arr]         ; rbx = address of arr, not the value 10
    mov rax, [rbx + 16]    ; rax = arr[2] = 30 (displacement 16 = 2*8)
```

## Remember
- Brackets mean memory access; no brackets means the value itself.
- Scale must be 1, 2, 4 or 8 — match it to the element size (`db`=1,
  `dw`=2, `dd`=4, `dq`=8).
- `mov rax, arr` and `lea rax, [arr]` both give the address in NASM, but
  `lea` also works for computed addresses like `[arr + rcx*8]`.
- x86-64 cannot do memory-to-memory `mov`; go through a register:
  `mov rax, [a]` then `mov [b], rax`.
