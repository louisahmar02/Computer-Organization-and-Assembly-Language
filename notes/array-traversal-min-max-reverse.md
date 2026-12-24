# Array Traversal: Minimum, Maximum and Reverse (my notes)

## Concept
An array in NASM is just values stored one after another in memory. With
`arr dq 7, 3, 9, 3`, each element is 8 bytes, so element `i` lives at
`arr + i*8`, written as `[arr + rcx*8]` when `rcx` holds the index.
Traversal means visiting every index from `0` to `count - 1` exactly once
and doing the same small job at each element: compare it, add it, or swap it.

## Why it matters
Most array tasks are one traversal pattern with a different job inside:
finding the minimum or maximum, summing, counting matches, or reversing.
The two mistakes that break these programs are forgetting the scale (`*8`
for `dq`) and using the wrong signed/unsigned jump — indices and counts are
unsigned, but the values in the array are usually signed.

## Simple example 1: minimum and maximum in one pass
Start with element 0 as both the current minimum (`rax`) and maximum
(`rbx`), then compare every later element against both.

```asm
section .data
    arr   dq 7, 3, 9, 3
    count dq 4

section .text
    lea rsi, [rel arr]      ; rsi = address of arr[0]
    mov rax, [rsi]          ; min = arr[0]
    mov rbx, rax            ; max = arr[0]
    mov rcx, 1              ; index i = 1 (element 0 already taken)

min_max_loop:
    cmp rcx, [rel count]
    jae min_max_done        ; i >= count (unsigned): finished
    mov rdx, [rsi + rcx*8]  ; rdx = arr[i]
    cmp rdx, rax
    jge not_min             ; arr[i] >= min (signed): keep min
    mov rax, rdx            ; new minimum
not_min:
    cmp rdx, rbx
    jle not_max             ; arr[i] <= max (signed): keep max
    mov rbx, rdx            ; new maximum
not_max:
    inc rcx
    jmp min_max_loop

min_max_done:
    ; rax = 3 (minimum), rbx = 9 (maximum)
```

## Simple example 2: reverse in place with two indices
Keep one index at the start (`rcx`) and one at the end (`rdx`), swap the
two elements, then move both indices towards the middle. Stop when they
meet or cross — that is why the condition is `i >= j`, not `i == j`.

```asm
    lea rsi, [rel arr]
    xor rcx, rcx            ; i = 0
    mov rdx, [rel count]
    dec rdx                 ; j = count - 1

reverse_loop:
    cmp rcx, rdx
    jae reverse_done        ; i >= j (unsigned): middle reached
    mov rax, [rsi + rcx*8]  ; rax = arr[i]
    mov rbx, [rsi + rdx*8]  ; rbx = arr[j]
    mov [rsi + rcx*8], rbx  ; arr[i] = old arr[j]
    mov [rsi + rdx*8], rax  ; arr[j] = old arr[i]
    inc rcx                 ; i++
    dec rdx                 ; j--
    jmp reverse_loop

reverse_done:
    ; arr is now 3, 9, 3, 7
```

Swapping needs a register in between, because x86-64 has no
memory-to-memory `mov`.

## Remember
- Element address = `base + index * element size`; scale is 1, 2, 4 or 8
  to match `db`, `dw`, `dd`, `dq`.
- Index/count comparisons use unsigned jumps (`jae`, `jb`); signed value
  comparisons use `jge`, `jle`, `jg`, `jl`.
- Initialise min/max from `arr[0]`, not from 0 — an all-negative array
  would otherwise report a maximum of 0 that is not in the array.
- Reverse stops at `i >= j`; with an odd count the middle element stays
  where it is, which is correct.
- An empty array (`count = 0`) has no `arr[0]`, so guard for it before
  reading the first element.

## Practice
For `arr dq 5, -2, 8, 8, 1` (count 5): what are the minimum, maximum and
the reversed array?

Answer: minimum `-2`, maximum `8`, reversed `1, 8, 8, -2, 5`. Note the
minimum is negative, which is why the value comparisons must be signed
(`jge`/`jle`) — with unsigned jumps `-2` would look like a huge number.
