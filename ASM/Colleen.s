section .text
global main
extern printf
; hello world
main:
	; call printf
	push rbp
	mov rbp, rsp

	mov rdi, t
	mov rsi, 10
	mov rdx, 9
	mov rcx, 34
	mov r8, t
	xor eax, eax
	call printf

	mov eax, 0
	pop rbp
	ret

section .rodata
t:
	db "section .text%1$cglobal main%1$cextern printf%1$c; hello world%1$cmain:%1$c%2$c; call printf%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%1$c%2$cmov rdi, t%1$c%2$cmov rsi, 10%1$c%2$cmov rdx, 9%1$c%2$cmov rcx, 34%1$c%2$cmov r8, t%1$c%2$cxor eax, eax%1$c%2$ccall printf%1$c%1$c%2$cmov eax, 0%1$c%2$cpop rbp%1$c%2$cret%1$c%1$csection .rodata%1$ct:%1$c%2$cdb %3$c%4$s%3$c, 0%1$c", 0
