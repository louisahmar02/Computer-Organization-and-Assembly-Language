# Week 10–11 Practice Questions (with answer key)

## Questions
1. `rsp = 0x7fffffffe000`. After `push rax` and `push rbx`, what is `rsp`?
2. A function needs a local variable but the caller also uses `rbx` after the
   call. What must the function do if it wants to use `rbx`?
3. In which registers do the 1st, 3rd and 7th integer arguments go when
   calling a C function on Linux x86-64?
4. Why do we write `xor rax, rax` before `call printf` when printing only
   integers?
5. `call func` is executed at address `0x401020` and the `call` instruction
   is 5 bytes long. What value is pushed on the stack?
6. A value in `rcx` is needed after calling a library function. Is it safe to
   leave it in `rcx`? Why or why not?

## Answer key
1. Each `push` subtracts 8: `0x7fffffffe000 - 16 = 0x7fffffffdff0`.
2. `rbx` is callee-saved, so the function must `push rbx` at the start and
   `pop rbx` before `ret`, restoring the caller's value.
3. 1st in `rdi`, 3rd in `rdx`, 7th on the stack (only six argument
   registers: `rdi, rsi, rdx, rcx, r8, r9`).
4. `printf` is variadic; `rax` must hold the number of vector (`xmm`)
   registers used for arguments. With no floating-point arguments, that
   count is 0.
5. The return address: the next instruction, `0x401025`.
6. No. `rcx` is caller-saved, so the called function may overwrite it. Save
   it on the stack or move it to a callee-saved register first.
