# Strings in NASM (my notes)

## Concept
In assembly a string is just bytes stored one after another in memory.
There is no built-in string type and no stored length, so a common
convention is to end the string with a zero byte (the null terminator):

```asm
section .data
    msg db "Hello", 0    ; H e l l o 0  — 6 bytes in memory
```

`db` (define byte) stores each character as one byte. The final `0` is
not part of the text; it is the marker that says "the string ends here".
Note the difference between `0` (the number zero, used as the terminator)
and `'0'` (the character zero, ASCII code 48).

## Why it matters
Because no length is stored, any code that processes a string must find
the end itself by scanning for the zero byte. That is how string length,
copying and printing routines work: walk byte by byte until the
terminator is reached. It also explains a classic bug — if the zero byte
is missing, the scan keeps going into whatever bytes follow in memory.

The `write` syscall is the opposite case: it does not look for a
terminator, it needs the exact number of bytes in `rdx`. So before
printing a null-terminated string, first count its length, then pass
that count to `write`.

## Simple example: finding the length
Count bytes until the zero byte is found. The length does not include
the terminator, so `"Hello", 0` has length 5, not 6:

```asm
section .data
    msg db "Hello", 0

section .text
    global _start

_start:
    xor rcx, rcx              ; i = 0 (also the length so far)

len_loop:
    cmp byte [msg + rcx], 0   ; is this byte the terminator?
    je len_done               ; yes: finished, rcx holds the length
    inc rcx                   ; no: count this character
    jmp len_loop

len_done:
    ; rcx = 5 for "Hello"
    mov rax, 60               ; exit syscall
    xor rdi, rdi              ; exit code 0
    syscall
```

`byte [msg + rcx]` reads one byte at the address `msg + rcx`, so `rcx`
works both as the index into the string and as the running length.

## Remember
- A string in `.data` needs its terminator written explicitly: `, 0`.
- Length counts characters only, never the terminator.
- `cmp byte [msg + rcx], 0` must say `byte`, because NASM cannot guess
  the operand size from a memory address alone.
- An empty string is just the terminator: `msg db 0` has length 0, and
  the loop above exits on its first check.
- `syscall` overwrites `rcx`, so if the length in `rcx` is needed after
  a syscall, move it to another register (for example `rdx` for the
  `write` length) before the `syscall` instruction.

## Practice
What is in `rcx` when this loop finishes, and how many bytes does
`text` occupy in memory?

```asm
section .data
    text db "COA-AL", 0
```

Answer: the loop counts C, O, A, -, A, L and stops at the zero byte, so
`rcx = 6`. In memory `text` occupies 7 bytes — 6 characters plus the
terminator.
