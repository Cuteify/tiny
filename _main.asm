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

section .text.main progbits alloc exec nowrite align=16
global main
; ==============================
; Function: main
main:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    jmp func_end_main
    func_end_main:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_len progbits alloc exec nowrite align=16
global std_strings_len
global __string_len
; ==============================
; Function: std_strings_len
__string_len:
std_strings_len:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    lea RAX, [rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量p
    mov RAX, QWORD[rbp-72]
    mov RBX, 8
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量_p1
    mov RBX, QWORD[rbp-80]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_strings_len
    func_end_std_strings_len:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_cap progbits alloc exec nowrite align=16
global std_strings_cap
global __string_cap
; ==============================
; Function: std_strings_cap
__string_cap:
std_strings_cap:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    lea RAX, [rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量p
    mov RAX, QWORD[rbp-72]
    mov RBX, 16
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量_p2
    mov RBX, QWORD[rbp-80]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_strings_cap
    func_end_std_strings_cap:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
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
lea rdi, [rbp]
call _debug_print_stack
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
mov rdx, 24
syscall
lea rdi, [rbp]
call _debug_print_stack
mov rax, 60
mov rdi, 1
syscall
pop rbx
pop rbp
ret
section .text._debug_print_stack progbits alloc exec nowrite align=1
; ==============================
; Runtime helper: print call stack
_debug_print_stack:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
push r14
push r15
mov r12, rdi
test r12, r12
jz ._dbg_stk_done
mov r12, [r12]
mov rax, 1
mov rdi, 2
lea rsi, [rel _dbg_stack_msg]
mov rdx, 13
syscall
xor r13, r13
._dbg_stk_loop:
cmp r13, 32
jge ._dbg_stk_done
test r12, r12
jz ._dbg_stk_done
cmp r12, 4096
jb ._dbg_stk_done
mov rbx, [r12+8]
test rbx, rbx
jz ._dbg_stk_done
mov rax, 1
mov rdi, 2
lea rsi, [rel _dbg_at_msg]
mov rdx, 5
syscall
mov rdi, rbx
call _debug_resolve_sym64
test rax, rax
jz ._dbg_stk_addr_only
mov r14, rax
mov r15, rdx
mov rdi, r14
call _debug_strlen64
mov rdx, rax
mov rax, 1
mov rdi, 2
mov rsi, r14
syscall
mov rax, 1
mov rdi, 2
lea rsi, [rel _dbg_plus_msg]
mov rdx, 1
syscall
mov rdi, r15
call _debug_print_hex64
jmp ._dbg_stk_next
._dbg_stk_addr_only:
mov rdi, rbx
call _debug_print_hex64
._dbg_stk_next:
mov r12, [r12]
inc r13
jmp ._dbg_stk_loop
._dbg_stk_done:
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret
section .text._debug_print_hex64 progbits alloc exec nowrite align=1
_debug_print_hex64:
push rbp
mov rbp, rsp
push rbx
push r12
sub rsp, 32
mov r12, rdi
mov byte [rsp], 48
mov byte [rsp+1], 120
mov rcx, 16
lea rbx, [rsp+17]
._dbg_hex_loop:
mov rax, r12
and rax, 15
cmp rax, 10
jb ._dbg_hex_digit
add rax, 87
jmp ._dbg_hex_store
._dbg_hex_digit:
add rax, 48
._dbg_hex_store:
mov [rbx], al
dec rbx
shr r12, 4
dec rcx
jnz ._dbg_hex_loop
mov byte [rsp+18], 10
mov rax, 1
mov rdi, 2
lea rsi, [rsp]
mov rdx, 19
syscall
add rsp, 32
pop r12
pop rbx
pop rbp
ret
section .text._debug_resolve_sym64 progbits alloc exec nowrite align=1
_debug_resolve_sym64:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
mov r12, rdi
xor rax, rax
xor rdx, rdx
lea rbx, [rel _dbg_syms]
xor r13, r13
._dbg_res_loop:
mov rcx, [rbx]
test rcx, rcx
jz ._dbg_res_done
mov r8, [rbx+8]
cmp rcx, r12
ja ._dbg_res_next
cmp rcx, r13
jb ._dbg_res_next
mov r13, rcx
mov rax, r8
._dbg_res_next:
add rbx, 16
jmp ._dbg_res_loop
._dbg_res_done:
test rax, rax
jz ._dbg_res_ret
mov rdx, r12
sub rdx, r13
._dbg_res_ret:
pop r13
pop r12
pop rbx
pop rbp
ret
section .text._debug_strlen64 progbits alloc exec nowrite align=1
_debug_strlen64:
xor rax, rax
._dbg_strlen_loop:
cmp byte [rdi+rax], 0
je ._dbg_strlen_done
inc rax
jmp ._dbg_strlen_loop
._dbg_strlen_done:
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
    _dbg_stack_msg db "stack trace:", 10
    _dbg_stack_msg_len equ $ - _dbg_stack_msg
    _dbg_at_msg db "  at "
    _dbg_at_msg_len equ $ - _dbg_at_msg
    _dbg_plus_msg db "+"
    _dbg_plus_msg_len equ $ - _dbg_plus_msg
section .data
section .data._dbg_syms progbits alloc
align 8
_dbg_syms:
    dq main
    dq _dbg_sym_0
    dq std_strings_len
    dq _dbg_sym_1
    dq std_strings_cap
    dq _dbg_sym_2
    dq 0
_dbg_sym_0 db `main`, 0
_dbg_sym_1 db `/home/gx/Desktop/______/tiny/pkg/strings.len`, 0
_dbg_sym_2 db `/home/gx/Desktop/______/tiny/pkg/strings.cap`, 0
