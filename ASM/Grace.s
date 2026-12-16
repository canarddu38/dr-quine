section .text
extern dprintf

%define CODE "section .text%1$cextern dprintf%1$c%1$c%2$cdefine CODE %3$c%4$s%3$c%1$c%2$cdefine MAIN_EXPORT global main%1$c%2$cdefine MAIN_LABEL main%1$c%1$cMAIN_EXPORT%1$cMAIN_LABEL:%1$c; call dprintf%1$cpush rbx%1$c%1$cmov rax, 2%1$clea rdi, [rel file]%1$cmov rsi, 577%1$cmov rdx, 0o644%1$csyscall%1$c%1$ctest rax, rax%1$cjs .error%1$c%1$cmov rbx, rax%1$cmov rdi, rbx%1$clea rsi, [rel code]%1$cmov rdx, 10%1$cmov rcx, 37%1$cmov r8, 34%1$clea r9, [rel code]%1$c%1$cxor eax, eax%1$ccall dprintf wrt ..plt%1$c%1$c%1$cmov rdi, rbx%1$cmov rax, 3%1$csyscall%1$c%1$cmov eax, 0%1$cpop rbx%1$cret%1$c%1$c.error:%1$cmov eax, 1%1$cpop rbx%1$cret%1$c%1$csection .rodata%1$ccode:%1$cdb CODE, 0%1$cfile:%1$cdb %3$cGrace_kid.s%3$c, 0%1$c"
%define MAIN_EXPORT global main
%define MAIN_LABEL main

MAIN_EXPORT
MAIN_LABEL:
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
db "Grace_kid.s", 0
