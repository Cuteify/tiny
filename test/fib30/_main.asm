section .bss
    __global_std_memory_gFreeHeads resq 1
    __global_std_memory_gLeaks resq 1
    __global_std_memory_gLeakSizes resq 1
    __global_std_memory_gAllLeaks resq 1
    __global_std_memory_gAllLeakSizes resq 1
section .data
    __global_std_memory_TINY_MAX dq 1024
    __global_std_memory_SMALL_MAX dq 4096
    __global_std_memory_MIDDLE_MAX dq 65536
    __global_std_memory_LARGE_MAX dq 262144
    __global_std_memory_CHUNK_SIZE dq 65536
    __global_std_memory_IS_FREE dq 1
    __global_std_memory_PREV_FREE dq 2
    __global_std_memory_RC_BIT dq 4
    __global_std_memory_FLAG_MASK dq 7
    __global_std_memory_HDR_SIZE dq 2
    __global_std_memory_PTR_SIZE dq 8
    __global_std_memory_gAllocCount dq 0
    __global_std_memory_gFreeCount dq 0
    __global_std_memory_gLeakCount dq 0
    __global_std_memory_gAllAllocCount dq 0
    __global_std_memory_gAllFreeCount dq 0
    __global_std_memory_gAllLeakCount dq 0
    __global_std_memory_gAllLeakOverflow dq 0
    __global_std_memory_gDropCount dq 0
section .text progbits alloc exec nowrite align=16
global _start

section .text._home_gx_Desktop_tiny_test_fib30_fib progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_test_fib30_fib
; ==============================
; Function: _home_gx_Desktop_tiny_test_fib30_fib
_home_gx_Desktop_tiny_test_fib30_fib:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    sub rsp, 96; 分配局部变量空间(96字节, 含对齐)
    mov QWORD [rbp-24], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-24]
; left operand
    cmp RAX, 1
    jg end_if_2
    if_2:
    mov RAX, QWORD[rbp-24]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_test_fib30_fib
    end_if_2:
    mov QWORD[rbp-32], 0
; 设置变量__r0
    mov QWORD[rbp-40], 1
; 设置变量__r1
    mov QWORD[rbp-48], 2
; 设置变量__i
    mov QWORD[rbp-56], 0
; 设置变量__v




    for_2: ; for循环开始
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-24]
; right operand
    cmp R12, RCX
    jg for_2_end
    for_2_body:


    mov RAX, QWORD[rbp-40]
    mov RBX, QWORD[rbp-32]
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量__v
    mov RAX, QWORD[rbp-40]
    mov QWORD[rbp-32], RAX
; 设置变量__r0
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-40], RAX
; 设置变量__r1
    mov RBX, QWORD[rbp-48]
    mov RAX, 1
    mov QWORD[rbp-48], RBX
    add QWORD[rbp-48], RAX
; 设置变量__i
    for_2_continue:


    jmp for_2; for循环
    for_2_end: ; for循环结束
    mov RAX, QWORD[rbp-40]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_test_fib30_fib
    func_end__home_gx_Desktop_tiny_test_fib30_fib:
    add rsp, 96; 清理局部变量 + 对齐
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.main progbits alloc exec nowrite align=16
global main
; ==============================
; Function: main
main:
    push rbp
    mov rbp, rsp
    sub rsp, 32; 分配局部变量空间(32字节, 含对齐)
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 30
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_test_fib30_fib
; return值存入RAX
    jmp func_end_main
    func_end_main:
    add rsp, 32; 清理局部变量 + 对齐
    leave; 恢复栈帧
    ret

; ======函数完毕=======


; ==============================
; 程序入口点 (ELF入口)
_start:
    call main
    mov rdi, rax
    mov rax, 60
    syscall

section .text._panic_index_oob progbits alloc exec nowrite align=1
; ==============================
; Runtime helper: index out of range panic
_panic_index_oob:
push rbp
mov rbp, rsp
push rbx
mov rax, 1
mov rdi, 2
lea rsi, [rel _oob_msg]
mov rdx, 21
syscall
mov rax, 60
mov rdi, 1
syscall
pop rbx
pop rbp
ret
section .text._panic_nil_deref progbits alloc exec nowrite align=1
; ==============================
; Runtime helper: nil pointer dereference panic
_panic_nil_deref:
push rbp
mov rbp, rsp
push rbx
mov rax, 1
mov rdi, 2
lea rsi, [rel _nil_msg]
mov rdx, 23
syscall
mov rax, 60
mov rdi, 1
syscall
pop rbx
pop rbp
ret
section .text._memmove progbits alloc exec nowrite align=1
; ==============================
; Runtime helper: memmove(dst, src, n)
_memmove:
push rbp
mov rbp, rsp
push rbx
mov rcx, rdx
cmp rdi, rsi
jge .memmove_rev
cld
rep movsb
jmp .memmove_done
.memmove_rev:
std
lea rsi, [rsi+rcx-1]
lea rdi, [rdi+rcx-1]
rep movsb
cld
.memmove_done:
pop rbx
pop rbp
ret

section .data._oob_msg progbits alloc nowrite align=1
    _oob_msg db "index out of range", 10
    _oob_msg_len equ $ - _oob_msg
    _nil_msg db "nil pointer dereference", 10
    _nil_msg_len equ $ - _nil_msg
section .data
