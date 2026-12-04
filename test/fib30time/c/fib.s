	.file	"fib.c"
	.intel_syntax noprefix
	.text
	.globl	"fib"
	.type	"fib", @function
"fib":
.LFB11:
	.cfi_startproc
	lea	rsp, -24[rsp]
	.cfi_def_cfa_offset 32
	mov	QWORD PTR 8[rsp], rbx
	.cfi_offset 3, -24
	mov	ebx, edi
	movsxd	rax, edi
	cmp	edi, 1
	jle	.L1
	mov	QWORD PTR 16[rsp], r14
	lea	edi, -1[rdi]
	.cfi_offset 14, -16
	call	"fib"
	mov	r14, rax
	lea	edi, -2[rbx]
	call	"fib"
	add	r14, rax
	mov	rax, r14
	mov	r14, QWORD PTR 16[rsp]
	.cfi_restore 14
.L1:
	mov	rbx, QWORD PTR 8[rsp]
	lea	rsp, 24[rsp]
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE11:
	.size	"fib", .-"fib"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"fib(30)=%lld, time=%lld ns\n"
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB12:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 48
	.cfi_def_cfa_offset 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	mov	rsi, rsp
	mov	edi, 1
	call	"clock_gettime"@PLT
	mov	edi, 30
	call	"fib"
	mov	rbx, rax
	lea	rsi, 16[rsp]
	mov	edi, 1
	call	"clock_gettime"@PLT
	mov	rdx, QWORD PTR 16[rsp]
	sub	rdx, QWORD PTR [rsp]
	imul	rdx, rdx, 1000000000
	add	rdx, QWORD PTR 24[rsp]
	sub	rdx, QWORD PTR 8[rsp]
	mov	rsi, rbx
	lea	rdi, .LC0[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L8
	mov	eax, 0
	add	rsp, 48
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	"__stack_chk_fail"@PLT
	.cfi_endproc
.LFE12:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
