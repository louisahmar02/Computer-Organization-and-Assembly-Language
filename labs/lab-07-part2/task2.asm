section .data
arr dd 10, 20, 30, 40, 50 ; 5 numbers, 4 bytes each
section .bss
total resd 1 ; 4 bytes, starts as 0
section .text
global _start
_start:
mov rsi, arr ; RSI = address of arr (pointer)
xor eax, eax ; EAX = 0 (running sum)
add eax, [rsi] ; add arr[0]
add rsi, 4 ; move pointer to the next element
; TODO 1: repeat the two lines above 4 more times (5 additions in total).
; The last element does not need the final "add rsi, 4".
; TODO 2: store the sum in the .bss variable.
; Hint: mov [total], eax


add eax, [rsi]		 ; add arr[1]
add rsi, 4 		; move pointer to the next element
add eax, [rsi]		 ; add arr[2]
add rsi, 4		 ; move pointer to the next element
add eax, [rsi]		 ; add arr[3]

add rsi, 4		 ; move pointer to the next element

add eax, [rsi]		 ; add arr[4]


mov[total],eax
done:
mov edi, eax ; exit code = sum
mov eax, 60
syscall
