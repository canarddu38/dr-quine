%define i 5

section .text
global main
extern dprintf
extern snprintf
extern system
extern perror

%define CODE "%2$cdefine i %5$d%1$c%1$csection .text%1$cglobal main%1$cextern dprintf%1$cextern snprintf%1$cextern system%1$cextern perror%1$c%1$c%2$cdefine CODE %3$c%4$s%3$c%1$c%1$cmain:%1$c	push rbp%1$c	mov rbp, rsp%1$c	push rbx%1$c	sub rsp, 24%1$c%1$c	mov eax, i%1$c	test eax, eax%1$c	jle .success%1$c%1$c	lea rdi, [rel source_file]%1$c	mov esi, 64%1$c	lea rdx, [rel source_format]%1$c	mov ecx, i - 1%1$c	xor eax, eax%1$c	call snprintf wrt ..plt%1$c	test eax, eax%1$c	js .error%1$c	cmp eax, 64%1$c	jae .error%1$c%1$c	lea rdi, [rel executable]%1$c	mov esi, 64%1$c	lea rdx, [rel executable_format]%1$c	mov ecx, i - 1%1$c	xor eax, eax%1$c	call snprintf wrt ..plt%1$c	test eax, eax%1$c	js .error%1$c	cmp eax, 64%1$c	jae .error%1$c%1$c	mov eax, 2%1$c	lea rdi, [rel source_file]%1$c	mov esi, 577%1$c	mov edx, 0o644%1$c	syscall%1$c	test rax, rax%1$c	js .error%1$c	mov ebx, eax%1$c%1$c	mov rdi, rbx%1$c	lea rsi, [rel code]%1$c	mov edx, 10%1$c	mov ecx, 37%1$c	mov r8d, 34%1$c	lea r9, [rel code]%1$c	mov qword [rsp], i - 1%1$c	xor eax, eax%1$c	call dprintf wrt ..plt%1$c	test eax, eax%1$c	js .close_error%1$c%1$c	mov eax, 3%1$c	mov edi, ebx%1$c	syscall%1$c%1$c	lea rdi, [rel command]%1$c	mov esi, 256%1$c	lea rdx, [rel compile_format]%1$c	lea rcx, [rel source_file]%1$c	lea r8, [rel executable]%1$c	xor eax, eax%1$c	call snprintf wrt ..plt%1$c	test eax, eax%1$c	js .error%1$c	cmp eax, 256%1$c	jae .error%1$c%1$c	lea rdi, [rel command]%1$c	call system wrt ..plt%1$c	test eax, eax%1$c	jnz .error%1$c%1$c	mov eax, i%1$c	cmp eax, 0%1$c	jle .success%1$c	lea rdi, [rel command]%1$c	mov esi, 256%1$c	lea rdx, [rel run_format]%1$c	lea rcx, [rel executable]%1$c	xor eax, eax%1$c	call snprintf wrt ..plt%1$c	test eax, eax%1$c	js .error%1$c	cmp eax, 256%1$c	jae .error%1$c%1$c	lea rdi, [rel command]%1$c	call system wrt ..plt%1$c	test eax, eax%1$c	jnz .error%1$c%1$c.success:%1$c	xor eax, eax%1$c	jmp .return%1$c%1$c.close_error:%1$c	mov eax, 3%1$c	mov edi, ebx%1$c	syscall%1$c%1$c.error:%1$c	lea rdi, [rel error_message]%1$c	call perror wrt ..plt%1$c	mov eax, 1%1$c%1$c.return:%1$c	add rsp, 24%1$c	pop rbx%1$c	pop rbp%1$c	ret%1$c%1$csection .rodata%1$ccode:%1$c	db CODE, 0%1$c%1$csource_format: db %3$cSully_%%d.s%3$c, 0%1$cexecutable_format: db %3$cSully_%%d%3$c, 0%1$ccompile_format: db %3$cnasm -f elf64 %%s -o Sully.o && gcc Sully.o -o %%s%3$c, 0%1$crun_format: db %3$c./%%s%3$c, 0%1$cerror_message: db %3$cSully%3$c, 0%1$c%1$csection .bss%1$csource_file: resb 64%1$cexecutable: resb 64%1$ccommand: resb 256%1$c"

main:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24

	mov eax, i
	test eax, eax
	jle .success

	lea rdi, [rel source_file]
	mov esi, 64
	lea rdx, [rel source_format]
	mov ecx, i - 1
	xor eax, eax
	call snprintf wrt ..plt
	test eax, eax
	js .error
	cmp eax, 64
	jae .error

	lea rdi, [rel executable]
	mov esi, 64
	lea rdx, [rel executable_format]
	mov ecx, i - 1
	xor eax, eax
	call snprintf wrt ..plt
	test eax, eax
	js .error
	cmp eax, 64
	jae .error

	mov eax, 2
	lea rdi, [rel source_file]
	mov esi, 577
	mov edx, 0o644
	syscall
	test rax, rax
	js .error
	mov ebx, eax

	mov rdi, rbx
	lea rsi, [rel code]
	mov edx, 10
	mov ecx, 37
	mov r8d, 34
	lea r9, [rel code]
	mov qword [rsp], i - 1
	xor eax, eax
	call dprintf wrt ..plt
	test eax, eax
	js .close_error

	mov eax, 3
	mov edi, ebx
	syscall

	lea rdi, [rel command]
	mov esi, 256
	lea rdx, [rel compile_format]
	lea rcx, [rel source_file]
	lea r8, [rel executable]
	xor eax, eax
	call snprintf wrt ..plt
	test eax, eax
	js .error
	cmp eax, 256
	jae .error

	lea rdi, [rel command]
	call system wrt ..plt
	test eax, eax
	jnz .error

	mov eax, i
	cmp eax, 0
	jle .success
	lea rdi, [rel command]
	mov esi, 256
	lea rdx, [rel run_format]
	lea rcx, [rel executable]
	xor eax, eax
	call snprintf wrt ..plt
	test eax, eax
	js .error
	cmp eax, 256
	jae .error

	lea rdi, [rel command]
	call system wrt ..plt
	test eax, eax
	jnz .error

.success:
	xor eax, eax
	jmp .return

.close_error:
	mov eax, 3
	mov edi, ebx
	syscall

.error:
	lea rdi, [rel error_message]
	call perror wrt ..plt
	mov eax, 1

.return:
	add rsp, 24
	pop rbx
	pop rbp
	ret

section .rodata
code:
	db CODE, 0

source_format: db "Sully_%d.s", 0
executable_format: db "Sully_%d", 0
compile_format: db "nasm -f elf64 %s -o Sully.o && gcc Sully.o -o %s", 0
run_format: db "./%s", 0
error_message: db "Sully", 0

section .bss
source_file: resb 64
executable: resb 64
command: resb 256
