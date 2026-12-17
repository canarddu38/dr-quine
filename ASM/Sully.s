section .text
extern dprintf

%define i 5
%define CODE ""

global main
main:
; call dprintf
push rbx

mov rax, 2
lea rdi, [rel file]
mov rsi, 577
mov rdx, 0o644
syscall

test rax, rax
js .error

mov rbx, rax
mov rdi, rbx
lea rsi, [rel code]
mov rdx, 10
mov rcx, 37
mov r8, 34
lea r9, [rel code]

xor eax, eax
call dprintf wrt ..plt


mov rdi, rbx
mov rax, 3
syscall

mov eax, 0
pop rbx
ret

.error:
mov eax, 1
pop rbx
ret

section .rodata
code:
db CODE, 0
file:
db "Sully_%i.s", 0
