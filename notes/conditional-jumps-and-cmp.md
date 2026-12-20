# Conditional Jumps and `cmp` (my notes)

## Concept
x86-64 has no `if` statement. A decision is made in two steps:

1. `cmp a, b` computes `a - b`, throws the result away, and only sets the
   flags in `rflags` (mainly `ZF`, `SF`, `CF` and `OF`).
2. A conditional jump (`je`, `jg`, `jl`, ...) reads those flags and either
   jumps to a label or falls through to the next instruction.

## Why it matters
Almost every lab decision — equal or not, greater or smaller, positive or
negative, loop finished or not — is `cmp` plus the right jump. Picking the
wrong jump (signed vs unsigned) gives a program that works on small positive
numbers and breaks on negative ones.

## The jumps I use most
After `cmp a, b` (read it as "compare a with b"):

| Jump | Meaning | Condition |
| --- | --- | --- |
| `je` / `jz` | jump if equal | `a == b` (`ZF = 1`) |
| `jne` / `jnz` | jump if not equal | `a != b` (`ZF = 0`) |
| `jg` | jump if greater (signed) | `a > b` |
| `jge` | jump if greater or equal (signed) | `a >= b` |
| `jl` | jump if less (signed) | `a < b` |
| `jle` | jump if less or equal (signed) | `a <= b` |
| `ja` / `jb` | above / below (unsigned) | use for addresses and counts |

Signed jumps (`jg`, `jl`, ...) are for values that can be negative.
Unsigned jumps (`ja`, `jb`, ...) treat the same bits as a large positive
number, so they are wrong for signed data.

## Simple example
```asm
    mov rax, 7
    cmp rax, 10         ; compare 7 with 10
    jl  smaller         ; 7 < 10, so this jump is taken
    ; ... code for rax >= 10 ...
smaller:
    ; ... code for rax < 10 ...
```

## `test` for checking zero / sign
`test rax, rax` sets flags from `rax AND rax` without changing `rax`.
- `jz` after it means `rax` is zero.
- `js` after it means `rax` is negative (sign flag set).

This is the short way to check a sign or a loop counter reaching zero.

## Remember
- `cmp a, b` means `a - b`: the order matters, `cmp rax, 10` then `jg`
  means "`rax` greater than 10".
- Flags are overwritten by most arithmetic instructions, so put the jump
  immediately after the `cmp`/`test` it depends on.
- A loop is just a label, a counter update, a `cmp`, and a jump back.
