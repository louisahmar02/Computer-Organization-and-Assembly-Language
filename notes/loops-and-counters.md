# Loops and Counters (my notes)

## Concept
A loop in NASM is not a special block. It is four pieces working together:
a label at the top, the work inside, a counter update, and a conditional
jump back to the label. The loop ends when the counter reaches its limit
and the jump is no longer taken.

```asm
    mov rcx, 5          ; counter = 5
    xor rax, rax        ; sum = 0

sum_loop:
    add rax, rcx        ; sum = sum + counter
    dec rcx             ; counter--
    jnz sum_loop        ; if counter != 0, repeat
    ; rax = 5 + 4 + 3 + 2 + 1 = 15
```

`dec rcx` sets the zero flag when `rcx` becomes 0, so `jnz` (jump if not
zero) is enough — no separate `cmp` is needed for counting down to zero.

## Why it matters
Counting up needs an explicit limit check, counting down to zero does not.
That is why many assembly loops count down: one instruction (`dec`) both
updates the counter and sets the flag the jump tests. The same pattern
drives array traversal, repeated addition for multiplication, and delays.

## Simple example: counting up with a limit
When the counter must also be used as an index (0, 1, 2, ...), count up
and compare against the limit instead:

```asm
    xor rcx, rcx        ; i = 0
    xor rax, rax        ; sum = 0

count_up:
    cmp rcx, 5
    jae count_done      ; i >= 5 (unsigned): finished
    inc rcx             ; i++
    add rax, rcx        ; sum = sum + i
    jmp count_up

count_done:
    ; rax = 1 + 2 + 3 + 4 + 5 = 15
```

## Remember
- Initialise the counter before the label, or the loop runs with whatever
  value the register happened to hold.
- Update the counter inside the loop every time. Forgetting it makes an
  infinite loop, because the exit condition never becomes true.
- `loop label` exists (it decrements `rcx` and jumps if non-zero), but it
  only works with `rcx` and is slower on modern CPUs; `dec` + `jnz` says
  the same thing clearly.
- `syscall` overwrites `rcx` (and `r11`). A counter kept in `rcx` across a
  `syscall` inside the loop will be destroyed, so move the counter to a
  register such as `rbx` or `r12`–`r15` in that case.
- Check the exit condition at the right place: testing before the body
  allows zero iterations, testing after the body always runs it once.

## Practice
What is in `rax` after this loop, and how many times does the body run?

```asm
    mov rcx, 4
    mov rax, 1
mul_loop:
    add rax, rax
    dec rcx
    jnz mul_loop
```

Answer: the body runs 4 times and doubles `rax` each time, so
`rax = 1 × 2 × 2 × 2 × 2 = 16`.
