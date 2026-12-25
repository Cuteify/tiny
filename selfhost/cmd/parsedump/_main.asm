section .bss
    __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList resb 24
    __global__home_gx_Desktop_tiny_selfhost_lexer_gKwReady resb 1
    __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList resb 24
    __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimReady resb 1
    __global__home_gx_Desktop_tiny_selfhost_parser_ops resq 1
    __global_std_memory_gFreeHeads resq 1
    __global_std_memory_gLeaks resq 1
    __global_std_memory_gLeakSizes resq 1
    __global_std_memory_gAllLeaks resq 1
    __global_std_memory_gAllLeakSizes resq 1
section .data
    __global_std_console_gTrueColor dq 0
    __global_std_console_g256Color dq 0
    __global_std_console_gMouse dq 0
    __global_std_console_gSixel dq 0
    __global_std_console_gTermDetected dq 0
    __global_std_console_gAdvancedEnabled dq 1
    __global_std_console_gColorMode dq 0
    __global_std_console_gMouseMode dq 0
    __global_std_console_gSixelMode dq 0
    __global_std_console_STDIN dd 0
    __global_std_console_STDOUT dd 1
    __global_std_console_ESC dq 27
    __global_std_console_STDOUT_FD dq 1
    __global_std_console_CURSOR_UP dq 65
    __global_std_console_CURSOR_DOWN dq 66
    __global_std_console_CURSOR_RIGHT dq 67
    __global_std_console_CURSOR_LEFT dq 68
    __global__home_gx_Desktop_tiny_selfhost_errors_ZH dq 1
    __global__home_gx_Desktop_tiny_selfhost_errors_ERROR dq 0
    __global__home_gx_Desktop_tiny_selfhost_errors_WARNING dq 1
    __global__home_gx_Desktop_tiny_selfhost_errors_NOTE dq 2
    __global__home_gx_Desktop_tiny_selfhost_errors_PANIC dq 3
    __global__home_gx_Desktop_tiny_selfhost_lexer_PREFETCH_CAP dq 24
    __global__home_gx_Desktop_tiny_selfhost_lexer_NONE dq 0
    __global__home_gx_Desktop_tiny_selfhost_lexer_STRING dq 1
    __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD dq 2
    __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER dq 3
    __global__home_gx_Desktop_tiny_selfhost_lexer_NUMBER dq 4
    __global__home_gx_Desktop_tiny_selfhost_lexer_NAME dq 5
    __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefNamed dq 0
    __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefPointer dq 1
    __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefSlice dq 2
    __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefArray dq 3
    __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefMap dq 4
    __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefFunc dq 5
    __global__home_gx_Desktop_tiny_selfhost_parser_ExprNum dq 1
    __global__home_gx_Desktop_tiny_selfhost_parser_ExprBinOp dq 2
    __global__home_gx_Desktop_tiny_selfhost_parser_ExprUnaryOp dq 3
    __global__home_gx_Desktop_tiny_selfhost_parser_ExprVar dq 4
    __global__home_gx_Desktop_tiny_selfhost_parser_ExprCall dq 5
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

section .text._home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
_home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-136], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD[rbp-72], 65536
; 设置变量cap
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD [rsp+0], RAX
    add QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_bufNew
    mov QWORD[rbp-80], RAX
; 设置变量buf
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    jne end_if_1
    if_1:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_1
    mov QWORD [rsp+0+8], 12
    mov QWORD [rsp+0+16], 12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    mov QWORD QWORD[rbp-160], 0
    mov QWORD [rbp-160+8], 0
    mov QWORD [rbp-160+16], 0
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
    end_if_1:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_toCstring
    mov QWORD[rbp-88], RAX
; 设置变量cpath
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_open
    mov DWORD[rbp-92], EAX
; 设置变量fd
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov EAX, DWORD[rbp-92]
; left operand
    cmp RAX, 0
    jl end_if_2
    if_2:
    sub rsp, 32; register args buffer
    mov EAX, DWORD[rbp-92]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_read
    mov DWORD[rbp-96], EAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov EAX, DWORD[rbp-92]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_close
    mov EAX, DWORD[rbp-96]
; left operand
    cmp RAX, 0
    jle end_if_3
    and_mid_1:
    mov EAX, DWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jg end_if_3
    if_3:
    mov EAX, DWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量pos
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_bufSetByte
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov RAX, QWORD [RBP-160+16]
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
    end_if_3:
    end_if_2:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_2
    mov QWORD [rsp+0+8], 33
    mov QWORD [rsp+0+16], 33
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_toCstring
    mov QWORD[rbp-112], RAX
; 设置变量cpath2
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_open
    mov DWORD[rbp-116], EAX
; 设置变量fd2
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov EAX, DWORD[rbp-116]
; left operand
    cmp RAX, 0
    jl end_if_4
    if_4:
    sub rsp, 32; register args buffer
    mov EAX, DWORD[rbp-116]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_read
    mov DWORD[rbp-120], EAX
; 设置变量n2
    sub rsp, 16; register args buffer
    mov EAX, DWORD[rbp-116]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_close
    mov EAX, DWORD[rbp-120]
; left operand
    cmp RAX, 0
    jle end_if_5
    and_mid_2:
    mov EAX, DWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jg end_if_5
    if_5:
    mov EAX, DWORD[rbp-120]
    mov QWORD[rbp-128], RAX
; 设置变量pos2
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_bufSetByte
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov RAX, QWORD [RBP-160+16]
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
    end_if_5:
    end_if_4:
    sub rsp, 32; register args buffer
    push str_3
    push 18
    mov RBX, QWORD [rbp-64]
    push RBX
    mov RBX, QWORD [rbp-64+8]
    push RBX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    mov QWORD QWORD[rbp-160], 0
    mov QWORD [rbp-160+8], 0
    mov QWORD [rbp-160+16], 0
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
    func_end__home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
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
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
    mov RAX, QWORD [RBP-112]
    mov QWORD [rbp-64+0], RAX
    mov RAX, QWORD [RBP-112+8]
    mov QWORD [rbp-64+8], RAX
    mov RAX, QWORD [RBP-112+16]
    mov QWORD [rbp-64+16], RAX
; 设置变量src
    sub rsp, 32; register args buffer
    push str_4
    push 5
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH]
    push RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH+8]
    push RAX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    sub rsp, 32; register args buffer
    push str_5
    push 4
    sub rsp, 16; register args buffer
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call std_strings_itoa
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    jne end_if_6
    if_6:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_6
    mov QWORD [rsp+0+8], 12
    mov QWORD [rsp+0+16], 12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    mov RAX, 1
; return值存入RAX
    jmp func_end_main
    end_if_6:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_newLexer
    mov QWORD[rbp-72], RAX
; 设置变量lex
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newParser
    mov QWORD[rbp-80], RAX
; 设置变量p




    for_1: ; for循环开始
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_next
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz for_1_end
    for_1_body:


    for_1_continue:


    jmp for_1; for循环
    for_1_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_PrintAst
    sub rsp, 32; register args buffer
    push str_7
    push 6
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+32]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call std_strings_itoa
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    mov RAX, 0
; return值存入RAX
    jmp func_end_main
    func_end_main:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_syscall progbits alloc exec nowrite align=16
global std_syscall_syscall
; ==============================
; Function: std_syscall_syscall
std_syscall_syscall:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov QWORD [rbp-72], RCX; 保存参数3到栈
    mov RAX, QWORD[rbp-48]
    mov RDI, QWORD[rbp-56]
    mov RSI, QWORD[rbp-64]
    mov RDX, QWORD[rbp-72]
    syscall
    func_end_std_syscall_syscall:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_syscall64 progbits alloc exec nowrite align=16
global std_syscall_syscall64
; ==============================
; Function: std_syscall_syscall64
std_syscall_syscall64:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov QWORD [rbp-72], RCX; 保存参数3到栈
    mov QWORD [rbp-80], R8; 保存参数4到栈
    mov QWORD [rbp-88], R9; 保存参数5到栈
    mov RAX, QWORD[rbp-48]
    mov RDI, QWORD[rbp-56]
    mov RSI, QWORD[rbp-64]
    mov RDX, QWORD[rbp-72]
    mov R10, QWORD[rbp-80]
    mov R8, QWORD[rbp-88]
    syscall
    func_end_std_syscall_syscall64:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_exit progbits alloc exec nowrite align=16
global std_syscall_exit
; ==============================
; Function: std_syscall_exit
std_syscall_exit:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov DWORD [rbp-48], EDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], 60
; 参数0
    mov EAX, DWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov QWORD [rsp+24], 0
; 参数3
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_syscall
    func_end_std_syscall_exit:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_brk progbits alloc exec nowrite align=16
global std_syscall_brk
; ==============================
; Function: std_syscall_brk
std_syscall_brk:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 48; register args buffer
    mov QWORD [rsp+0], 12
; 参数0
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov QWORD [rsp+24], 0
; 参数3
    mov QWORD [rsp+32], 0
; 参数4
    mov QWORD [rsp+40], 0
; 参数5
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    mov R8, QWORD [rsp+32]; 装载参数4
    mov R9, QWORD [rsp+40]; 装载参数5
    add rsp, 48; 释放寄存器参数 buffer
    call std_syscall_syscall64
; return值存入RAX
    jmp func_end_std_syscall_brk
    func_end_std_syscall_brk:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_write progbits alloc exec nowrite align=16
global std_syscall_write
; ==============================
; Function: std_syscall_write
std_syscall_write:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov DWORD [rbp-48], EDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    sub rsp, 48; register args buffer
    mov QWORD [rsp+0], 1
; 参数0
    mov EBX, DWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RBX, QWORD[rbp-56]
    mov QWORD [rsp+16], RBX
; 参数2
    mov RBX, QWORD[rbp-64]
    mov QWORD [rsp+24], RBX
; 参数3
    mov QWORD [rsp+32], 0
; 参数4
    mov QWORD [rsp+40], 0
; 参数5
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    mov R8, QWORD [rsp+32]; 装载参数4
    mov R9, QWORD [rsp+40]; 装载参数5
    add rsp, 48; 释放寄存器参数 buffer
    call std_syscall_syscall64
; return值存入RAX
    jmp func_end_std_syscall_write
    func_end_std_syscall_write:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_read progbits alloc exec nowrite align=16
global std_syscall_read
; ==============================
; Function: std_syscall_read
std_syscall_read:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov DWORD [rbp-48], EDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    sub rsp, 48; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov EBX, DWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RBX, QWORD[rbp-56]
    mov QWORD [rsp+16], RBX
; 参数2
    mov RBX, QWORD[rbp-64]
    mov QWORD [rsp+24], RBX
; 参数3
    mov QWORD [rsp+32], 0
; 参数4
    mov QWORD [rsp+40], 0
; 参数5
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    mov R8, QWORD [rsp+32]; 装载参数4
    mov R9, QWORD [rsp+40]; 装载参数5
    add rsp, 48; 释放寄存器参数 buffer
    call std_syscall_syscall64
; return值存入RAX
    jmp func_end_std_syscall_read
    func_end_std_syscall_read:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_open progbits alloc exec nowrite align=16
global std_syscall_open
; ==============================
; Function: std_syscall_open
std_syscall_open:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov DWORD [rbp-56], ESI; 保存参数1到栈
    mov DWORD [rbp-64], EDX; 保存参数2到栈
    sub rsp, 48; register args buffer
    mov QWORD [rsp+0], 2
; 参数0
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov EBX, DWORD[rbp-56]
    mov QWORD [rsp+16], RBX
; 参数2
    mov EBX, DWORD[rbp-64]
    mov QWORD [rsp+24], RBX
; 参数3
    mov QWORD [rsp+32], 0
; 参数4
    mov QWORD [rsp+40], 0
; 参数5
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    mov R8, QWORD [rsp+32]; 装载参数4
    mov R9, QWORD [rsp+40]; 装载参数5
    add rsp, 48; 释放寄存器参数 buffer
    call std_syscall_syscall64
; return值存入RAX
    jmp func_end_std_syscall_open
    func_end_std_syscall_open:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_syscall_close progbits alloc exec nowrite align=16
global std_syscall_close
; ==============================
; Function: std_syscall_close
std_syscall_close:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov DWORD [rbp-48], EDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], 3
; 参数0
    mov EBX, DWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov QWORD [rsp+24], 0
; 参数3
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_syscall
; return值存入RAX
    jmp func_end_std_syscall_close
    func_end_std_syscall_close:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_debug_writeStderr progbits alloc exec nowrite align=16
global std_debug_writeStderr
; ==============================
; Function: std_debug_writeStderr
std_debug_writeStderr:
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
; 设置变量sv
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    cmp RAX, 0
    je if_7
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
; left operand
    cmp RAX, 0
    je if_7
    jne end_if_7
    if_7:
    jmp func_end_std_debug_writeStderr
    end_if_7:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], 1
; 参数0
    mov QWORD [rsp+8], 2
; 参数1
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+24], RAX
; 参数3
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_syscall
    func_end_std_debug_writeStderr:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_debug_printStack progbits alloc exec nowrite align=16
global std_debug_printStack
; ==============================
; Function: std_debug_printStack
std_debug_printStack:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov RDI, RBP
    call _debug_print_stack
    func_end_std_debug_printStack:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_debug_panic progbits alloc exec nowrite align=16
global std_debug_panic
; ==============================
; Function: std_debug_panic
std_debug_panic:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_8
    mov QWORD [rsp+0+8], 7
    mov QWORD [rsp+0+16], 7
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_debug_writeStderr
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_debug_writeStderr
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_9
    mov QWORD [rsp+0+8], 1
    mov QWORD [rsp+0+16], 1
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_debug_writeStderr
    call std_debug_printStack
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 1
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_exit
    func_end_std_debug_panic:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_builtin_panic progbits alloc exec nowrite align=16
global std_builtin_panic
; ==============================
; Function: std_builtin_panic
std_builtin_panic:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_debug_panic
    func_end_std_builtin_panic:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_console_print1_string progbits alloc exec nowrite align=16
global std_console_print1_string
; ==============================
; Function: std_console_print1_string
std_console_print1_string:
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
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_toCstring
    mov QWORD[rbp-72], RAX
; 设置变量cstr
    sub rsp, 32; register args buffer
    mov EAX, DWORD[rel __global_std_console_STDOUT]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
; 参数1
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_write
    mov DWORD[rbp-76], EAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov EAX, DWORD[rbp-76]
; return值存入RAX
    jmp func_end_std_console_print1_string
    func_end_std_console_print1_string:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_console_println1_string progbits alloc exec nowrite align=16
global std_console_println1_string
; ==============================
; Function: std_console_println1_string
std_console_println1_string:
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
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_print1_string
    mov DWORD[rbp-68], EAX
; 设置变量n
    mov EAX, DWORD[rbp-68]
    mov RBX, RAX
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_9
    mov QWORD [rsp+0+8], 1
    mov QWORD [rsp+0+16], 1
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_print1_string
    mov DWORD[rbp-68], EBX
    add DWORD[rbp-68], EAX
; 设置变量n
    mov EAX, DWORD[rbp-68]
; return值存入RAX
    jmp func_end_std_console_println1_string
    func_end_std_console_println1_string:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_isSpaceByte progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_isSpaceByte
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_isSpaceByte
_home_gx_Desktop_tiny_selfhost_errors_isSpaceByte:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov BYTE [rbp-48], DIL; 保存参数0到栈
    movzx RAX, BYTE[rbp-48]
    mov RBX, 32
    cmp RAX, RBX
    sete al
    movzx RAX, al
    movzx RBX, BYTE[rbp-48]
    mov RCX, 9
    cmp RBX, RCX
    sete bl
    movzx RBX, bl
    or RAX, RBX
    movzx RBX, BYTE[rbp-48]
    mov RCX, 13
    cmp RBX, RCX
    sete bl
    movzx RBX, bl
    or RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_isSpaceByte
    func_end__home_gx_Desktop_tiny_selfhost_errors_isSpaceByte:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_subStr progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_subStr
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_subStr
_home_gx_Desktop_tiny_selfhost_errors_subStr:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-136], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-72], RCX; 保存参数1到栈
    mov QWORD [rbp-80], R8; 保存参数2到栈
    mov QWORD [rbp-104], 0
    mov QWORD [rbp-104+8], 0
    mov QWORD [rbp-104+16], 0
; 设置变量out
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-112], RAX
; 设置变量i
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-120], RAX
; 设置变量l
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-120]
; right operand
    cmp R12, RCX
    jle end_if_8
    if_8:
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-80], RAX
; 设置变量end
    end_if_8:




    for_2: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_2_end
    for_2_body:


    mov RAX, QWORD [rbp-104]
    push RAX
    mov RAX, QWORD [rbp-104+8]
    push RAX
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-112]
    test RBX, RBX
    jge idx_norm_ok_3d06afe67770
    add RBX, QWORD [rbp-64+8]
    idx_norm_ok_3d06afe67770:
    test RBX, RBX
    js idx_oob_3d06afe67b30
    cmp QWORD [rbp-64+8], RBX
    jg idx_ok_3d06afe67b30
    idx_oob_3d06afe67b30:
    push RBX
    call _panic_index_oob
    idx_ok_3d06afe67b30:
    mov RCX, QWORD [rbp-64]
    imul RBX, 1
    add RCX, RBX
    movzx RAX, BYTE [RCX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_fromByte
    push QWORD [RBP-160]
    push QWORD [RBP-160+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rbp-104], RAX
    mov QWORD [rbp-104+8], R9
    mov QWORD [rbp-104+16], R12
; 设置变量out
    mov RAX, QWORD[rbp-112]
    mov RBX, 1
    mov QWORD[rbp-112], RAX
    add QWORD[rbp-112], RBX
; 设置变量i
    for_2_continue:


    jmp for_2; for循环
    for_2_end: ; for循环结束
    mov RAX, QWORD [rbp-104]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [rbp-104+8]
    mov QWORD [rbp-160+8], RAX
    mov RAX, QWORD [rbp-104+16]
    mov QWORD [rbp-160+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_subStr
    func_end__home_gx_Desktop_tiny_selfhost_errors_subStr:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces
_home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-104], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-72], RAX
; 设置变量l
    mov QWORD[rbp-80], 0
; 设置变量i




    for_3: ; for循环开始
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_3_end
    for_3_body:


    mov RAX, QWORD[rbp-80]
    test RAX, RAX
    jge idx_norm_ok_3d06af5f03c0
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06af5f03c0:
    test RAX, RAX
    js idx_oob_3d06af5f04b0
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06af5f04b0
    idx_oob_3d06af5f04b0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06af5f04b0:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov BYTE[rbp-81], al
; 设置变量b
    sub rsp, 16; register args buffer
    movzx RBX, BYTE[rbp-81]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_isSpaceByte
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_9
    if_9:
    jmp for_3_end
    end_if_9:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量i
    for_3_continue:


    jmp for_3; for循环
    for_3_end: ; for循环结束
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-89], RAX
; 设置变量j




    for_4: ; for循环开始
    mov RAX, QWORD[rbp-89]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jle for_4_end
    for_4_body:


    mov RAX, QWORD[rbp-89]
    mov RBX, 1
    sub RAX, RBX
    test RAX, RAX
    jge idx_norm_ok_3d06af5f12c0
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06af5f12c0:
    test RAX, RAX
    js idx_oob_3d06af5f14a0
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06af5f14a0
    idx_oob_3d06af5f14a0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06af5f14a0:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov BYTE[rbp-90], al
; 设置变量b2
    sub rsp, 16; register args buffer
    movzx RBX, BYTE[rbp-90]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_isSpaceByte
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_10
    if_10:
    jmp for_4_end
    end_if_10:
    mov RAX, QWORD[rbp-89]
    mov RBX, 1
    mov QWORD[rbp-89], RAX
    sub QWORD[rbp-89], RBX
; 设置变量j
    for_4_continue:


    jmp for_4; for循环
    for_4_end: ; for循环结束
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+24], RAX
; 参数1
    mov RAX, QWORD[rbp-89]
    mov QWORD [rsp+32], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_subStr
    mov RAX, QWORD [RBP-128]
    mov QWORD [rbp-128+0], RAX
    mov RAX, QWORD [RBP-128+8]
    mov RAX, QWORD [RBP-128+16]
; return值存入返回槽
    mov R10, QWORD [rbp-104]; 恢复返回槽地址
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-120]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces
    func_end__home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_lookupInText progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_lookupInText
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_lookupInText
_home_gx_Desktop_tiny_selfhost_errors_lookupInText:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 216; 分配局部变量空间(216字节, 含对齐)
    mov QWORD [rbp-184], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-96], RAX
; 设置变量n
    mov QWORD[rbp-104], 0
; 设置变量i




    for_5: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge for_5_end
    for_5_body:


    mov RAX, QWORD[rbp-104]
    mov QWORD[rbp-112], RAX
; 设置变量lineStart




    for_6: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge for_6_end
    for_6_body:


    mov RAX, QWORD[rbp-104]
    test RAX, RAX
    jge idx_norm_ok_3d06af91c2d0
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06af91c2d0:
    test RAX, RAX
    js idx_oob_3d06af91c3c0
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06af91c3c0
    idx_oob_3d06af91c3c0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06af91c3c0:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov BYTE[rbp-113], al
; 设置变量b
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 10
    jne end_if_11
    if_11:
    jmp for_6_end
    end_if_11:
    mov RAX, QWORD[rbp-104]
    mov RBX, 1
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量i
    for_6_continue:


    jmp for_6; for循环
    for_6_end: ; for循环结束
    mov RAX, QWORD[rbp-104]
    mov QWORD[rbp-121], RAX
; 设置变量lineEnd
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_12
    if_12:
    mov RAX, QWORD[rbp-104]
    mov RBX, 1
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量i
    end_if_12:
    mov RAX, QWORD[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-112]
; right operand
    cmp R12, RCX
    jle end_if_13
    if_13:
    mov RAX, QWORD[rbp-121]
    mov RBX, 1
    sub RAX, RBX
    test RAX, RAX
    jge idx_norm_ok_3d06af91d770
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06af91d770:
    test RAX, RAX
    js idx_oob_3d06af91d950
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06af91d950
    idx_oob_3d06af91d950:
    push RAX
    call _panic_index_oob
    idx_ok_3d06af91d950:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov BYTE[rbp-122], al
; 设置变量last
    movzx RAX, BYTE[rbp-122]
; left operand
    cmp RAX, 13
    jne end_if_14
    if_14:
    mov RAX, QWORD[rbp-121]
    mov RBX, 1
    mov QWORD[rbp-121], RAX
    sub QWORD[rbp-121], RBX
; 设置变量lineEnd
    end_if_14:
    end_if_13:
    mov RAX, QWORD[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-112]
; right operand
    cmp R12, RCX
    jg end_if_15
    if_15:
    jmp for_5_continue
    end_if_15:
    mov RAX, QWORD[rbp-112]
    test RAX, RAX
    jge idx_norm_ok_3d06af91e690
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06af91e690:
    test RAX, RAX
    js idx_oob_3d06af91e780
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06af91e780
    idx_oob_3d06af91e780:
    push RAX
    call _panic_index_oob
    idx_ok_3d06af91e780:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov BYTE[rbp-123], al
; 设置变量first
    movzx RAX, BYTE[rbp-123]
; left operand
    cmp RAX, 35
    jne end_if_16
    if_16:
    jmp for_5_continue
    end_if_16:
    mov QWORD[rbp-131], -1
; 设置变量eq
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-139], RBX
; 设置变量k




    for_7: ; for循环开始
    mov RAX, QWORD[rbp-139]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-121]
; right operand
    cmp R12, RCX
    jge for_7_end
    for_7_body:


    mov RAX, QWORD[rbp-139]
    test RAX, RAX
    jge idx_norm_ok_3d06af91f3b0
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06af91f3b0:
    test RAX, RAX
    js idx_oob_3d06af91f4a0
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06af91f4a0
    idx_oob_3d06af91f4a0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06af91f4a0:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
; left operand
    cmp RAX, 61
    jne end_if_17
    if_17:
    mov RBX, QWORD[rbp-139]
    mov QWORD[rbp-131], RBX
; 设置变量eq
    jmp for_7_end
    end_if_17:
    mov RAX, QWORD[rbp-139]
    mov RBX, 1
    mov QWORD[rbp-139], RAX
    add QWORD[rbp-139], RBX
; 设置变量k
    for_7_continue:


    jmp for_7; for循环
    for_7_end: ; for循环结束
    mov RAX, QWORD[rbp-131]
; left operand
    cmp RAX, 0
    jge end_if_18
    if_18:
    jmp for_5_continue
    end_if_18:
    sub rsp, 32; register args buffer
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+24], RAX
; 参数1
    mov RAX, QWORD[rbp-131]
    mov QWORD [rsp+32], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-208]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_subStr
    mov RAX, QWORD [RBP-208]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-208+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-208+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-208]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces
    mov RAX, QWORD [RBP-208]
    mov QWORD [rbp-163+0], RAX
    mov RAX, QWORD [RBP-208+8]
    mov QWORD [rbp-163+8], RAX
    mov RAX, QWORD [RBP-208+16]
    mov QWORD [rbp-163+16], RAX
; 设置变量key
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-163]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-163+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-163+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_19
    if_19:
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD[rbp-131]
    mov RBX, 1
    mov QWORD [rsp+24], RAX
    add QWORD [rsp+24], RBX
; 参数1
    mov RAX, QWORD[rbp-121]
    mov QWORD [rsp+32], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-208]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_subStr
    mov RAX, QWORD [RBP-208]
    mov QWORD [rbp-208+0], RAX
    mov RAX, QWORD [RBP-208+8]
    mov RAX, QWORD [RBP-208+16]
; return值存入返回槽
    mov R10, QWORD [rbp-184]; 恢复返回槽地址
    mov RAX, QWORD [rbp-208]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-200]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-192]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_lookupInText
    end_if_19:
    for_5_continue:


    jmp for_5; for循环
    for_5_end: ; for循环结束
    mov QWORD QWORD[rbp-208], 0
    mov QWORD [rbp-208+8], 0
    mov QWORD [rbp-208+16], 0
; return值存入返回槽
    mov R10, QWORD [rbp-184]; 恢复返回槽地址
    mov RAX, QWORD [rbp-208]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-200]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-192]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_lookupInText
    func_end__home_gx_Desktop_tiny_selfhost_errors_lookupInText:
    add rsp, 216; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_Catalog_message progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_Catalog_message
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_Catalog_message
_home_gx_Desktop_tiny_selfhost_errors_Catalog_message:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-136], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_lookupInText
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [rbp-96+16], RAX
; 设置变量m
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-96]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-96+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-96+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    jle end_if_20
    if_20:
    mov RAX, QWORD [rbp-96]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [rbp-96+8]
    mov QWORD [rbp-160+8], RAX
    mov RAX, QWORD [rbp-96+16]
    mov QWORD [rbp-160+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_Catalog_message
    end_if_20:
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_10
    mov QWORD [rsp+24+8], 7
    mov QWORD [rsp+24+16], 7
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_lookupInText
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-120+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [rbp-120+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [rbp-120+16], RAX
; 设置变量u
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-120]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-120+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-120+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    jle end_if_21
    if_21:
    mov RAX, QWORD [rbp-120]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [rbp-120+8]
    mov QWORD [rbp-160+8], RAX
    mov RAX, QWORD [rbp-120+16]
    mov QWORD [rbp-160+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_Catalog_message
    end_if_21:
    mov RAX, QWORD [rbp-72]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rbp-160+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rbp-160+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_Catalog_message
    func_end__home_gx_Desktop_tiny_selfhost_errors_Catalog_message:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
_home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_ZH]
; right operand
    cmp R12, RCX
    jne end_if_22
    if_22:
    mov QWORD QWORD[rbp-80], str_11
    mov QWORD [rbp-80+8], 12
    mov QWORD [rbp-80+16], 12
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
    end_if_22:
    mov QWORD QWORD[rbp-80], str_12
    mov QWORD [rbp-80+8], 13
    mov QWORD [rbp-80+16], 13
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
    func_end__home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
_home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-88], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    mov QWORD [rbp-80], R8; 保存参数2到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_23
    if_23:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
    mov RAX, QWORD [RBP-112]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [RBP-112+8]
    mov RAX, QWORD [RBP-112+16]
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
    end_if_23:
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    movzx RAX, BYTE [RBX+48]
    cmp RAX, 0
    sete al
    movzx RAX, al
; ||-chain leaf
    test RAX, RAX
    jnz if_24
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    je if_24
    jne end_if_24
    if_24:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
    mov RAX, QWORD [RBP-112]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [RBP-112+8]
    mov RAX, QWORD [RBP-112+16]
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
    end_if_24:
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_Catalog_message
    mov RAX, QWORD [RBP-112]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [RBP-112+8]
    mov RAX, QWORD [RBP-112+16]
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
    func_end__home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_makeDiag progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_makeDiag
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_makeDiag
_home_gx_Desktop_tiny_selfhost_errors_makeDiag:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov RAX, [rbp+16]; 保存栈参数2槽0到栈
    mov [rbp-96], RAX
    mov RAX, [rbp+24]; 保存栈参数2槽1到栈
    mov [rbp-88], RAX
    mov RAX, [rbp+32]; 保存栈参数2槽2到栈
    mov [rbp-80], RAX
    mov RAX, [rbp+40]; 保存栈参数3槽0到栈
    mov [rbp-104], RAX
    mov RAX, [rbp+48]; 保存栈参数4槽0到栈
    mov [rbp-112], RAX
    mov RAX, [rbp+56]; 保存栈参数5槽0到栈
    mov [rbp-120], RAX
    mov RAX, [rbp+64]; 保存栈参数6槽0到栈
    mov [rbp-144], RAX
    mov RAX, [rbp+72]; 保存栈参数6槽1到栈
    mov [rbp-136], RAX
    mov RAX, [rbp+80]; 保存栈参数6槽2到栈
    mov [rbp-128], RAX
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    mov RDI, 120
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-152], RBX
; 设置变量d
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-48]
    mov QWORD[RBX], RAX
; 设置变量d.Level
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-72]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量d.Code
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-96]
    mov QWORD [RBX+48+0], RAX
    mov RAX, QWORD [rbp-96+8]
    mov QWORD [RBX+48+8], RAX
    mov RAX, QWORD [rbp-96+16]
    mov QWORD [RBX+48+16], RAX
; 设置变量d.File
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+72], RAX
; 设置变量d.Line
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-112]
    mov QWORD[RBX+80], RAX
; 设置变量d.Col
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-120]
    mov QWORD[RBX+88], RAX
; 设置变量d.Offset
    mov RBX, QWORD [RBP-152]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-144]
    mov QWORD [RBX+96+0], RAX
    mov RAX, QWORD [rbp-144+8]
    mov QWORD [RBX+96+8], RAX
    mov RAX, QWORD [rbp-144+16]
    mov QWORD [RBX+96+16], RAX
; 设置变量d.Message
    mov RAX, QWORD[rbp-152]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_makeDiag
    func_end__home_gx_Desktop_tiny_selfhost_errors_makeDiag:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_byCode progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_byCode
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_byCode
_home_gx_Desktop_tiny_selfhost_errors_byCode:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 232; 分配局部变量空间(232字节, 含对齐)
    mov RAX, [rbp+16]; 保存栈参数2槽0到栈
    mov [rbp-96], RAX
    mov RAX, [rbp+24]; 保存栈参数2槽1到栈
    mov [rbp-88], RAX
    mov RAX, [rbp+32]; 保存栈参数2槽2到栈
    mov [rbp-80], RAX
    mov RAX, [rbp+40]; 保存栈参数3槽0到栈
    mov [rbp-104], RAX
    mov RAX, [rbp+48]; 保存栈参数4槽0到栈
    mov [rbp-112], RAX
    mov RAX, [rbp+56]; 保存栈参数5槽0到栈
    mov [rbp-120], RAX
    mov RAX, [rbp+64]; 保存栈参数6槽0到栈
    mov [rbp-128], RAX
    mov RAX, [rbp+72]; 保存栈参数7槽0到栈
    mov [rbp-136], RAX
    mov RAX, [rbp+80]; 保存栈参数8槽0到栈
    mov [rbp-160], RAX
    mov RAX, [rbp+88]; 保存栈参数8槽1到栈
    mov [rbp-152], RAX
    mov RAX, [rbp+96]; 保存栈参数8槽2到栈
    mov [rbp-144], RAX
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+32], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-224]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
    mov RAX, QWORD [RBP-224]
    mov QWORD [rbp-184+0], RAX
    mov RAX, QWORD [RBP-224+8]
    mov QWORD [rbp-184+8], RAX
    mov RAX, QWORD [RBP-224+16]
    mov QWORD [rbp-184+16], RAX
; 设置变量m
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-160]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-160+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-160+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    jle end_if_25
    if_25:
    mov RBX, QWORD [rbp-184]
    push RBX
    mov RBX, QWORD [rbp-184+8]
    push RBX
    push str_13
    push 2
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-224], RAX
    mov QWORD [RBP-224+8], R9
    mov QWORD [RBP-224+16], R12
    push QWORD [RBP-224]
    push QWORD [RBP-224+8]
    mov RAX, QWORD [rbp-160]
    push RAX
    mov RAX, QWORD [rbp-160+8]
    push RAX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rbp-184], RAX
    mov QWORD [rbp-184+8], R9
    mov QWORD [rbp-184+16], R12
; 设置变量m
    end_if_25:
    sub rsp, 8; align stack for stack args
    push QWORD [rbp-184+16]
    push QWORD [rbp-184+8]
    push QWORD [rbp-184+0]
; 参数6
    push QWORD[rbp-120]
; 参数5
    push QWORD[rbp-112]
; 参数4
    push QWORD[rbp-104]
; 参数3
    push QWORD [rbp-96+16]
    push QWORD [rbp-96+8]
    push QWORD [rbp-96+0]
; 参数2
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_makeDiag
    add rsp, 80; clean stack args
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_byCode
    func_end__home_gx_Desktop_tiny_selfhost_errors_byCode:
    add rsp, 232; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_Reporter_add progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_Reporter_add
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_Reporter_add
_home_gx_Desktop_tiny_selfhost_errors_Reporter_add:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Diag
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_ERROR]
; right operand
    cmp R12, RCX
    je if_26
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_PANIC]
; right operand
    cmp R12, RCX
    je if_26
    jne end_if_26
    if_26:
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+48], 1
; 设置变量self.HasError
    end_if_26:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_PANIC]
; right operand
    cmp R12, RCX
    jne end_if_27
    if_27:
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+49], 1
; 设置变量self.HasPanic
    end_if_27:
    func_end__home_gx_Desktop_tiny_selfhost_errors_Reporter_add:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_kwTable progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_kwTable
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_kwTable
_home_gx_Desktop_tiny_selfhost_lexer_kwTable:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    movzx RAX, BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwReady]
; condition
    test RAX, RAX
    jz end_if_28
    if_28:
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList+16]
    mov QWORD [rbp-80+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_kwTable
    end_if_28:
    mov RDI, 720
    call std_memory_malloc
    mov R12, RAX; list buffer
    mov QWORD [R12+0], str_14
    mov QWORD [R12+8], 5
    mov QWORD [R12+16], 5
    mov QWORD [R12+24], str_15
    mov QWORD [R12+32], 5
    mov QWORD [R12+40], 5
    mov QWORD [R12+48], str_16
    mov QWORD [R12+56], 4
    mov QWORD [R12+64], 4
    mov QWORD [R12+72], str_17
    mov QWORD [R12+80], 5
    mov QWORD [R12+88], 5
    mov QWORD [R12+96], str_18
    mov QWORD [R12+104], 8
    mov QWORD [R12+112], 8
    mov QWORD [R12+120], str_19
    mov QWORD [R12+128], 7
    mov QWORD [R12+136], 7
    mov QWORD [R12+144], str_20
    mov QWORD [R12+152], 5
    mov QWORD [R12+160], 5
    mov QWORD [R12+168], str_21
    mov QWORD [R12+176], 4
    mov QWORD [R12+184], 4
    mov QWORD [R12+192], str_22
    mov QWORD [R12+200], 4
    mov QWORD [R12+208], 4
    mov QWORD [R12+216], str_23
    mov QWORD [R12+224], 6
    mov QWORD [R12+232], 6
    mov QWORD [R12+240], str_24
    mov QWORD [R12+248], 11
    mov QWORD [R12+256], 11
    mov QWORD [R12+264], str_25
    mov QWORD [R12+272], 5
    mov QWORD [R12+280], 5
    mov QWORD [R12+288], str_26
    mov QWORD [R12+296], 7
    mov QWORD [R12+304], 7
    mov QWORD [R12+312], str_27
    mov QWORD [R12+320], 2
    mov QWORD [R12+328], 2
    mov QWORD [R12+336], str_28
    mov QWORD [R12+344], 3
    mov QWORD [R12+352], 3
    mov QWORD [R12+360], str_29
    mov QWORD [R12+368], 2
    mov QWORD [R12+376], 2
    mov QWORD [R12+384], str_30
    mov QWORD [R12+392], 6
    mov QWORD [R12+400], 6
    mov QWORD [R12+408], str_31
    mov QWORD [R12+416], 9
    mov QWORD [R12+424], 9
    mov QWORD [R12+432], str_32
    mov QWORD [R12+440], 3
    mov QWORD [R12+448], 3
    mov QWORD [R12+456], str_33
    mov QWORD [R12+464], 3
    mov QWORD [R12+472], 3
    mov QWORD [R12+480], str_34
    mov QWORD [R12+488], 5
    mov QWORD [R12+496], 5
    mov QWORD [R12+504], str_35
    mov QWORD [R12+512], 3
    mov QWORD [R12+520], 3
    mov QWORD [R12+528], str_36
    mov QWORD [R12+536], 6
    mov QWORD [R12+544], 6
    mov QWORD [R12+552], str_37
    mov QWORD [R12+560], 6
    mov QWORD [R12+568], 6
    mov QWORD [R12+576], str_38
    mov QWORD [R12+584], 6
    mov QWORD [R12+592], 6
    mov QWORD [R12+600], str_39
    mov QWORD [R12+608], 4
    mov QWORD [R12+616], 4
    mov QWORD [R12+624], str_40
    mov QWORD [R12+632], 3
    mov QWORD [R12+640], 3
    mov QWORD [R12+648], str_41
    mov QWORD [R12+656], 4
    mov QWORD [R12+664], 4
    mov QWORD [R12+672], str_42
    mov QWORD [R12+680], 3
    mov QWORD [R12+688], 3
    mov QWORD [R12+696], str_43
    mov QWORD [R12+704], 5
    mov QWORD [R12+712], 5
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList], R12
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList+8], 30
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList+16], 30
; 设置变量gKwList
    mov BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwReady], 1
; 设置变量gKwReady
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gKwList+16]
    mov QWORD [rbp-80+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_kwTable
    func_end__home_gx_Desktop_tiny_selfhost_lexer_kwTable:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_delimTable progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_delimTable
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_delimTable
_home_gx_Desktop_tiny_selfhost_lexer_delimTable:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-72], R10; 保存返回槽地址
    movzx RAX, BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimReady]
; condition
    test RAX, RAX
    jz end_if_29
    if_29:
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+16]
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_delimTable
    end_if_29:
    mov RDI, 1392
    call std_memory_malloc
    mov R12, RAX; list buffer
    mov QWORD [R12+0], str_44
    mov QWORD [R12+8], 1
    mov QWORD [R12+16], 1
    mov QWORD [R12+24], str_9
    mov QWORD [R12+32], 1
    mov QWORD [R12+40], 1
    mov QWORD [R12+48], str_45
    mov QWORD [R12+56], 1
    mov QWORD [R12+64], 1
    mov QWORD [R12+72], str_46
    mov QWORD [R12+80], 1
    mov QWORD [R12+88], 1
    mov QWORD [R12+96], str_47
    mov QWORD [R12+104], 1
    mov QWORD [R12+112], 1
    mov QWORD [R12+120], str_48
    mov QWORD [R12+128], 2
    mov QWORD [R12+136], 2
    mov QWORD [R12+144], str_49
    mov QWORD [R12+152], 1
    mov QWORD [R12+160], 1
    mov QWORD [R12+168], str_50
    mov QWORD [R12+176], 1
    mov QWORD [R12+184], 1
    mov QWORD [R12+192], str_51
    mov QWORD [R12+200], 2
    mov QWORD [R12+208], 2
    mov QWORD [R12+216], str_52
    mov QWORD [R12+224], 1
    mov QWORD [R12+232], 1
    mov QWORD [R12+240], str_53
    mov QWORD [R12+248], 2
    mov QWORD [R12+256], 2
    mov QWORD [R12+264], str_54
    mov QWORD [R12+272], 2
    mov QWORD [R12+280], 2
    mov QWORD [R12+288], str_55
    mov QWORD [R12+296], 1
    mov QWORD [R12+304], 1
    mov QWORD [R12+312], str_56
    mov QWORD [R12+320], 1
    mov QWORD [R12+328], 1
    mov QWORD [R12+336], str_57
    mov QWORD [R12+344], 1
    mov QWORD [R12+352], 1
    mov QWORD [R12+360], str_58
    mov QWORD [R12+368], 1
    mov QWORD [R12+376], 1
    mov QWORD [R12+384], str_59
    mov QWORD [R12+392], 2
    mov QWORD [R12+400], 2
    mov QWORD [R12+408], str_60
    mov QWORD [R12+416], 1
    mov QWORD [R12+424], 1
    mov QWORD [R12+432], str_61
    mov QWORD [R12+440], 2
    mov QWORD [R12+448], 2
    mov QWORD [R12+456], str_62
    mov QWORD [R12+464], 2
    mov QWORD [R12+472], 2
    mov QWORD [R12+480], str_63
    mov QWORD [R12+488], 1
    mov QWORD [R12+496], 1
    mov QWORD [R12+504], str_64
    mov QWORD [R12+512], 1
    mov QWORD [R12+520], 1
    mov QWORD [R12+528], str_65
    mov QWORD [R12+536], 2
    mov QWORD [R12+544], 2
    mov QWORD [R12+552], str_66
    mov QWORD [R12+560], 2
    mov QWORD [R12+568], 2
    mov QWORD [R12+576], str_67
    mov QWORD [R12+584], 2
    mov QWORD [R12+592], 2
    mov QWORD [R12+600], str_68
    mov QWORD [R12+608], 1
    mov QWORD [R12+616], 1
    mov QWORD [R12+624], str_69
    mov QWORD [R12+632], 3
    mov QWORD [R12+640], 3
    mov QWORD [R12+648], str_70
    mov QWORD [R12+656], 1
    mov QWORD [R12+664], 1
    mov QWORD [R12+672], str_71
    mov QWORD [R12+680], 2
    mov QWORD [R12+688], 2
    mov QWORD [R12+696], str_72
    mov QWORD [R12+704], 2
    mov QWORD [R12+712], 2
    mov QWORD [R12+720], str_73
    mov QWORD [R12+728], 2
    mov QWORD [R12+736], 2
    mov QWORD [R12+744], str_74
    mov QWORD [R12+752], 1
    mov QWORD [R12+760], 1
    mov QWORD [R12+768], str_75
    mov QWORD [R12+776], 2
    mov QWORD [R12+784], 2
    mov QWORD [R12+792], str_76
    mov QWORD [R12+800], 1
    mov QWORD [R12+808], 1
    mov QWORD [R12+816], str_77
    mov QWORD [R12+824], 1
    mov QWORD [R12+832], 1
    mov QWORD [R12+840], str_78
    mov QWORD [R12+848], 2
    mov QWORD [R12+856], 2
    mov QWORD [R12+864], str_79
    mov QWORD [R12+872], 3
    mov QWORD [R12+880], 3
    mov QWORD [R12+888], str_80
    mov QWORD [R12+896], 2
    mov QWORD [R12+904], 2
    mov QWORD [R12+912], str_81
    mov QWORD [R12+920], 1
    mov QWORD [R12+928], 1
    mov QWORD [R12+936], str_82
    mov QWORD [R12+944], 2
    mov QWORD [R12+952], 2
    mov QWORD [R12+960], str_83
    mov QWORD [R12+968], 1
    mov QWORD [R12+976], 1
    mov QWORD [R12+984], str_84
    mov QWORD [R12+992], 2
    mov QWORD [R12+1000], 2
    mov QWORD [R12+1008], str_85
    mov QWORD [R12+1016], 2
    mov QWORD [R12+1024], 2
    mov QWORD [R12+1032], str_86
    mov QWORD [R12+1040], 3
    mov QWORD [R12+1048], 3
    mov QWORD [R12+1056], str_87
    mov QWORD [R12+1064], 1
    mov QWORD [R12+1072], 1
    mov QWORD [R12+1080], str_88
    mov QWORD [R12+1088], 1
    mov QWORD [R12+1096], 1
    mov QWORD [R12+1104], str_89
    mov QWORD [R12+1112], 1
    mov QWORD [R12+1120], 1
    mov QWORD [R12+1128], str_90
    mov QWORD [R12+1136], 1
    mov QWORD [R12+1144], 1
    mov QWORD [R12+1152], str_91
    mov QWORD [R12+1160], 1
    mov QWORD [R12+1168], 1
    mov QWORD [R12+1176], str_92
    mov QWORD [R12+1184], 1
    mov QWORD [R12+1192], 1
    mov QWORD [R12+1200], str_93
    mov QWORD [R12+1208], 2
    mov QWORD [R12+1216], 2
    mov QWORD [R12+1224], str_94
    mov QWORD [R12+1232], 1
    mov QWORD [R12+1240], 1
    mov QWORD [R12+1248], str_95
    mov QWORD [R12+1256], 1
    mov QWORD [R12+1264], 1
    mov QWORD [R12+1272], str_96
    mov QWORD [R12+1280], 1
    mov QWORD [R12+1288], 1
    mov QWORD [R12+1296], str_97
    mov QWORD [R12+1304], 2
    mov QWORD [R12+1312], 2
    mov QWORD [R12+1320], str_98
    mov QWORD [R12+1328], 2
    mov QWORD [R12+1336], 2
    mov QWORD [R12+1344], str_99
    mov QWORD [R12+1352], 1
    mov QWORD [R12+1360], 1
    mov QWORD [R12+1368], str_100
    mov QWORD [R12+1376], 1
    mov QWORD [R12+1384], 1
    mov QWORD [rbp-64], R12
    mov QWORD [rbp-64+8], 58
    mov QWORD [rbp-64+16], 58
; 设置变量ds
    mov RAX, QWORD [rbp-64]
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+16], RAX
; 设置变量gDelimList
    mov BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimReady], 1
; 设置变量gDelimReady
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_gDelimList+16]
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_delimTable
    func_end__home_gx_Desktop_tiny_selfhost_lexer_delimTable:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_isKeyword progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_isKeyword
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_isKeyword
_home_gx_Desktop_tiny_selfhost_lexer_isKeyword:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    lea R10, [rbp-160]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_kwTable
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-88+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [rbp-88+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [rbp-88+16], RAX
; 设置变量kwList
    mov QWORD[rbp-96], 0
; 设置变量lo
    mov RAX, QWORD [rbp-88+8]
    mov RBX, 1
    mov QWORD[rbp-104], RAX
    sub QWORD[rbp-104], RBX
; 设置变量hi




    for_8: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jg for_8_end
    for_8_body:


    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-104]
    add RAX, RBX
    mov RBX, 2
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量mid
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-112]
    test RAX, RAX
    jge idx_norm_ok_3d06afce0d20
    add RAX, QWORD [rbp-88+8]
    idx_norm_ok_3d06afce0d20:
    test RAX, RAX
    js idx_oob_3d06afce10e0
    cmp QWORD [rbp-88+8], RAX
    jg idx_ok_3d06afce10e0
    idx_oob_3d06afce10e0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afce10e0:
    mov RBX, QWORD [rbp-88]
    imul RAX, 24
    add RBX, RAX
    mov RCX, RBX; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_compare
    mov QWORD[rbp-120], RAX
; 设置变量cmp
    mov RAX, QWORD[rbp-120]
; left operand
    cmp RAX, 0
    jne end_if_30
    if_30:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_isKeyword
    end_if_30:
    mov RAX, QWORD[rbp-120]
; left operand
    cmp RAX, 0
    jge else_if_31
    if_31:
    mov RBX, QWORD[rbp-112]
    mov RAX, 1
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量lo
    jmp end_if_31
    else_if_31:
    mov RBX, QWORD[rbp-112]
    mov RAX, 1
    mov QWORD[rbp-104], RBX
    sub QWORD[rbp-104], RAX
; 设置变量hi
    end_if_31:
    for_8_continue:


    jmp for_8; for循环
    for_8_end: ; for循环结束
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_isKeyword
    func_end__home_gx_Desktop_tiny_selfhost_lexer_isKeyword:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_isDelimiter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
_home_gx_Desktop_tiny_selfhost_lexer_isDelimiter:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_delimTable
    mov RAX, QWORD [RBP-144]
    mov QWORD [rbp-88+0], RAX
    mov RAX, QWORD [RBP-144+8]
    mov QWORD [rbp-88+8], RAX
    mov RAX, QWORD [RBP-144+16]
    mov QWORD [rbp-88+16], RAX
; 设置变量delimList
    mov QWORD[rbp-96], 0
; 设置变量i
    mov RAX, QWORD [rbp-88+8]
    mov QWORD[rbp-104], RAX
; 设置变量n




    for_9: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge for_9_end
    for_9_body:


    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    test RAX, RAX
    jge idx_norm_ok_3d06afd4b950
    add RAX, QWORD [rbp-88+8]
    idx_norm_ok_3d06afd4b950:
    test RAX, RAX
    js idx_oob_3d06afd4bd10
    cmp QWORD [rbp-88+8], RAX
    jg idx_ok_3d06afd4bd10
    idx_oob_3d06afd4bd10:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afd4bd10:
    mov RBX, QWORD [rbp-88]
    imul RAX, 24
    add RBX, RAX
    mov RCX, RBX; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_32
    if_32:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
    end_if_32:
    mov RBX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量i
    for_9_continue:


    jmp for_9; for循环
    for_9_end: ; for循环结束
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
    func_end__home_gx_Desktop_tiny_selfhost_lexer_isDelimiter:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer
_home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jg end_if_33
    if_33:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_101
    mov QWORD [rsp+0+8], 13
    mov QWORD [rsp+0+16], 13
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_33:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-56], RBX
; 设置变量r
    mov RAX, QWORD[rbp-48]
    mov R12, RAX
    imul RAX, 8
    add RAX, 7
    and RAX, ~7
    mov RDI, RAX
    call std_memory_malloc
    mov RBX, RAX; list buffer
    mov RAX, 0
    mov RAX, QWORD[rbp-48]
    mov R13, RAX
    imul RAX, 8
    shr RAX, 3
    mov RAX, RAX
    cmp RAX, 0
    je make_1_zero_done
    make_1_zero_loop:
    mov QWORD [RBX+RAX*8 - 8], 0
    sub RAX, 1
    jnz make_1_zero_loop
    make_1_zero_done:
    mov QWORD [rbp-80], RBX
    mov QWORD [rbp-80+8], R13
    mov QWORD [rbp-80+16], R12
; 设置变量arr
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-80]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [RBX+16], RAX
; 设置变量r.buf
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer
    func_end__home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull
_home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    movzx RAX, BYTE [RBX+40]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull
    func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty
_home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX+24]
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+32]
    cmp RBX, RCX
    sete bl
    movzx RBX, bl
    mov RDX, QWORD[rbp+-48]
    movzx RCX, BYTE [RDX+40]
    cmp RCX, 0
    sete cl
    movzx RCX, cl
    mov RAX, RCX
    and RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty
    func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
_home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull
; condition
    test RAX, RAX
    jz end_if_34
    if_34:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    end_if_34:
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+32]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06afd67860
    add RAX, QWORD [RBX+8]
    idx_norm_ok_3d06afd67860:
    test RAX, RAX
    js idxw_oob_3d06afd6e000
    cmp QWORD [RBX+8], RAX
    jg idxw_ok_3d06afd6e000
    idxw_oob_3d06afd6e000:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afd6e000:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    imul RAX, 8
    add RBX, RAX
    mov RAX, [rbp-56]
    mov QWORD [RBX], RAX
; list index assignment
    mov RCX, QWORD[rbp+-48]
    mov RDX, QWORD[rbp+-48]
    mov RAX, QWORD [RDX+32]
    mov RDX, 1
    add RAX, RDX
    mov R12, RAX
    mov RDX, QWORD[rbp+-48]
    mov RAX, QWORD [RDX+8]
    mov QWORD[RCX+32], R12
    push RAX; 保护RAX(左子结果)
    push RAX; 保存除数
    mov rax, QWORD[RCX+32]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[RCX+32], rdx
    pop RAX; 恢复RAX(左子结果)
; 设置变量self.WritePos
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+32]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp+-48]
    mov RCX, QWORD [RCX+24]
; right operand
    cmp R12, RCX
    jne end_if_35
    if_35:
    mov RCX, QWORD[rbp+-48]
    mov BYTE[RCX+40], 1
; 设置变量self.f
    end_if_35:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read
_home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty
; condition
    test RAX, RAX
    jz end_if_36
    if_36:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read
    end_if_36:
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+24]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06afd8ee10
    add RAX, QWORD [RBX+8]
    idx_norm_ok_3d06afd8ee10:
    test RAX, RAX
    js idx_oob_3d06afd8ef00
    cmp QWORD [RBX+8], RAX
    jg idx_ok_3d06afd8ef00
    idx_oob_3d06afd8ef00:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afd8ef00:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    imul RAX, 8
    add RBX, RAX
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-56], RAX
; 设置变量val
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+24]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06afd8f860
    add RAX, QWORD [RBX+8]
    idx_norm_ok_3d06afd8f860:
    test RAX, RAX
    js idxw_oob_3d06afd8fd10
    cmp QWORD [RBX+8], RAX
    jg idxw_ok_3d06afd8fd10
    idxw_oob_3d06afd8fd10:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afd8fd10:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    imul RAX, 8
    add RBX, RAX
    mov RAX, 0
    mov QWORD [RBX], 0
; list index assignment
    mov RCX, QWORD[rbp+-48]
    mov RDX, QWORD[rbp+-48]
    mov RAX, QWORD [RDX+24]
    mov RDX, 1
    add RAX, RDX
    mov R12, RAX
    mov RDX, QWORD[rbp+-48]
    mov RAX, QWORD [RDX+8]
    mov QWORD[RCX+24], R12
    push RAX; 保护RAX(左子结果)
    push RAX; 保存除数
    mov rax, QWORD[RCX+24]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[RCX+24], rdx
    pop RAX; 恢复RAX(左子结果)
; 设置变量self.ReadPos
    mov RCX, QWORD[rbp+-48]
    mov BYTE[RCX+40], 0
; 设置变量self.f
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read
    func_end__home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_newLexer progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_newLexer
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_newLexer
_home_gx_Desktop_tiny_selfhost_lexer_newLexer:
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
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量l
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-64]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [RBX+16], RAX
; 设置变量l.text
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+32], 1
; 设置变量l.Line
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+40], 1
; 设置变量l.Col
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+88], 1
; 设置变量l.pfLine
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+80], 1
; 设置变量l.pfCol
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+24], 0
; 设置变量l.Pos
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+72], 0
; 设置变量l.pfPos
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_PREFETCH_CAP]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer
    mov QWORD[RBX+96], RAX
; 设置变量l.pfCache
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD QWORD[RBX+48], 0
    mov QWORD [RBX+48+8], 0
    mov QWORD [RBX+48+16], 0
; 设置变量l.File
    mov RAX, QWORD[rbp-72]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_newLexer
    func_end__home_gx_Desktop_tiny_selfhost_lexer_newLexer:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_numberBase progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_numberBase
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_numberBase
_home_gx_Desktop_tiny_selfhost_lexer_numberBase:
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
    mov QWORD [rbp-72], RCX; 保存参数1到栈
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    add RAX, RBX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RDI, QWORD [rbp-64]
    mov RSI, QWORD [rbp-64+8]
    mov RDX, QWORD [rbp-64+16]
    call __string_len
    mov RCX, RAX; len/cap 结果
; right operand
    cmp R12, RCX
    jl end_if_37
    if_37:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase
    end_if_37:
    mov RAX, QWORD[rbp-72]
    test RAX, RAX
    jge idx_norm_ok_3d06afc7f0e0
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06afc7f0e0:
    test RAX, RAX
    js idx_oob_3d06afc7f1d0
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06afc7f1d0
    idx_oob_3d06afc7f1d0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afc7f1d0:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 48
    je end_if_38
    if_38:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase
    end_if_38:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    add RAX, RBX
    test RAX, RAX
    jge idx_norm_ok_3d06afc7f860
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06afc7f860:
    test RAX, RAX
    js idx_oob_3d06afc7fa40
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06afc7fa40
    idx_oob_3d06afc7fa40:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afc7fa40:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-73], al
; 设置变量c
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 120
    je if_39
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 88
    je if_39
    jne end_if_39
    if_39:
    mov RAX, 16
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase
    end_if_39:
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 98
    je if_40
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 66
    je if_40
    jne end_if_40
    if_40:
    mov RAX, 2
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase
    end_if_40:
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 111
    je if_41
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 79
    je if_41
    jne end_if_41
    if_41:
    mov RAX, 8
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase
    end_if_41:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase
    func_end__home_gx_Desktop_tiny_selfhost_lexer_numberBase:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 216; 分配局部变量空间(216字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-72+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-72+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-72+16], RAX
; 设置变量text
    mov RDI, QWORD [rbp-72]
    mov RSI, QWORD [rbp-72+8]
    mov RDX, QWORD [rbp-72+16]
    call __string_len
    mov QWORD[rbp-80], RAX
; 设置变量plen




    for_10: ; for循环开始
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_10_end
    for_10_body:


    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_3d06afca7b30
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afca7b30:
    test RAX, RAX
    js idx_oob_3d06afca7c20
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afca7c20
    idx_oob_3d06afca7c20:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afca7c20:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-81], al
; 设置变量c
    movzx RAX, BYTE[rbp-81]
; left operand
    cmp RAX, 32
    je if_42
    movzx RAX, BYTE[rbp-81]
; left operand
    cmp RAX, 9
    je if_42
    jne else_if_42
    if_42:
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov RCX, 1
    mov QWORD[RBX+80], RAX
    add QWORD[RBX+80], RCX
; 设置变量self.pfCol
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov RCX, 1
    mov QWORD[RBX+72], RAX
    add QWORD[RBX+72], RCX
; 设置变量self.pfPos
    jmp end_if_42
    else_if_42:
    jmp for_10_end
    end_if_42:
    for_10_continue:


    jmp for_10; for循环
    for_10_end: ; for循环结束
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jl end_if_43
    if_43:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    mov QWORD [RBX+24], 0
    mov QWORD [RBX+24+8], 0
    mov QWORD [RBX+24+16], 0
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-89], RBX
; 设置变量tok
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-89]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-89]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    end_if_43:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_3d06afca9e00
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afca9e00:
    test RAX, RAX
    js idx_oob_3d06afcac000
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afcac000
    idx_oob_3d06afcac000:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afcac000:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne end_if_44
    if_44:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    mov QWORD [RBX+24], str_9
    mov QWORD [RBX+24+8], 1
    mov QWORD [RBX+24+16], 1
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov RCX, 1
    add RAX, RCX
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov RCX, 1
    add RAX, RCX
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov QWORD [RBX+96], 1
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-97], RBX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov RCX, 1
    mov QWORD[RBX+72], RAX
    add QWORD[RBX+72], RCX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov RCX, 1
    mov QWORD[RBX+88], RAX
    add QWORD[RBX+88], RCX
; 设置变量self.pfLine
    mov RBX, QWORD[rbp+-48]
    mov QWORD[RBX+80], 1
; 设置变量self.pfCol
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-97]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-97]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    end_if_44:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_3d06afcae000
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afcae000:
    test RAX, RAX
    js idx_oob_3d06afcae0f0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afcae0f0
    idx_oob_3d06afcae0f0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afcae0f0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 13
    jne end_if_45
    if_45:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX+72]
    mov RAX, 1
    mov QWORD[rbp-105], RBX
    add QWORD[rbp-105], RAX
; 设置变量endPos
    mov RAX, QWORD[rbp-105]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge end_if_46
    and_mid_3:
    mov RAX, QWORD[rbp-105]
    test RAX, RAX
    jge idx_norm_ok_3d06afcaec30
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afcaec30:
    test RAX, RAX
    js idx_oob_3d06afcaed20
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afcaed20
    idx_oob_3d06afcaed20:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afcaed20:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne end_if_46
    if_46:
    mov RBX, QWORD[rbp-105]
    mov RAX, 1
    mov QWORD[rbp-105], RBX
    add QWORD[rbp-105], RAX
; 设置变量endPos
    end_if_46:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-105]
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RCX, [RSP]
    mov RDX, [RSP+8]
    mov RSI, [RSP+16]
    add RSP, 40
    mov QWORD [RBX+24], RCX
    mov QWORD [RBX+24+8], RDX
    mov QWORD [RBX+24+16], RSI
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-105]
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov RCX, 1
    add RAX, RCX
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov QWORD [RBX+96], 1
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-113], RBX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-105]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov RCX, 1
    mov QWORD[RBX+88], RAX
    add QWORD[RBX+88], RCX
; 设置变量self.pfLine
    mov RBX, QWORD[rbp+-48]
    mov QWORD[RBX+80], 1
; 设置变量self.pfCol
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-113]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    end_if_45:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter
    mov QWORD[rbp-121], RAX
; 设置变量delimiterStart
    mov RAX, QWORD[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBX+72]
; right operand
    cmp R12, RCX
    jne end_if_47
    if_47:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    end_if_47:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_3d06afce3950
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afce3950:
    test RAX, RAX
    js idx_oob_3d06afce3a40
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afce3a40
    idx_oob_3d06afce3a40:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afce3a40:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 48
    jl end_if_48
    and_mid_4:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_3d06afd040f0
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afd040f0:
    test RAX, RAX
    js idx_oob_3d06afd041e0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afd041e0
    idx_oob_3d06afd041e0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afd041e0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 57
    jg end_if_48
    if_48:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    end_if_48:
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
    mov QWORD[rbp-129], RBX
; 设置变量ttype
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-121]
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RBX, [RSP]
    mov RCX, [RSP+8]
    mov RDX, [RSP+16]
    add RSP, 40
    mov QWORD [rbp-153], RBX
    mov QWORD [rbp-153+8], RCX
    mov QWORD [rbp-153+16], RDX
; 设置变量word
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-153]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-153+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-153+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_isKeyword
; condition
    test RAX, RAX
    jz end_if_49
    if_49:
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
    mov QWORD[rbp-129], RAX
; 设置变量ttype
    end_if_49:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-129]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-153]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [rbp-153+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [rbp-153+16]
    mov QWORD [RBX+24+16], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-121]
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-121]
    mov RSI, QWORD[rbp+-48]
    mov RDX, QWORD [RSI+72]
    sub RCX, RDX
    mov RDX, QWORD[rbp+-48]
    mov RAX, QWORD [RDX+80]
    add RAX, RCX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-161], RBX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-121]
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+72]
    sub RAX, RCX
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+80]
    mov QWORD[RBX+80], RCX
    add QWORD[RBX+80], RAX
; 设置变量self.pfCol
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-121]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-161]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-161]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch:
    add rsp, 216; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 280; 分配局部变量空间(280字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-72+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-72+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-72+16], RAX
; 设置变量text
    mov RDI, QWORD [rbp-72]
    mov RSI, QWORD [rbp-72+8]
    mov RDX, QWORD [rbp-72+16]
    call __string_len
    mov QWORD[rbp-80], RAX
; 设置变量plen
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD[rbp-88], RAX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+88]
    mov QWORD[rbp-96], RAX
; 设置变量startLine
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+80]
    mov QWORD[rbp-104], RAX
; 设置变量startCol
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+24], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_numberBase
    mov QWORD[rbp-112], RAX
; 设置变量base
    mov RAX, QWORD[rbp-88]
    mov QWORD[rbp-120], RAX
; 设置变量start
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    je end_if_50
    if_50:
    mov RAX, QWORD[rbp-88]
    mov RBX, 2
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量start
    end_if_50:
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-128], RAX
; 设置变量e
    mov RAX, QWORD[rbp-112]
    mov QWORD[rbp-136], RAX
; 设置变量digitBase
    mov RAX, QWORD[rbp-136]
; left operand
    cmp RAX, 0
    jne end_if_51
    if_51:
    mov QWORD[rbp-136], 10
; 设置变量digitBase
    end_if_51:




    for_11: ; for循环开始
    mov RAX, QWORD[rbp-128]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_11_end
    for_11_body:


    mov RAX, QWORD[rbp-128]
    test RAX, RAX
    jge idx_norm_ok_3d06afd0a5a0
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afd0a5a0:
    test RAX, RAX
    js idx_oob_3d06afd0a690
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afd0a690
    idx_oob_3d06afd0a690:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afd0a690:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-137], al
; 设置变量c
    mov BYTE[rbp-138], 0
; 设置变量okc
    sub rsp, 16; register args buffer
    movzx RAX, BYTE[rbp-137]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isIntDigit
; ||-chain leaf
    test RAX, RAX
    jnz if_52
    movzx RAX, BYTE[rbp-137]
; left operand
    cmp RAX, 95
    je if_52
    jne else_if_52
    if_52:
    mov BYTE[rbp-138], 1
; 设置变量okc
    jmp end_if_52
    else_if_52:
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    jne end_if_53
    if_53:
    movzx RAX, BYTE[rbp-137]
; switch target
    mov RCX, 46
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_1_0
    mov RCX, 101
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_1_0
    mov RCX, 69
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_1_0
    mov RCX, 43
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_1_1
    mov RCX, 45
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_1_1
    jmp case_switch_1_2
    case_switch_1_0:
    mov BYTE[rbp-138], 1
; 设置变量okc
    jmp switch_end_switch_1
    case_switch_1_1:
    mov RBX, QWORD[rbp-128]
    mov RCX, 1
    sub RBX, RCX
    test RBX, RBX
    jge idx_norm_ok_3d06afd0c4b0
    add RBX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afd0c4b0:
    test RBX, RBX
    js idx_oob_3d06afd0c690
    cmp QWORD [rbp-72+8], RBX
    jg idx_ok_3d06afd0c690
    idx_oob_3d06afd0c690:
    push RBX
    call _panic_index_oob
    idx_ok_3d06afd0c690:
    mov RCX, QWORD [rbp-72]
    imul RBX, 1
    add RCX, RBX
    movzx RAX, BYTE [RCX]
    mov RBX, 101
    cmp RAX, RBX
    sete al
    movzx RAX, al
    mov RCX, QWORD[rbp-128]
    mov RDX, 1
    sub RCX, RDX
    test RCX, RCX
    jge idx_norm_ok_3d06afd0cd20
    add RCX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afd0cd20:
    test RCX, RCX
    js idx_oob_3d06afd0cf00
    cmp QWORD [rbp-72+8], RCX
    jg idx_ok_3d06afd0cf00
    idx_oob_3d06afd0cf00:
    push RCX
    call _panic_index_oob
    idx_ok_3d06afd0cf00:
    mov RDX, QWORD [rbp-72]
    imul RCX, 1
    add RDX, RCX
    movzx RBX, BYTE [RDX]
    mov RCX, 69
    cmp RBX, RCX
    sete bl
    movzx RBX, bl
    or RAX, RBX
    mov RDX, QWORD[rbp-128]
    mov RBX, QWORD[rbp-120]
    mov BYTE[rbp-138], dl
    cmp BYTE[rbp-138], bl
    setg al
    mov BYTE[rbp-138], al
    and BYTE[rbp-138], al
; 设置变量okc
    jmp switch_end_switch_1
    case_switch_1_2:
    mov BYTE[rbp-138], 0
; 设置变量okc
    jmp switch_end_switch_1
    switch_end_switch_1:
    end_if_53:
    end_if_52:
    movzx RAX, BYTE[rbp-138]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_54
    if_54:
    jmp for_11_end
    end_if_54:
    mov RAX, QWORD[rbp-128]
    mov RBX, 1
    mov QWORD[rbp-128], RAX
    add QWORD[rbp-128], RBX
; 设置变量e
    for_11_continue:


    jmp for_11; for循环
    for_11_end: ; for循环结束
    mov RAX, QWORD[rbp-128]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge end_if_55
    if_55:
    mov RAX, QWORD[rbp-128]
    test RAX, RAX
    jge idx_norm_ok_3d06afd0dd10
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_3d06afd0dd10:
    test RAX, RAX
    js idx_oob_3d06afd0de00
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_3d06afd0de00
    idx_oob_3d06afd0de00:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afd0de00:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-139], al
; 设置变量c
    sub rsp, 16; register args buffer
    movzx RAX, BYTE[rbp-139]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isAlpha
; ||-chain leaf
    test RAX, RAX
    jnz if_56
    sub rsp, 16; register args buffer
    movzx RAX, BYTE[rbp-139]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isDigit
; ||-chain leaf
    test RAX, RAX
    jnz if_56
    movzx RAX, BYTE[rbp-139]
; left operand
    cmp RAX, 95
    je if_56
    movzx RAX, BYTE[rbp-139]
; left operand
    cmp RAX, 46
    je if_56
    jne end_if_56
    if_56:
    end_if_56:
    end_if_55:
    sub rsp, 8; align stack for stack args
    push 0
    push 0
    push 0
; 参数2
    sub rsp, 48; register args buffer
    sub RSP, 40
    mov RBX, QWORD [rbp-72]
    mov QWORD [RSP+32], RBX; staging right
    mov RAX, QWORD[rbp-120]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-128]
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RCX, [RSP]
    mov RDX, [RSP+8]
    mov RSI, [RSP+16]
    add RSP, 40
    mov QWORD [rsp+0], RCX
    mov QWORD [rsp+0+8], RDX
    mov QWORD [rsp+0+16], RSI
; 参数0
    mov QWORD [rsp+24], str_102
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-272]; 大值返回槽地址
    call std_strings_replaceAll
    add rsp, 32; clean stack args
    mov RAX, QWORD [RBP-272]
    mov QWORD [rbp-163+0], RAX
    mov RAX, QWORD [RBP-272+8]
    mov QWORD [rbp-163+8], RAX
    mov RAX, QWORD [RBP-272+16]
    mov QWORD [rbp-163+16], RAX
; 设置变量raw
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    je end_if_57
    and_mid_5:
    mov RDI, QWORD [rbp-163]
    mov RSI, QWORD [rbp-163+8]
    mov RDX, QWORD [rbp-163+16]
    call __string_len
    mov RAX, RAX; len/cap 结果
; left operand
    cmp RAX, 0
    jne end_if_57
    if_57:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RAX, QWORD[rbp-88]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-88]
    mov RCX, 2
    add RAX, RCX
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RCX, [RSP]
    mov RDX, [RSP+8]
    mov RSI, [RSP+16]
    add RSP, 40
    mov QWORD [RBX+24], RCX
    mov QWORD [RBX+24+8], RDX
    mov QWORD [RBX+24+16], RSI
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-88]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-88]
    mov RCX, 2
    add RAX, RCX
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-96]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-104]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-96]
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-104]
    mov RCX, 2
    add RAX, RCX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-171], RBX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-88]
    mov RCX, 2
    mov QWORD[RBX+72], RAX
    add QWORD[RBX+72], RCX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-104]
    mov RCX, 2
    mov QWORD[RBX+80], RAX
    add QWORD[RBX+80], RCX
; 设置变量self.pfCol
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-171]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-171]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber
    end_if_57:
    mov DWORD[rbp-179], 0; 64bit low
    mov DWORD[rbp-175], 0; 64bit high
; 设置变量num
    mov BYTE[rbp-180], 0
; 设置变量ok
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    je else_if_58
    if_58:
    mov QWORD[rbp-188], 0
; 设置变量v
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-163]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-163+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-163+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+24], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_parseUint
; multi-return call
    mov QWORD [rbp-204], RAX; multi-return: __mvt1_0
    mov QWORD [rbp-196], RDX; multi-return: __mvt1_1
    mov RAX, QWORD[rbp-204]
    mov QWORD[rbp-188], RAX
; 设置变量v
    movzx RAX, BYTE[rbp-196]
    mov BYTE[rbp-180], al
; 设置变量ok
    movzx RAX, BYTE[rbp-180]
; condition
    test RAX, RAX
    jz end_if_59
    if_59:
    mov RAX, QWORD[rbp-188]
    cvtsi2sd XMM0, RAX; int -> f64
    movq RAX, XMM0
    mov QWORD[rbp-179], RAX
; 设置变量num
    end_if_59:
    jmp end_if_58
    else_if_58:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-163]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-163+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-163+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_parseFloat
; multi-return call
    mov QWORD [rbp-220], RAX; multi-return: __mvt2_0
    mov QWORD [rbp-212], RDX; multi-return: __mvt2_1
    mov RAX, QWORD[rbp-220]
    mov QWORD[rbp-179], RAX
; 设置变量num
    movzx RAX, BYTE[rbp-212]
    mov BYTE[rbp-180], al
; 设置变量ok
    end_if_58:
    movzx RAX, BYTE[rbp-180]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_60
    if_60:
    end_if_60:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NUMBER]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RAX, QWORD[rbp-88]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-128]
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RCX, [RSP]
    mov RDX, [RSP+8]
    mov RSI, [RSP+16]
    add RSP, 40
    mov QWORD [RBX+24], RCX
    mov QWORD [RBX+24+8], RDX
    mov QWORD [RBX+24+16], RSI
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-179]
    mov QWORD [RBX+48], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-88]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-128]
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-96]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-104]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-96]
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-128]
    mov RDX, QWORD[rbp-88]
    sub RCX, RDX
    mov RAX, QWORD[rbp-104]
    add RAX, RCX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-228], RBX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-128]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-128]
    mov RDX, QWORD[rbp-88]
    sub RAX, RDX
    mov RDX, QWORD[rbp-104]
    mov QWORD[RBX+80], RDX
    add QWORD[RBX+80], RAX
; 设置变量self.pfCol
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-228]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-228]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber:
    add rsp, 280; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov BYTE [rbp-56], SIL; 保存参数1到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-80+16], RAX
; 设置变量text
    mov RDI, QWORD [rbp-80]
    mov RSI, QWORD [rbp-80+8]
    mov RDX, QWORD [rbp-80+16]
    call __string_len
    mov QWORD[rbp-88], RAX
; 设置变量plen
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD[rbp-96], RAX
; 设置变量startPos
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+88]
    mov QWORD[rbp-104], RAX
; 设置变量startLine
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+80]
    mov QWORD[rbp-112], RAX
; 设置变量startCol
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov RCX, 1
    mov QWORD[RBX+72], RAX
    add QWORD[RBX+72], RCX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov RCX, 1
    mov QWORD[RBX+80], RAX
    add QWORD[RBX+80], RCX
; 设置变量self.pfCol
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD[rbp-120], RAX
; 设置变量i




    for_12: ; for循环开始
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jge for_12_end
    for_12_body:


    mov RAX, QWORD[rbp-120]
    test RAX, RAX
    jge idx_norm_ok_3d06afd54ff0
    add RAX, QWORD [rbp-80+8]
    idx_norm_ok_3d06afd54ff0:
    test RAX, RAX
    js idx_oob_3d06afd550e0
    cmp QWORD [rbp-80+8], RAX
    jg idx_ok_3d06afd550e0
    idx_oob_3d06afd550e0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afd550e0:
    mov RBX, QWORD [rbp-80]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-121], al
; 设置变量c
    movzx RAX, BYTE[rbp-121]
; left operand
    cmp RAX, 10
    jne end_if_61
    if_61:
    movzx RAX, BYTE[rbp-56]
; left operand
    cmp RAX, 96
    je end_if_62
    if_62:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_103
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_62:
    mov RBX, QWORD[rbp-120]
    mov RCX, 1
    mov QWORD[rbp-120], RBX
    add QWORD[rbp-120], RCX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-120]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov RCX, 1
    mov QWORD[RBX+88], RAX
    add QWORD[RBX+88], RCX
; 设置变量self.pfLine
    mov RBX, QWORD[rbp+-48]
    mov QWORD[RBX+80], 1
; 设置变量self.pfCol
    jmp for_12_continue
    end_if_61:
    movzx RAX, BYTE[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    movzx RCX, BYTE[rbp-56]
; right operand
    cmp R12, RCX
    jne end_if_63
    if_63:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_STRING]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    sub RSP, 40
    mov RAX, QWORD [rbp-80]
    mov QWORD [RSP+32], RAX; staging right
    mov RAX, QWORD[rbp-96]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-120]
    mov RCX, 1
    add RAX, RCX
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-80+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RCX, [RSP]
    mov RDX, [RSP+8]
    mov RSI, [RSP+16]
    add RSP, 40
    mov QWORD [RBX+24], RCX
    mov QWORD [RBX+24+8], RDX
    mov QWORD [RBX+24+16], RSI
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-96]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-120]
    mov RCX, 1
    add RAX, RCX
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-104]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-112]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov RCX, 1
    add RAX, RCX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-129], RBX
; 设置变量tok
    mov RAX, QWORD[rbp-120]
    mov RBX, 1
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-120]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov RCX, 1
    mov QWORD[RBX+80], RAX
    add QWORD[RBX+80], RCX
; 设置变量self.pfCol
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-129]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-129]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString
    end_if_63:
    mov RAX, QWORD[rbp-120]
    mov RCX, 1
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RCX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-120]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov RCX, 1
    mov QWORD[RBX+80], RAX
    add QWORD[RBX+80], RCX
; 设置变量self.pfCol
    for_12_continue:


    jmp for_12; for循环
    for_12_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_103
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-72+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-72+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-72+16], RAX
; 设置变量text
    mov RDI, QWORD [rbp-72]
    mov RSI, QWORD [rbp-72+8]
    mov RDX, QWORD [rbp-72+16]
    call __string_len
    mov QWORD[rbp-80], RAX
; 设置变量plen
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量j




    for_13: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg for_13_end
    for_and_mid_1:
    sub rsp, 32; register args buffer
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-88]
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RBX, [RSP]
    mov RCX, [RSP+8]
    mov RDX, [RSP+16]
    add RSP, 40
    mov QWORD [rsp+0], RBX
    mov QWORD [rsp+0+8], RCX
    mov QWORD [rsp+0+16], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
; condition
    test RAX, RAX
    jz for_13_end
    for_13_body:


    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量j
    for_13_continue:


    jmp for_13; for循环
    for_13_end: ; for循环结束
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    sub QWORD[rbp-88], RBX
; 设置变量j
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBX+72]
; right operand
    cmp R12, RCX
    jg end_if_64
    if_64:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量j
    end_if_64:
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-88]
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RBX, [RSP]
    mov RCX, [RSP+8]
    mov RDX, [RSP+16]
    add RSP, 40
    mov QWORD [rbp-112], RBX
    mov QWORD [rbp-112+8], RCX
    mov QWORD [rbp-112+16], RDX
; 设置变量tokText
    sub rsp, 56; switch target spill
    mov RAX, QWORD [rbp-112]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_72
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_2_0
    mov QWORD [rsp+32], str_71
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_2_0
    mov QWORD [rsp+32], str_49
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_2_1
    mov QWORD [rsp+32], str_55
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_2_1
    mov QWORD [rsp+32], str_94
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_2_1
    jmp case_switch_2_2
    add rsp, 56
    case_switch_2_0:
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-112]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
    jmp switch_end_switch_2
    case_switch_2_1:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD [rbp-112]
    movzx RAX, BYTE [RBX]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
    jmp switch_end_switch_2
    case_switch_2_2:
    mov RDI, 104
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-112]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [RBX+24+16], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+72]
    mov QWORD [RBX+56], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-88]
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+72], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov QWORD [RBX+80], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-88]
    mov RSI, QWORD[rbp+-48]
    mov RDX, QWORD [RSI+72]
    sub RCX, RDX
    mov RDX, QWORD[rbp+-48]
    mov RAX, QWORD [RDX+80]
    add RAX, RCX
    mov QWORD [RBX+96], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-120], RBX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-88]
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+72]
    sub RAX, RCX
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+80]
    mov QWORD[RBX+80], RCX
    add QWORD[RBX+80], RAX
; 设置变量self.pfCol
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-88]
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+72]
    sub RAX, RCX
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+80]
    mov QWORD[RBX+80], RCX
    add QWORD[RBX+80], RAX
; 设置变量self.pfCol
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-88]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-88]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-120]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    mov RAX, QWORD[rbp-120]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
    jmp switch_end_switch_2
    switch_end_switch_2:
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-72+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-72+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-72+16], RAX
; 设置变量text
    mov RDI, QWORD [rbp-72]
    mov RSI, QWORD [rbp-72+8]
    mov RDX, QWORD [rbp-72+16]
    call __string_len
    mov QWORD[rbp-80], RAX
; 设置变量plen
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD[rbp-88], RAX
; 设置变量i




    for_14: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_14_end
    for_14_body:


    sub rsp, 32; register args buffer
    sub RSP, 40
    mov RAX, QWORD [rbp-72]
    mov QWORD [RSP+32], RAX; staging right
    mov RAX, QWORD[rbp-88]
    mov QWORD [RSP+24], RAX; staging lo idx
    mov RAX, [RSP+24]
    imul RAX, 1
    add RAX, [RSP+32]
    mov QWORD [RSP], RAX; R.ptr
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    add RAX, RBX
    sub RAX, [RSP+24]; R.len = hi|len - lo
    mov QWORD [RSP+8], RAX; R.len
    mov RAX, QWORD [rbp-72+16]
    sub RAX, [RSP+24]
    mov QWORD [RSP+16], RAX; R.cap
    mov RBX, [RSP]
    mov RCX, [RSP+8]
    mov RDX, [RSP+16]
    add RSP, 40
    mov QWORD [rsp+0], RBX
    mov QWORD [rsp+0+8], RCX
    mov QWORD [rsp+0+16], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
; condition
    test RAX, RAX
    jz end_if_65
    if_65:
    mov RAX, QWORD[rbp-88]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter
    end_if_65:
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量i
    for_14_continue:


    jmp for_14; for循环
    for_14_end: ; for循环结束
    mov RAX, QWORD[rbp-80]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-96+16], RAX
; 设置变量text
    mov RDI, QWORD [rbp-96]
    mov RSI, QWORD [rbp-96+8]
    mov RDX, QWORD [rbp-96+16]
    call __string_len
    mov QWORD[rbp-104], RAX
; 设置变量plen
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov QWORD[rbp-112], RAX
; 设置变量i




    for_15: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge for_15_end
    for_15_body:


    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_72
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz else_if_66
    if_66:
    mov RAX, QWORD[rbp-112]
    test RAX, RAX
    jge idx_norm_ok_3d06afdc7a40
    add RAX, QWORD [rbp-96+8]
    idx_norm_ok_3d06afdc7a40:
    test RAX, RAX
    js idx_oob_3d06afdc7b30
    cmp QWORD [rbp-96+8], RAX
    jg idx_ok_3d06afdc7b30
    idx_oob_3d06afdc7b30:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afdc7b30:
    mov RBX, QWORD [rbp-96]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne end_if_67
    if_67:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-112]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
    end_if_67:
    mov RAX, QWORD[rbp-112]
    mov RBX, 1
    mov QWORD[rbp-112], RAX
    add QWORD[rbp-112], RBX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-112]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+80]
    mov RCX, 1
    mov QWORD[RBX+80], RAX
    add QWORD[RBX+80], RCX
; 设置变量self.pfCol
    jmp end_if_66
    else_if_66:
    mov RAX, QWORD[rbp-112]
    test RAX, RAX
    jge idx_norm_ok_3d06afdceb40
    add RAX, QWORD [rbp-96+8]
    idx_norm_ok_3d06afdceb40:
    test RAX, RAX
    js idx_oob_3d06afdcec30
    cmp QWORD [rbp-96+8], RAX
    jg idx_ok_3d06afdcec30
    idx_oob_3d06afdcec30:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afdcec30:
    mov RBX, QWORD [rbp-96]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne else_if_68
    if_68:
    mov RBX, QWORD[rbp-112]
    mov RCX, 1
    mov QWORD[rbp-112], RBX
    add QWORD[rbp-112], RCX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-112]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+88]
    mov RCX, 1
    mov QWORD[RBX+88], RAX
    add QWORD[RBX+88], RCX
; 设置变量self.pfLine
    mov RBX, QWORD[rbp+-48]
    mov QWORD[RBX+80], 1
; 设置变量self.pfCol
    jmp end_if_68
    else_if_68:
    mov RAX, QWORD[rbp-112]
    mov RCX, 1
    add RAX, RCX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge else_if_69
    and_mid_7:
    mov RBX, QWORD[rbp-112]
    test RBX, RBX
    jge idx_norm_ok_3d06afde81e0
    add RBX, QWORD [rbp-96+8]
    idx_norm_ok_3d06afde81e0:
    test RBX, RBX
    js idx_oob_3d06afde82d0
    cmp QWORD [rbp-96+8], RBX
    jg idx_ok_3d06afde82d0
    idx_oob_3d06afde82d0:
    push RBX
    call _panic_index_oob
    idx_ok_3d06afde82d0:
    mov RCX, QWORD [rbp-96]
    imul RBX, 1
    add RCX, RBX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 42
    jne else_if_69
    and_mid_6:
    mov RBX, QWORD[rbp-112]
    mov RCX, 1
    add RBX, RCX
    test RBX, RBX
    jge idx_norm_ok_3d06afde8960
    add RBX, QWORD [rbp-96+8]
    idx_norm_ok_3d06afde8960:
    test RBX, RBX
    js idx_oob_3d06afde8b40
    cmp QWORD [rbp-96+8], RBX
    jg idx_ok_3d06afde8b40
    idx_oob_3d06afde8b40:
    push RBX
    call _panic_index_oob
    idx_ok_3d06afde8b40:
    mov RCX, QWORD [rbp-96]
    imul RBX, 1
    add RCX, RBX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 47
    jne else_if_69
    if_69:
    mov RCX, QWORD[rbp-112]
    mov RBX, 2
    mov QWORD[rbp-112], RCX
    add QWORD[rbp-112], RBX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp-112]
    mov QWORD[RBX+72], RCX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+80]
    mov RDX, 2
    mov QWORD[RBX+80], RCX
    add QWORD[RBX+80], RDX
; 设置变量self.pfCol
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
    jmp end_if_69
    else_if_69:
    mov RCX, QWORD[rbp-112]
    mov RDX, 1
    mov QWORD[rbp-112], RCX
    add QWORD[rbp-112], RDX
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp-112]
    mov QWORD[RBX+72], RCX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RDX, QWORD[rbp+-48]
    mov RCX, QWORD [RDX+80]
    mov RDX, 1
    mov QWORD[RBX+80], RCX
    add QWORD[RBX+80], RDX
; 设置变量self.pfCol
    end_if_69:
    end_if_68:
    end_if_66:
    for_15_continue:


    jmp for_15; for循环
    for_15_end: ; for循环结束
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_72
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_70
    if_70:
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp-104]
    mov QWORD[RBX+72], RCX
; 设置变量self.pfPos
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
    end_if_70:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_104
    mov QWORD [rsp+0+8], 16
    mov QWORD [rsp+0+16], 16
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_next progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_next:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty
; condition
    test RAX, RAX
    jz end_if_71
    if_71:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    end_if_71:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read
    mov QWORD[rbp-56], RAX
; 设置变量tok
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+64]
    mov QWORD[RBX+24], RAX
; 设置变量self.Pos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+88]
    mov QWORD[RBX+32], RAX
; 设置变量self.Line
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+96]
    mov QWORD[RBX+40], RAX
; 设置变量self.Col
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+64]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+88]
    mov QWORD[RBX+88], RAX
; 设置变量self.pfLine
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+96]
    mov QWORD[RBX+80], RAX
; 设置变量self.pfCol
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_next:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
_home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-80], RAX
; 设置变量nt
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; right operand
    cmp R12, RCX
    je or_and_8
    and_mid_9:
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; right operand
    cmp R12, RCX
    je or_and_8
    jmp if_72
    or_and_8:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_ne
; ||-chain leaf
    test RAX, RAX
    jnz if_72
    jz end_if_72
    if_72:
    sub rsp, 32; register args buffer
    push str_105
    push 12
    mov RDX, QWORD [rbp-72]
    push RDX
    mov RDX, QWORD [rbp-72+8]
    push RDX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-112], RAX
    mov QWORD [RBP-112+8], R9
    mov QWORD [RBP-112+16], R12
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    push str_106
    push 13
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-112], RAX
    mov QWORD [RBP-112+8], R9
    mov QWORD [RBP-112+16], R12
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_string
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-112], RAX
    mov QWORD [RBP-112+8], R9
    mov QWORD [RBP-112+16], R12
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    push str_49
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_72:
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_TokenType_string progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
_home_gx_Desktop_tiny_selfhost_lexer_TokenType_string:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; switch target
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_0
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_STRING]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_1
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_2
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_3
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NUMBER]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_4
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_5
    jmp case_switch_3_6
    case_switch_3_0:
    mov QWORD QWORD[rbp-80], str_107
    mov QWORD [rbp-80+8], 4
    mov QWORD [rbp-80+16], 4
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_1:
    mov QWORD QWORD[rbp-80], str_108
    mov QWORD [rbp-80+8], 6
    mov QWORD [rbp-80+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_2:
    mov QWORD QWORD[rbp-80], str_109
    mov QWORD [rbp-80+8], 7
    mov QWORD [rbp-80+16], 7
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_3:
    mov QWORD QWORD[rbp-80], str_110
    mov QWORD [rbp-80+8], 9
    mov QWORD [rbp-80+16], 9
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_4:
    mov QWORD QWORD[rbp-80], str_111
    mov QWORD [rbp-80+8], 6
    mov QWORD [rbp-80+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_5:
    mov QWORD QWORD[rbp-80], str_112
    mov QWORD [rbp-80+8], 4
    mov QWORD [rbp-80+16], 4
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_6:
    mov QWORD QWORD[rbp-80], str_107
    mov QWORD [rbp-80+8], 4
    mov QWORD [rbp-80+16], 4
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    jmp switch_end_switch_3
    switch_end_switch_3:
    func_end__home_gx_Desktop_tiny_selfhost_lexer_TokenType_string:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Token_string progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Token_string
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Token_string
_home_gx_Desktop_tiny_selfhost_lexer_Token_string:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-88], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-56], RAX
; 设置变量tt
    push str_89
    push 1
    sub rsp, 16; register args buffer
    mov RDX, QWORD[rbp-56]
    mov QWORD [rsp+0], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-112], RAX
    mov QWORD [RBP-112+8], R9
    mov QWORD [RBP-112+16], R12
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    push str_91
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-112], RAX
    mov QWORD [RBP-112+8], R9
    mov QWORD [RBP-112+16], R12
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_renderVisible
    push QWORD [RBP-112]
    push QWORD [RBP-112+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rbp-80], RAX
    mov QWORD [rbp-80+8], R9
    mov QWORD [rbp-80+16], R12
; 设置变量sb
    mov RAX, QWORD [rbp-80]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rbp-112+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rbp-112+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_string
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_string:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
_home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov RAX, [rbp+16]; 保存栈参数0槽0到栈
    mov [rbp-144], RAX
    mov RAX, [rbp+24]; 保存栈参数0槽1到栈
    mov [rbp-136], RAX
    mov RAX, [rbp+32]; 保存栈参数0槽2到栈
    mov [rbp-128], RAX
    mov RAX, [rbp+40]; 保存栈参数0槽3到栈
    mov [rbp-120], RAX
    mov RAX, [rbp+48]; 保存栈参数0槽4到栈
    mov [rbp-112], RAX
    mov RAX, [rbp+56]; 保存栈参数0槽5到栈
    mov [rbp-104], RAX
    mov RAX, [rbp+64]; 保存栈参数0槽6到栈
    mov [rbp-96], RAX
    mov RAX, [rbp+72]; 保存栈参数0槽7到栈
    mov [rbp-88], RAX
    mov RAX, [rbp+80]; 保存栈参数0槽8到栈
    mov [rbp-80], RAX
    mov RAX, [rbp+88]; 保存栈参数0槽9到栈
    mov [rbp-72], RAX
    mov RAX, [rbp+96]; 保存栈参数0槽10到栈
    mov [rbp-64], RAX
    mov RAX, [rbp+104]; 保存栈参数0槽11到栈
    mov [rbp-56], RAX
    mov RAX, [rbp+112]; 保存栈参数0槽12到栈
    mov [rbp-48], RAX
    sub rsp, 48; register args buffer
    lea RBX, [rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_76
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    mov RBX, RAX
    sub rsp, 48; register args buffer
    lea RDX, [rbp-48]
    mov QWORD [rsp+0], RDX
; 参数0
    mov RDX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RDX
; 参数1
    mov QWORD [rsp+16], str_9
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    mov RCX, RAX
    mov RAX, RBX
    or RAX, RCX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_Token_eq progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
_home_gx_Desktop_tiny_selfhost_lexer_Token_eq:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-80], RDX; 保存参数2槽0到栈
    mov QWORD [rbp-72], RCX; 保存参数2槽1到栈
    mov QWORD [rbp-64], R8; 保存参数2槽2到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_73
    if_73:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    end_if_73:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    je end_if_74
    if_74:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    end_if_74:
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-80]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    func_end__home_gx_Desktop_tiny_selfhost_lexer_Token_eq:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_renderVisible progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_renderVisible
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_renderVisible
_home_gx_Desktop_tiny_selfhost_lexer_renderVisible:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov QWORD [rbp-152], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-72], RAX
; 设置变量n
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_75
    if_75:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-176+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rbp-176+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rbp-176+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-152]; 恢复返回槽地址
    mov RAX, QWORD [rbp-176]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-168]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_renderVisible
    end_if_75:
    mov QWORD[rbp-80], 0
; 设置变量replacements
    mov QWORD[rbp-88], 0
; 设置变量i




    for_16: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_16_end
    for_16_body:


    mov RAX, QWORD[rbp-88]
    test RAX, RAX
    jge idx_norm_ok_3d06afeafa40
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06afeafa40:
    test RAX, RAX
    js idx_oob_3d06afeafb30
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06afeafb30
    idx_oob_3d06afeafb30:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afeafb30:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov QWORD[rbp-96], RAX
; 设置变量bi
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 10
    je if_76
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 13
    je if_76
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 9
    je if_76
    jne end_if_76
    if_76:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量replacements
    end_if_76:
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量i
    for_16_continue:


    jmp for_16; for循环
    for_16_end: ; for循环结束
    mov RAX, QWORD[rbp-72]
    mov RBX, QWORD[rbp-80]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量outLen
    mov RAX, QWORD[rbp-104]
    mov R12, RAX
    add RAX, 7
    and RAX, ~7
    mov RDI, RAX
    call std_memory_malloc
    mov RBX, RAX; string buffer
    xor RAX, RAX
    mov RCX, R12
    mov RDI, RBX
    rep stosb
    mov QWORD [rbp-128], RBX
    mov QWORD [rbp-128+8], R12
    mov QWORD [rbp-128+16], R12
; 设置变量buf
    mov QWORD[rbp-136], 0
; 设置变量w
    mov QWORD[rbp-88], 0
; 设置变量i




    for_17: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R13, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R13, RCX
    jge for_17_end
    for_17_body:


    mov RAX, QWORD[rbp-88]
    test RAX, RAX
    jge idx_norm_ok_3d06afec7860
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_3d06afec7860:
    test RAX, RAX
    js idx_oob_3d06afec7950
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_3d06afec7950
    idx_oob_3d06afec7950:
    push RAX
    call _panic_index_oob
    idx_ok_3d06afec7950:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; switch target
    mov RCX, 10
; case value
    mov R13, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R13; 恢复switch目标
    je case_switch_4_0
    mov RCX, 13
; case value
    mov R13, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R13; 恢复switch目标
    je case_switch_4_1
    mov RCX, 9
; case value
    mov R13, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R13; 恢复switch目标
    je case_switch_4_2
    jmp case_switch_4_3
    case_switch_4_0:
    mov RAX, QWORD[rbp-136]
    mov RBX, QWORD[rbp-88]
    add RAX, RBX
    test RAX, RAX
    jge idx_norm_ok_3d06afec7e00
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afec7e00:
    test RAX, RAX
    js idxw_oob_3d06afecc1e0
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06afecc1e0
    idxw_oob_3d06afecc1e0:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afecc1e0:
    mov RBX, QWORD [rbp-128]
    imul RAX, 1
    add RBX, RAX
    mov RAX, 92
    mov BYTE [RBX], al
; list index assignment
    mov RAX, QWORD[rbp-136]
    mov RCX, QWORD[rbp-88]
    add RAX, RCX
    mov RCX, 1
    add RAX, RCX
    test RAX, RAX
    jge idx_norm_ok_3d06afecc870
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afecc870:
    test RAX, RAX
    js idxw_oob_3d06afeccb40
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06afeccb40
    idxw_oob_3d06afeccb40:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afeccb40:
    mov RCX, QWORD [rbp-128]
    imul RAX, 1
    add RCX, RAX
    mov RAX, 110
    mov BYTE [RCX], al
; list index assignment
    mov RAX, QWORD[rbp-136]
    mov RDX, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RDX
; 设置变量w
    jmp switch_end_switch_4
    case_switch_4_1:
    mov RAX, QWORD[rbp-136]
    mov RDX, QWORD[rbp-88]
    add RAX, RDX
    test RAX, RAX
    jge idx_norm_ok_3d06afecd3b0
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afecd3b0:
    test RAX, RAX
    js idxw_oob_3d06afecd680
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06afecd680
    idxw_oob_3d06afecd680:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afecd680:
    mov RDX, QWORD [rbp-128]
    imul RAX, 1
    add RDX, RAX
    mov RAX, 92
    mov BYTE [RDX], al
; list index assignment
    mov RAX, QWORD[rbp-136]
    mov RSI, QWORD[rbp-88]
    add RAX, RSI
    mov RSI, 1
    add RAX, RSI
    test RAX, RAX
    jge idx_norm_ok_3d06afecdd10
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afecdd10:
    test RAX, RAX
    js idxw_oob_3d06afece0f0
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06afece0f0
    idxw_oob_3d06afece0f0:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afece0f0:
    mov RSI, QWORD [rbp-128]
    imul RAX, 1
    add RSI, RAX
    mov RAX, 114
    mov BYTE [RSI], al
; list index assignment
    mov RAX, QWORD[rbp-136]
    mov RDI, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RDI
; 设置变量w
    jmp switch_end_switch_4
    case_switch_4_2:
    mov RAX, QWORD[rbp-136]
    mov RDI, QWORD[rbp-88]
    add RAX, RDI
    test RAX, RAX
    jge idx_norm_ok_3d06afece960
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afece960:
    test RAX, RAX
    js idxw_oob_3d06afecec30
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06afecec30
    idxw_oob_3d06afecec30:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afecec30:
    mov RDI, QWORD [rbp-128]
    imul RAX, 1
    add RDI, RAX
    mov RAX, 92
    mov BYTE [RDI], al
; list index assignment
    mov RAX, QWORD[rbp-136]
    mov R8, QWORD[rbp-88]
    add RAX, R8
    mov R8, 1
    add RAX, R8
    test RAX, RAX
    jge idx_norm_ok_3d06afecf2c0
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afecf2c0:
    test RAX, RAX
    js idxw_oob_3d06afecf590
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06afecf590
    idxw_oob_3d06afecf590:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06afecf590:
    mov R8, QWORD [rbp-128]
    imul RAX, 1
    add R8, RAX
    mov RAX, 116
    mov BYTE [R8], al
; list index assignment
    mov RAX, QWORD[rbp-136]
    mov R9, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], R9
; 设置变量w
    jmp switch_end_switch_4
    case_switch_4_3:
    mov RAX, QWORD[rbp-136]
    mov R9, QWORD[rbp-88]
    add RAX, R9
    test RAX, RAX
    jge idx_norm_ok_3d06afecfd10
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_3d06afecfd10:
    test RAX, RAX
    js idxw_oob_3d06b00020f0
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_3d06b00020f0
    idxw_oob_3d06b00020f0:
    push RAX
    call _panic_index_oob
    idxw_ok_3d06b00020f0:
    mov R9, QWORD [rbp-128]
    imul RAX, 1
    add R9, RAX
    mov R10, QWORD[rbp-88]
    test R10, R10
    jge idx_norm_ok_3d06b00023c0
    add R10, QWORD [rbp-64+8]
    idx_norm_ok_3d06b00023c0:
    test R10, R10
    js idx_oob_3d06b00024b0
    cmp QWORD [rbp-64+8], R10
    jg idx_ok_3d06b00024b0
    idx_oob_3d06b00024b0:
    push R10
    call _panic_index_oob
    idx_ok_3d06b00024b0:
    mov R11, QWORD [rbp-64]
    imul R10, 1
    add R11, R10
    movzx RAX, BYTE [R11]
    mov BYTE [R9], al
; list index assignment
    jmp switch_end_switch_4
    switch_end_switch_4:
    mov RAX, QWORD[rbp-88]
    mov R11, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], R11
; 设置变量i
    for_17_continue:


    jmp for_17; for循环
    for_17_end: ; for循环结束
    mov RAX, QWORD [rbp-128]
    mov QWORD [rbp-176+0], RAX
    mov RAX, QWORD [rbp-128+8]
    mov QWORD [rbp-176+8], RAX
    mov RAX, QWORD [rbp-128+16]
    mov QWORD [rbp-176+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-152]; 恢复返回槽地址
    mov RAX, QWORD [rbp-176]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-168]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_renderVisible
    func_end__home_gx_Desktop_tiny_selfhost_lexer_renderVisible:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_printIndent progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_printIndent
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_printIndent
_home_gx_Desktop_tiny_selfhost_parser_printIndent:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD[rbp-56], 0
; 设置变量i




    for_18: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jge for_18_end
    for_18_body:


    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_113
    mov QWORD [rsp+0+8], 2
    mov QWORD [rsp+0+16], 2
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_print1_string
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_18_continue:


    jmp for_18; for循环
    for_18_end: ; for循环结束
    func_end__home_gx_Desktop_tiny_selfhost_parser_printIndent:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_nodeLabel progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_nodeLabel
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_nodeLabel
_home_gx_Desktop_tiny_selfhost_parser_nodeLabel:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, [rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_77
    if_77:
    mov QWORD QWORD[rbp-80], str_33
    mov QWORD [rbp-80+8], 3
    mov QWORD [rbp-80+16], 3
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_nodeLabel
    end_if_77:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    jle end_if_78
    if_78:
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rbp-80+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_nodeLabel
    end_if_78:
    mov QWORD QWORD[rbp-80], str_114
    mov QWORD [rbp-80+8], 4
    mov QWORD [rbp-80+16], 4
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_nodeLabel
    func_end__home_gx_Desktop_tiny_selfhost_parser_nodeLabel:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_PrintAst progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_PrintAst
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_PrintAst
_home_gx_Desktop_tiny_selfhost_parser_PrintAst:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, [rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_79
    if_79:
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_PrintAst
    end_if_79:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_printIndent
    sub rsp, 32; register args buffer
    sub rsp, 16; register args buffer
    mov RAX, [rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_nodeLabel
    mov RAX, QWORD [RBP-112]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-112+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-112+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    mov QWORD[rbp-64], 0
; 设置变量i
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    lea RBX, [RBX+72]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_len__T__Node
    mov QWORD[rbp-72], RAX
; 设置变量n




    for_19: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_19_end
    for_19_body:


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    test RAX, RAX
    jge idx_norm_ok_3d06b002f2c0
    add RAX, QWORD [RBX+72+8]
    idx_norm_ok_3d06b002f2c0:
    test RAX, RAX
    js idx_oob_3d06b002f3b0
    cmp QWORD [RBX+72+8], RAX
    jg idx_ok_3d06b002f3b0
    idx_oob_3d06b002f3b0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06b002f3b0:
    mov RCX, QWORD [RBP-48]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+72]
    imul RAX, 8
    add RBX, RAX
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD[rbp-56]
    mov RAX, 1
    mov QWORD [rsp+8], RBX
    add QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_PrintAst
    mov RBX, QWORD[rbp-64]
    mov RAX, 1
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量i
    for_19_continue:


    jmp for_19; for循环
    for_19_end: ; for循环结束
    func_end__home_gx_Desktop_tiny_selfhost_parser_PrintAst:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Name_length progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Name_length
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Name_length
_home_gx_Desktop_tiny_selfhost_parser_Name_length:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-56], RAX
; 设置变量l
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    jne end_if_80
    if_80:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Name_length
    end_if_80:
    mov QWORD[rbp-64], 1
; 设置变量count
    mov QWORD[rbp-72], 0
; 设置变量i




    for_20: ; for循环开始
    mov RAX, QWORD[rbp-72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jge for_20_end
    for_20_body:


    mov RAX, QWORD[rbp-72]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06b004aa50
    add RAX, QWORD [RBX+8]
    idx_norm_ok_3d06b004aa50:
    test RAX, RAX
    js idx_oob_3d06b004ab40
    cmp QWORD [RBX+8], RAX
    jg idx_ok_3d06b004ab40
    idx_oob_3d06b004ab40:
    push RAX
    call _panic_index_oob
    idx_ok_3d06b004ab40:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
; left operand
    cmp RAX, 46
    jne end_if_81
    if_81:
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量count
    end_if_81:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量i
    for_20_continue:


    jmp for_20; for循环
    for_20_end: ; for循环结束
    mov RAX, QWORD[rbp-64]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Name_length
    func_end__home_gx_Desktop_tiny_selfhost_parser_Name_length:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty
_home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov RBX, 0
    cmp RAX, RBX
    sete al
    movzx RAX, al
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty
    func_end__home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Name_first progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Name_first
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Name_first
_home_gx_Desktop_tiny_selfhost_parser_Name_first:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-72], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-56], RAX
; 设置变量l
    mov QWORD[rbp-64], 0
; 设置变量i




    for_21: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jge for_21_end
    for_21_body:


    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06b0058e10
    add RAX, QWORD [RBX+8]
    idx_norm_ok_3d06b0058e10:
    test RAX, RAX
    js idx_oob_3d06b0058f00
    cmp QWORD [RBX+8], RAX
    jg idx_ok_3d06b0058f00
    idx_oob_3d06b0058f00:
    push RAX
    call _panic_index_oob
    idx_ok_3d06b0058f00:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
; left operand
    cmp RAX, 46
    jne end_if_82
    if_82:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX]
    add RAX, 0
    push RAX; 保护基址
    mov RBX, QWORD[rbp-64]
    sub RBX, 0
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+16]
    mov RCX, [RSP]
    add RSP, 8
    mov QWORD [rbp-96], RCX
    mov QWORD [rbp-96+8], RBX
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Name_first
    end_if_82:
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量i
    for_21_continue:


    jmp for_21; for循环
    for_21_end: ; for循环结束
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Name_first
    func_end__home_gx_Desktop_tiny_selfhost_parser_Name_first:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Name_string progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Name_string
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Name_string
_home_gx_Desktop_tiny_selfhost_parser_Name_string:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48] ; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [rbp-80+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Name_string
    func_end__home_gx_Desktop_tiny_selfhost_parser_Name_string:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseName:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-104], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov BYTE [rbp-56], SIL; 保存参数1到栈
    mov QWORD [rbp-80+0], 0
    mov QWORD [rbp-80+8], 0
    mov QWORD [rbp-80+16], 0
    ; 零值结构体 name
    mov QWORD [rbp-80], 0
    mov QWORD [rbp-80+8], 0
    mov QWORD [rbp-80+16], 0
; 设置变量name.s
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-88], RAX
; 设置变量tok
    movzx RAX, BYTE[rbp-56]
; condition
    test RAX, RAX
    jz end_if_83
    if_83:




    for_22: ; for循环开始
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je for_22_end
    for_22_body:


    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-88]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; condition
    test RAX, RAX
    jz end_if_84
    if_84:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_115
    mov QWORD [rsp+0+8], 9
    mov QWORD [rsp+0+16], 9
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_84:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-88], RAX
; 设置变量tok
    for_22_continue:


    jmp for_22; for循环
    for_22_end: ; for循环结束
    end_if_83:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je end_if_85
    if_85:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_115
    mov QWORD [rsp+0+8], 9
    mov QWORD [rsp+0+16], 9
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_85:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rbp-80+16], RAX
; 设置变量name.s




    for_23: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-96], RAX
; 设置变量ft
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-96]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_68
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_86
    if_86:
    jmp for_23_end
    end_if_86:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-88], RAX
; 设置变量tok
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je end_if_87
    if_87:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_116
    mov QWORD [rsp+0+8], 19
    mov QWORD [rsp+0+16], 19
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_87:
    mov RBX, QWORD [rbp-80]
    push RBX
    mov RBX, QWORD [rbp-80+8]
    push RBX
    push str_68
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    push RAX
    mov RAX, QWORD [RBX+24+8]
    push RAX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rbp-80], RAX
    mov QWORD [rbp-80+8], R9
    mov QWORD [rbp-80+16], R12
; 设置变量name.s
    for_23_continue:


    jmp for_23; for循环
    for_23_end: ; for循环结束
    mov RAX, QWORD [rbp-80]
    mov QWORD [rbp-128+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rbp-128+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rbp-128+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-104]; 恢复返回槽地址
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-120]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseName:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
_home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-56], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-48], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-80], RDX; 保存参数1槽0到栈
    mov QWORD [rbp-72], RCX; 保存参数1槽1到栈
    mov QWORD [rbp-64], R8; 保存参数1槽2到栈
    mov RDI, 96
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-56]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [rbp-56+8]
    mov QWORD [RBX+0+8], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-80]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [RBX+24+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    func_end__home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Node_addChild progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
_home_gx_Desktop_tiny_selfhost_parser_Node_addChild:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    jne end_if_88
    if_88:
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    end_if_88:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+72]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Node
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-48]
    mov QWORD[RBX+48], RAX
; 设置变量node.Father
    func_end__home_gx_Desktop_tiny_selfhost_parser_Node_addChild:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs
_home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX+24], 0
    mov QWORD [RBX+24+8], 0
    mov QWORD [RBX+24+16], 0; 空容器
; 设置变量self.args
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_56
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量t
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_89
    if_89:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs
    end_if_89:




    for_24: ; for循环开始


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], -1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    mov QWORD[rbp-72], RAX
; 设置变量e
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-72]
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-80], RBX
; 设置变量a
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Arg
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量sep
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_90
    if_90:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-96], RAX
; 设置变量next
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_91
    if_91:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_24_end
    end_if_91:
    jmp for_24_continue
    end_if_90:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_92
    if_92:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_24_end
    end_if_92:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_117
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    for_24_continue:


    jmp for_24; for循环
    for_24_end: ; for循环结束
    func_end__home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName
_home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-80], RDX; 保存参数2槽0到栈
    mov QWORD [rbp-72], RCX; 保存参数2槽1到栈
    mov QWORD [rbp-64], R8; 保存参数2槽2到栈
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [rbp-80]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [RBX+16], RAX
; 设置变量self.name
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_93
    if_93:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, [rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs
    end_if_93:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    push str_118
    push 5
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp+-48]
    lea RCX, [RCX]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    push str_57
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+16], RAX
    mov QWORD [rsp+16+8], R9
    mov QWORD [rsp+16+16], R12
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-96], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    func_end__home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_isOp progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_isOp
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_isOp
_home_gx_Desktop_tiny_selfhost_parser_isOp:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_94
    if_94:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isOp
    end_if_94:
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+48]
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprBinOp]
    cmp RAX, RBX
    sete al
    movzx RAX, al
    mov RCX, QWORD [RBP-48]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+48]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprUnaryOp]
    cmp RBX, RCX
    sete bl
    movzx RBX, bl
    or RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isOp
    func_end__home_gx_Desktop_tiny_selfhost_parser_isOp:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim
_home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_47
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
    mov RBX, RAX
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_64
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
    mov RCX, RAX
    mov RAX, RBX
    or RAX, RCX
    mov RBX, RAX
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_60
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
    mov RCX, RAX
    mov RAX, RBX
    or RAX, RCX
    mov RBX, RAX
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_100
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
    mov RCX, RAX
    mov RAX, RBX
    or RAX, RCX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim
    func_end__home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_unaryName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_unaryName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_unaryName
_home_gx_Desktop_tiny_selfhost_parser_unaryName:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-72], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_47
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_95
    if_95:
    mov QWORD QWORD[rbp-96], str_119
    mov QWORD [rbp-96+8], 2
    mov QWORD [rbp-96+16], 2
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_unaryName
    end_if_95:
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_64
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_96
    if_96:
    mov QWORD QWORD[rbp-96], str_120
    mov QWORD [rbp-96+8], 2
    mov QWORD [rbp-96+16], 2
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_unaryName
    end_if_96:
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_60
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_97
    if_97:
    mov QWORD QWORD[rbp-96], str_121
    mov QWORD [rbp-96+8], 2
    mov QWORD [rbp-96+16], 2
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_unaryName
    end_if_97:
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_100
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_98
    if_98:
    mov QWORD QWORD[rbp-96], str_122
    mov QWORD [rbp-96+8], 2
    mov QWORD [rbp-96+16], 2
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_unaryName
    end_if_98:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_unaryName
    func_end__home_gx_Desktop_tiny_selfhost_parser_unaryName:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
_home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 56; switch target spill
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_98
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_0
    mov QWORD [rsp+32], str_53
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_0
    mov QWORD [rsp+32], str_82
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_1
    mov QWORD [rsp+32], str_48
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_1
    mov QWORD [rsp+32], str_77
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_1
    mov QWORD [rsp+32], str_83
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_1
    mov QWORD [rsp+32], str_80
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_1
    mov QWORD [rsp+32], str_84
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_1
    mov QWORD [rsp+32], str_96
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_2
    mov QWORD [rsp+32], str_92
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_2
    mov QWORD [rsp+32], str_52
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_2
    mov QWORD [rsp+32], str_78
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_2
    mov QWORD [rsp+32], str_85
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_2
    mov QWORD [rsp+32], str_60
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_3
    mov QWORD [rsp+32], str_64
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_3
    mov QWORD [rsp+32], str_58
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_3
    mov QWORD [rsp+32], str_70
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_3
    mov QWORD [rsp+32], str_50
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_5_3
    jmp case_switch_5_4
    add rsp, 56
    case_switch_5_0:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    jmp switch_end_switch_5
    case_switch_5_1:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    jmp switch_end_switch_5
    case_switch_5_2:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    jmp switch_end_switch_5
    case_switch_5_3:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    jmp switch_end_switch_5
    case_switch_5_4:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    jmp switch_end_switch_5
    switch_end_switch_5:
    func_end__home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Expression_attach progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Expression_attach
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Expression_attach
_home_gx_Desktop_tiny_selfhost_parser_Expression_attach:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_99
    if_99:
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Expression_attach
    end_if_99:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isOp
; condition
    test RAX, RAX
    jz end_if_100
    and_mid_10:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+56]
; left operand
    cmp RAX, 0
    jne end_if_100
    if_100:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-56]
    mov QWORD[RBX+56], RAX
; 设置变量self.right
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    je end_if_101
    if_101:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-48]
    mov QWORD[RBX+72], RAX
; 设置变量n.father
    end_if_101:
    end_if_100:
    func_end__home_gx_Desktop_tiny_selfhost_parser_Expression_attach:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
_home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-88], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov QWORD [rbp-80+0], 0
    mov QWORD [rbp-80+8], 0
    ; 零值结构体 out
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    je end_if_102
    and_mid_12:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isOp
; condition
    test RAX, RAX
    jz end_if_102
    and_mid_11:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
; left operand
    cmp RAX, 0
    jne end_if_102
    if_102:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Expression_attach
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isOp
; condition
    test RAX, RAX
    jz end_if_103
    if_103:
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-80], RAX
; 设置变量out.r
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量out.t
    mov RAX, QWORD [rbp-80]
    mov QWORD [rbp-104+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rbp-104+8], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+8], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    end_if_103:
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-80], RAX
; 设置变量out.r
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-72], RAX
; 设置变量out.t
    mov RAX, QWORD [rbp-80]
    mov QWORD [rbp-104+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rbp-104+8], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+8], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    end_if_102:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-80], RAX
; 设置变量out.r
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量out.t
    mov RAX, QWORD [rbp-80]
    mov QWORD [rbp-104+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rbp-104+8], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-88]; 恢复返回槽地址
    mov RAX, QWORD [rbp-104]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10+8], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    func_end__home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_newLeafNum progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_newLeafNum
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_newLeafNum
_home_gx_Desktop_tiny_selfhost_parser_newLeafNum:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RDI, 144
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-56], RBX
; 设置变量e
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprNum]
    mov QWORD[RBX+48], RAX
; 设置变量e.kind
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, QWORD [RBP-48]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+48]
    mov QWORD[RBX+80], RAX
; 设置变量e.num
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, QWORD [RBP-48]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量e.val
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_newLeafNum
    func_end__home_gx_Desktop_tiny_selfhost_parser_newLeafNum:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_newLeafVar progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_newLeafVar
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_newLeafVar
_home_gx_Desktop_tiny_selfhost_parser_newLeafVar:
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
    mov RDI, 144
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量e
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprVar]
    mov QWORD[RBX+48], RAX
; 设置变量e.kind
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-64]
    mov QWORD [RBX+96+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [RBX+96+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [RBX+96+16], RAX
; 设置变量e.name
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    sub rsp, 16; register args buffer
    lea RAX, [rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    mov RAX, QWORD [RBP-112]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [RBP-112+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [RBP-112+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量e.val
    mov RAX, QWORD[rbp-72]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_newLeafVar
    func_end__home_gx_Desktop_tiny_selfhost_parser_newLeafVar:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_newCallExpr progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_newCallExpr
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_newCallExpr
_home_gx_Desktop_tiny_selfhost_parser_newCallExpr:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    mov RDI, 144
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-96], RBX
; 设置变量e
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprCall]
    mov QWORD[RBX+48], RAX
; 设置变量e.kind
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-64]
    mov QWORD [RBX+96+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [RBX+96+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [RBX+96+16], RAX
; 设置变量e.name
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-88]
    mov QWORD [RBX+120+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [RBX+120+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [RBX+120+16], RAX
; 设置变量e.callArgs
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    sub rsp, 16; register args buffer
    lea RAX, [rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    mov RAX, QWORD [RBP-128]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [RBP-128+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [RBP-128+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量e.val
    mov RAX, QWORD[rbp-96]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_newCallExpr
    func_end__home_gx_Desktop_tiny_selfhost_parser_newCallExpr:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_isExprStop progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_isExprStop
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_isExprStop
_home_gx_Desktop_tiny_selfhost_parser_isExprStop:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_104
    if_104:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_104:
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_105
    if_105:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_105:
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-48]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; condition
    test RAX, RAX
    jz end_if_106
    if_106:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_106:
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; right operand
    cmp R12, RCX
    jne end_if_107
    if_107:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_63
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_108
    if_108:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_108:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_57
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_109
    if_109:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_109:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_91
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_110
    if_110:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_110:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_99
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_111
    if_111:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_111:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_74
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_112
    if_112:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    end_if_112:
    end_if_107:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop
    func_end__home_gx_Desktop_tiny_selfhost_parser_isExprStop:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-56]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov QWORD [rsp+24], 0
; 参数3
    mov QWORD [rsp+32], 1
; 参数4
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    mov R8, QWORD [rsp+32]; 装载参数4
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-80]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    mov RAX, QWORD [RBP-80]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [RBP-80+8]
    mov RAX, QWORD [RBP-80+16]
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    mov QWORD [rbp-80], R8; 保存参数2到栈
    mov QWORD[rbp-88], 0
; 设置变量nodeName
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-96], RAX
; 设置变量lp
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_113
    if_113:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-120+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [rbp-120+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [rbp-120+16], RAX
; 设置变量args
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-120]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-120+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-120+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newCallExpr
    mov QWORD[rbp-88], RAX
; 设置变量nodeName
    jmp end_if_113
    else_if_113:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newLeafVar
    mov QWORD[rbp-88], RAX
; 设置变量nodeName
    end_if_113:
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+16], RBX
; 参数2
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+24], RBX
; 参数3
    mov QWORD [rsp+32], 0
; 参数4
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    mov R8, QWORD [rsp+32]; 装载参数4
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 424; 分配局部变量空间(424字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov QWORD [rbp-72], RCX; 保存参数3到栈
    mov BYTE [rbp-80], R8B; 保存参数4到栈
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-88], RAX
; 设置变量root
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-96], RAX
; 设置变量top
    mov QWORD [rbp-120], 0
    mov QWORD [rbp-120+8], 0
    mov QWORD [rbp-120+16], 0; 空容器
; 设置变量stack
    movzx RAX, BYTE[rbp-80]
    mov BYTE[rbp-121], al
; 设置变量expectOperand
    mov BYTE[rbp-122], 0
; 设置变量done




    for_25: ; for循环开始
    movzx RAX, BYTE[rbp-122]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz for_25_end
    for_25_body:


    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-130], RAX
; 设置变量tok
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    jl end_if_114
    and_mid_13:
    mov RBX, QWORD [RBP-130]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jl end_if_114
    if_114:
    mov BYTE[rbp-122], 1
; 设置变量done
    end_if_114:
    movzx RAX, BYTE[rbp-122]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_115
    and_mid_14:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-130]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isExprStop
; condition
    test RAX, RAX
    jz end_if_115
    if_115:
    mov BYTE[rbp-122], 1
; 设置变量done
    end_if_115:
    movzx RAX, BYTE[rbp-122]
; condition
    test RAX, RAX
    jz end_if_116
    if_116:
    jmp for_25_end
    end_if_116:
    mov RBX, QWORD [RBP-130]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; switch target
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NUMBER]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_6_0
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_6_1
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_6_2
    jmp case_switch_6_3
    case_switch_6_0:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-130]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newLeafNum
    mov QWORD[rbp-138], RAX
; 设置变量n
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-138]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-416]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-154+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-154+8], RAX
; 设置变量__ar
    mov RAX, QWORD[rbp-154]
    mov QWORD[rbp-88], RAX
; 设置变量root
    mov RAX, QWORD[rbp-146]
    mov QWORD[rbp-96], RAX
; 设置变量top
    mov BYTE[rbp-121], 0
; 设置变量expectOperand
    jmp switch_end_switch_6
    case_switch_6_1:
    movzx RAX, BYTE[rbp-121]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz else_if_117
    if_117:
    mov BYTE[rbp-122], 1
; 设置变量done
    jmp end_if_117
    else_if_117:
    lea R10, [rbp-416]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-178+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-178+8], RAX
    mov RAX, QWORD [RBP-416+16]
    mov QWORD [rbp-178+16], RAX
; 设置变量name
    mov QWORD[rbp-186], 0
; 设置变量nodeName
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-194], RAX
; 设置变量lp
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-194]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_118
    if_118:
    lea R10, [rbp-416]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-218+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-218+8], RAX
    mov RAX, QWORD [RBP-416+16]
    mov QWORD [rbp-218+16], RAX
; 设置变量args
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-178]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-178+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-178+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-218]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-218+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-218+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newCallExpr
    mov QWORD[rbp-186], RAX
; 设置变量nodeName
    jmp end_if_118
    else_if_118:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-178]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-178+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-178+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newLeafVar
    mov QWORD[rbp-186], RAX
; 设置变量nodeName
    end_if_118:
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-186]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-416]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-234+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-234+8], RAX
; 设置变量__arN
    mov RAX, QWORD[rbp-234]
    mov QWORD[rbp-88], RAX
; 设置变量root
    mov RAX, QWORD[rbp-226]
    mov QWORD[rbp-96], RAX
; 设置变量top
    mov BYTE[rbp-121], 0
; 设置变量expectOperand
    end_if_117:
    jmp switch_end_switch_6
    case_switch_6_2:
    mov RBX, QWORD [RBP-130]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rbp-258+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rbp-258+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rbp-258+16], RAX
; 设置变量v
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-258]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_56
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz else_if_119
    if_119:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD [rbp-274+0], 0
    mov QWORD [rbp-274+8], 0
    ; 零值结构体 s
    mov RAX, QWORD[rbp-88]
    mov QWORD[rbp-274], RAX
; 设置变量s.r
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-266], RAX
; 设置变量s.t
    sub rsp, 32; register args buffer
    lea RAX, [rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-274]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-274+8]
    mov QWORD [rsp+8+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call std_slices_push__T__snap
    mov QWORD[rbp-88], 0
; 设置变量root
    mov QWORD[rbp-96], 0
; 设置变量top
    mov BYTE[rbp-121], 1
; 设置变量expectOperand
    jmp end_if_119
    else_if_119:
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-258]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_57
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz else_if_120
    if_120:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_len__T__snap
; left operand
    cmp RAX, 0
    jne else_if_121
    if_121:
    mov BYTE[rbp-122], 1
; 设置变量done
    jmp end_if_121
    else_if_121:
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RAX, QWORD[rbp-88]
    mov QWORD[rbp-282], RAX
; 设置变量sub
    sub rsp, 16; register args buffer
    lea RAX, [rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-416]; 大值返回槽地址
    call std_slices_pop__T__snap
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-298+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-298+8], RAX
; 设置变量p
    mov RAX, QWORD[rbp-298]
    mov QWORD[rbp-88], RAX
; 设置变量root
    mov RAX, QWORD[rbp-290]
    mov QWORD[rbp-96], RAX
; 设置变量top
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-282]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-416]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-314+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-314+8], RAX
; 设置变量__ar2
    mov RAX, QWORD[rbp-314]
    mov QWORD[rbp-88], RAX
; 设置变量root
    mov RAX, QWORD[rbp-306]
    mov QWORD[rbp-96], RAX
; 设置变量top
    mov BYTE[rbp-121], 0
; 设置变量expectOperand
    end_if_121:
    jmp end_if_120
    else_if_120:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-258]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim
; condition
    test RAX, RAX
    jz else_if_122
    and_mid_15:
    movzx RAX, BYTE[rbp-121]
; condition
    test RAX, RAX
    jz else_if_122
    if_122:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-258]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-416]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_unaryName
    mov RAX, QWORD [RBP-416]
    mov QWORD [rbp-338+0], RAX
    mov RAX, QWORD [RBP-416+8]
    mov QWORD [rbp-338+8], RAX
    mov RAX, QWORD [RBP-416+16]
    mov QWORD [rbp-338+16], RAX
; 设置变量op
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RDI, 144
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-346], RBX
; 设置变量node
    mov RBX, QWORD [RBP-346]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprUnaryOp]
    mov QWORD[RBX+48], RAX
; 设置变量node.kind
    mov RBX, QWORD [RBP-346]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-338]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [rbp-338+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [rbp-338+16]
    mov QWORD [RBX+16], RAX
; 设置变量node.op
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 0
    je else_if_123
    and_mid_17:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isOp
; condition
    test RAX, RAX
    jz else_if_123
    and_mid_16:
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
; left operand
    cmp RAX, 0
    jne else_if_123
    if_123:
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-346]
    mov QWORD[RBX+56], RAX
; 设置变量top.right
    mov RBX, QWORD [RBP-346]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-96]
    mov QWORD[RBX+72], RAX
; 设置变量node.father
    mov RAX, QWORD[rbp-346]
    mov QWORD[rbp-96], RAX
; 设置变量top
    jmp end_if_123
    else_if_123:
    mov RAX, QWORD[rbp-346]
    mov QWORD[rbp-88], RAX
; 设置变量root
    mov RAX, QWORD[rbp-346]
    mov QWORD[rbp-96], RAX
; 设置变量top
    end_if_123:
    mov BYTE[rbp-121], 1
; 设置变量expectOperand
    jmp end_if_122
    else_if_122:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-258]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    cmp RAX, 0
    sete al
    movzx RAX, al
; ||-chain leaf
    test RAX, RAX
    jnz if_124
    movzx RAX, BYTE[rbp-121]
; ||-chain leaf
    test RAX, RAX
    jnz if_124
    jz else_if_124
    if_124:
    mov BYTE[rbp-122], 1
; 设置变量done
    jmp end_if_124
    else_if_124:
    mov RDI, 48
    call std_memory_malloc
    mov R12, RAX; map staging
    mov QWORD [R12+32], 0
    mov QWORD [R12+40], 0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ops]
    mov QWORD [R12+0], RAX
    mov RAX, QWORD [rbp-258]
    mov QWORD [R12+8+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [R12+8+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [R12+8+16], RAX
    mov RAX, QWORD [R12+0]
    test RAX, RAX
    jz map_get_nil_3d06b01d8f00
    mov RDI, RAX
    mov RSI, QWORD [R12+8]
    mov RDX, QWORD [R12+16]
    mov RCX, QWORD [R12+24]
    lea R8, [R12+32]
    call std_maps_get__K__string
    jmp map_get_done_3d06b01d8f00
    map_get_nil_3d06b01d8f00:
    map_get_done_3d06b01d8f00:
    mov RAX, QWORD [R12+32]
    mov QWORD [rbp-356+0], RAX
    mov RAX, QWORD [R12+32+8]
    mov QWORD [rbp-356+8], RAX
    mov RDI, R12
    call std_memory_free
; 设置变量info2
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next




    for_26: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 0
    je for_26_end
    for_and_mid_2:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isOp
; condition
    test RAX, RAX
    jz for_26_end
    for_26_body:


    mov RDI, 48
    call std_memory_malloc
    mov R12, RAX; map staging
    mov QWORD [R12+32], 0
    mov QWORD [R12+40], 0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ops]
    mov QWORD [R12+0], RAX
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, RBX; copySlots base
    mov RAX, QWORD [RCX]
    mov QWORD [R12+8+0], RAX
    mov RAX, QWORD [RCX+8]
    mov QWORD [R12+8+8], RAX
    mov RAX, QWORD [RCX+16]
    mov QWORD [R12+8+16], RAX
    mov RAX, QWORD [R12+0]
    test RAX, RAX
    jz map_get_nil_3d06b01d9a40
    mov RDI, RAX
    mov RSI, QWORD [R12+8]
    mov RDX, QWORD [R12+16]
    mov RCX, QWORD [R12+24]
    lea R8, [R12+32]
    call std_maps_get__K__string
    jmp map_get_done_3d06b01d9a40
    map_get_nil_3d06b01d9a40:
    map_get_done_3d06b01d9a40:
    mov RAX, QWORD [R12+32]
    mov QWORD [rbp-366+0], RAX
    mov RAX, QWORD [R12+32+8]
    mov QWORD [rbp-366+8], RAX
    mov RDI, R12
    call std_memory_free
; 设置变量ti
    mov BYTE[rbp-367], 0
; 设置变量pop
    mov RAX, QWORD[rbp-366]
; left operand
    mov R13, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-356]
; right operand
    cmp R13, RCX
    jle end_if_125
    if_125:
    mov BYTE[rbp-367], 1
; 设置变量pop
    end_if_125:
    mov RAX, QWORD[rbp-366]
; left operand
    mov R13, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-356]
; right operand
    cmp R13, RCX
    jne end_if_126
    and_mid_18:
    movzx RAX, BYTE[rbp-348]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_126
    if_126:
    mov BYTE[rbp-367], 1
; 设置变量pop
    end_if_126:
    movzx RAX, BYTE[rbp-367]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_127
    if_127:
    jmp for_26_end
    end_if_127:
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+72]
    mov QWORD[rbp-96], RAX
; 设置变量top
    for_26_continue:


    jmp for_26; for循环
    for_26_end: ; for循环结束
    mov RDI, 144
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-375], RBX
; 设置变量node2
    mov RBX, QWORD [RBP-375]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_ExprBinOp]
    mov QWORD[RBX+48], RAX
; 设置变量node2.kind
    mov RBX, QWORD [RBP-375]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [rbp-258]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [rbp-258+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [rbp-258+16]
    mov QWORD [RBX+16], RAX
; 设置变量node2.op
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 0
    je else_if_128
    and_mid_20:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_isOp
; condition
    test RAX, RAX
    jz else_if_128
    and_mid_19:
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
; left operand
    cmp RAX, 0
    jne else_if_128
    if_128:
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-375]
    mov QWORD[RBX+56], RAX
; 设置变量top.right
    mov RBX, QWORD [RBP-375]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-96]
    mov QWORD[RBX+72], RAX
; 设置变量node2.father
    jmp end_if_128
    else_if_128:
    mov RBX, QWORD [RBP-375]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-88]
    mov QWORD[RBX+64], RAX
; 设置变量node2.left
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    je end_if_129
    if_129:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-375]
    mov QWORD[RBX+72], RAX
; 设置变量root.father
    end_if_129:
    mov RAX, QWORD[rbp-375]
    mov QWORD[rbp-88], RAX
; 设置变量root
    end_if_128:
    mov RAX, QWORD[rbp-375]
    mov QWORD[rbp-96], RAX
; 设置变量top
    mov BYTE[rbp-121], 1
; 设置变量expectOperand
    end_if_124:
    end_if_122:
    end_if_120:
    end_if_119:
    jmp switch_end_switch_6
    case_switch_6_3:
    mov BYTE[rbp-122], 1
; 设置变量done
    jmp switch_end_switch_6
    switch_end_switch_6:
    for_25_continue:


    jmp for_25; for循环
    for_25_end: ; for循环结束
    mov RAX, QWORD[rbp-88]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop:
    add rsp, 424; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-120], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], 0
    mov QWORD [rbp-72+8], 0
    mov QWORD [rbp-72+16], 0; 空容器
; 设置变量args
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-80], RAX
; 设置变量open
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_130
    if_130:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_123
    mov QWORD [rsp+0+8], 8
    mov QWORD [rsp+0+16], 8
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_130:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量t
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_131
    if_131:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RAX, QWORD [rbp-72]
    mov QWORD [rbp-144+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rbp-144+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rbp-144+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-120]; 恢复返回槽地址
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-136]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
    end_if_131:




    for_27: ; for循环开始


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], -1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    mov QWORD[rbp-96], RAX
; 设置变量e
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 0
    je end_if_132
    if_132:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Expression
    end_if_132:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-104], RAX
; 设置变量sep
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_133
    if_133:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-112], RAX
; 设置变量next
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_134
    if_134:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_27_end
    end_if_134:
    jmp for_27_continue
    end_if_133:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_135
    if_135:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_27_end
    end_if_135:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_117
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    for_27_continue:


    jmp for_27; for循环
    for_27_end: ; for循环结束
    mov RAX, QWORD [rbp-72]
    mov QWORD [rbp-144+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rbp-144+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rbp-144+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-120]; 恢复返回槽地址
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-136]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse
_home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_27
    mov QWORD [rsp+8+8], 2
    mov QWORD [rsp+8+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RBX, QWORD[rbp+-48]
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    mov RAX, QWORD [RBP-128]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [RBP-128+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [RBP-128+16]
    mov QWORD [RBX+16], RAX
; 设置变量self.name
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty
; condition
    test RAX, RAX
    jz end_if_136
    if_136:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_124
    mov QWORD [rsp+0+8], 18
    mov QWORD [rsp+0+16], 18
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_136:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_137
    if_137:
    mov QWORD[rbp-72], 0
; 设置变量depth




    for_28: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-80], RAX
; 设置变量t
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_138
    if_138:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量depth
    end_if_138:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_91
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_139
    if_139:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    sub QWORD[rbp-72], RBX
; 设置变量depth
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_140
    if_140:
    jmp for_28_end
    end_if_140:
    end_if_139:
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_141
    if_141:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_125
    mov QWORD [rsp+0+8], 32
    mov QWORD [rsp+0+16], 32
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_141:
    for_28_continue:


    jmp for_28; for循环
    for_28_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    end_if_137:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_142
    if_142:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, [rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs
    end_if_142:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-64]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_143
    and_mid_21:
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je end_if_143
    if_143:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_144
    if_144:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_56
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量rt




    for_29: ; for循环开始
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz for_29_end
    for_and_mid_3:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je for_29_end
    for_29_body:


    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_145
    if_145:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_63
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    jmp end_if_145
    else_if_145:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_145:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量rt
    for_29_continue:


    jmp for_29; for循环
    for_29_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_57
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    jmp end_if_144
    else_if_144:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_144:
    end_if_143:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    push str_126
    push 3
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp+-48]
    lea RCX, [RCX]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    push str_57
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+16], RAX
    mov QWORD [rsp+16+8], R9
    mov QWORD [rsp+16+16], R12
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-96], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-96]
    mov QWORD[RBX+8], RAX
; 设置变量p.ThisBlock
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_95
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    func_end__home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs
_home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX+24], 0
    mov QWORD [RBX+24+8], 0
    mov QWORD [RBX+24+16], 0; 空容器
; 设置变量self.args
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_56
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_146
    if_146:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs
    end_if_146:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-64], RAX
; 设置变量tok
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je end_if_147
    if_147:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_148
    if_148:
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs
    end_if_148:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_127
    mov QWORD [rsp+0+8], 13
    mov QWORD [rsp+0+16], 13
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_147:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD [RBP-64]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+0+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+0+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量firstArg
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Arg
    mov QWORD[rbp-80], 1
; 设置变量bracketCount




    for_30: ; for循环开始
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je for_30_end
    for_30_body:


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-64]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_149
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_149
    jne end_if_149
    if_149:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_128
    mov QWORD [rsp+0+8], 25
    mov QWORD [rsp+0+16], 25
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_149:
    sub rsp, 56; switch target spill
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_56
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_7_0
    mov QWORD [rsp+32], str_57
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_7_1
    mov QWORD [rsp+32], str_63
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_7_2
    mov QWORD [rsp+32], str_74
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_7_3
    jmp switch_end_switch_7
    add rsp, 56
    case_switch_7_0:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量bracketCount
    jmp switch_end_switch_7
    case_switch_7_1:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量bracketCount
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    jne end_if_150
    if_150:
    jmp switch_end_switch_7
    end_if_150:
    jmp switch_end_switch_7
    case_switch_7_2:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-88], RAX
; 设置变量nt
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je end_if_151
    if_151:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_127
    mov QWORD [rsp+0+8], 13
    mov QWORD [rsp+0+16], 13
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_151:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD [RBP-88]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+0+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+0+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-96], RBX
; 设置变量na
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Arg
    jmp switch_end_switch_7
    case_switch_7_3:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-104], RAX
; 设置变量tr
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 0
    jne end_if_152
    if_152:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_129
    mov QWORD [rsp+0+8], 13
    mov QWORD [rsp+0+16], 13
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_152:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_len__T__Arg
    mov RBX, 1
    mov QWORD[rbp-112], RAX
    sub QWORD[rbp-112], RBX
; 设置变量i




    for_31: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    jl for_31_end
    for_31_body:


    mov RAX, QWORD[rbp-112]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06b025aff0
    add RAX, QWORD [RBX+24+8]
    idx_norm_ok_3d06b025aff0:
    test RAX, RAX
    js idx_oob_3d06b025b0e0
    cmp QWORD [RBX+24+8], RAX
    jg idx_ok_3d06b025b0e0
    idx_oob_3d06b025b0e0:
    push RAX
    call _panic_index_oob
    idx_ok_3d06b025b0e0:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX+24]
    imul RAX, 8
    add RBX, RAX
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-120], RAX
; 设置变量a
    mov RBX, QWORD [RBP-120]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
; left operand
    cmp RAX, 0
    je end_if_153
    if_153:
    jmp for_31_end
    end_if_153:
    mov RBX, QWORD [RBP-120]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+24], RAX
; 设置变量a.typ
    mov RAX, QWORD[rbp-112]
    mov RBX, 1
    mov QWORD[rbp-112], RAX
    sub QWORD[rbp-112], RBX
; 设置变量i
    for_31_continue:


    jmp for_31; for循环
    for_31_end: ; for循环结束
    jmp switch_end_switch_7
    switch_end_switch_7:
    for_30_continue:


    jmp for_30; for循环
    for_30_end: ; for循环结束
    mov BYTE[rbp-121], 0
; 设置变量err
    mov QWORD[rbp-129], 0
; 设置变量i2
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_len__T__Arg
    mov QWORD[rbp-137], RAX
; 设置变量l2




    for_32: ; for循环开始
    mov RAX, QWORD[rbp-129]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-137]
; right operand
    cmp R12, RCX
    jge for_32_end
    for_32_body:


    mov RAX, QWORD[rbp-129]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_3d06b0268780
    add RAX, QWORD [RBX+24+8]
    idx_norm_ok_3d06b0268780:
    test RAX, RAX
    js idx_oob_3d06b0268870
    cmp QWORD [RBX+24+8], RAX
    jg idx_ok_3d06b0268870
    idx_oob_3d06b0268870:
    push RAX
    call _panic_index_oob
    idx_ok_3d06b0268870:
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX+24]
    imul RAX, 8
    add RBX, RAX
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-145], RAX
; 设置变量a2
    mov RBX, QWORD [RBP-145]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
; left operand
    cmp RAX, 0
    jne end_if_154
    if_154:
    mov BYTE[rbp-121], 1
; 设置变量err
    sub rsp, 32; register args buffer
    push str_130
    push 9
    sub rsp, 16; register args buffer
    mov RSI, QWORD[rbp+-48]
    lea RSI, [RSI]
    mov QWORD [rsp+0], RSI
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-192]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    push QWORD [RBP-192]
    push QWORD [RBP-192+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-192], RAX
    mov QWORD [RBP-192+8], R9
    mov QWORD [RBP-192+16], R12
    push QWORD [RBP-192]
    push QWORD [RBP-192+8]
    push str_131
    push 5
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-192], RAX
    mov QWORD [RBP-192+8], R9
    mov QWORD [RBP-192+16], R12
    push QWORD [RBP-192]
    push QWORD [RBP-192+8]
    mov RBX, QWORD [RBP-145]
    test RBX, RBX
    je _panic_nil_deref
    mov RDX, QWORD [RBX]
    push RDX
    mov RDX, QWORD [RBX+8]
    push RDX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-192], RAX
    mov QWORD [RBP-192+8], R9
    mov QWORD [RBP-192+16], R12
    push QWORD [RBP-192]
    push QWORD [RBP-192+8]
    push str_132
    push 10
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    end_if_154:
    mov RAX, QWORD[rbp-129]
    mov RBX, 1
    mov QWORD[rbp-129], RAX
    add QWORD[rbp-129], RBX
; 设置变量i2
    for_32_continue:


    jmp for_32; for循环
    for_32_end: ; for循环结束
    movzx RAX, BYTE[rbp-121]
; condition
    test RAX, RAX
    jz end_if_155
    if_155:
    sub rsp, 32; register args buffer
    push str_133
    push 17
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp+-48]
    lea RCX, [RCX]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-192]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    push QWORD [RBP-192]
    push QWORD [RBP-192+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_155:
    func_end__home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse
_home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_28
    mov QWORD [rsp+8+8], 3
    mov QWORD [rsp+8+16], 3
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-64]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_156
    if_156:
    mov QWORD[rbp-72], 0
; 设置变量paren
    mov QWORD[rbp-80], 0
; 设置变量semi
    mov QWORD[rbp-88], -1
; 设置变量stopPos
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-96], RAX
; 设置变量condStart
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-104], RAX
; 设置变量condEnd
    mov BYTE[rbp-105], 0
; 设置变量sawToken




    for_33: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-113], RAX
; 设置变量t
    mov RBX, QWORD [RBP-113]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_157
    if_157:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_134
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_157:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_158
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_158
    jz end_if_158
    if_158:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量paren
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_33_continue
    end_if_158:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_159
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_91
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_159
    jz end_if_159
    if_159:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jle end_if_160
    if_160:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    sub QWORD[rbp-72], RBX
; 设置变量paren
    end_if_160:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_33_continue
    end_if_159:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_161
    and_mid_22:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_161
    if_161:
    mov RBX, QWORD [RBP-113]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-88], RAX
; 设置变量stopPos
    jmp for_33_end
    end_if_161:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-113]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_76
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_162
    and_mid_23:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_162
    if_162:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量semi
    end_if_162:
    movzx RAX, BYTE[rbp-105]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_163
    if_163:
    mov RBX, QWORD [RBP-113]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-96], RAX
; 设置变量condStart
    mov BYTE[rbp-105], 1
; 设置变量sawToken
    end_if_163:
    mov RBX, QWORD [RBP-113]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+64]
    mov QWORD[rbp-104], RAX
; 设置变量condEnd
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    for_33_continue:


    jmp for_33; for循环
    for_33_end: ; for循环结束
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    jne end_if_164
    and_mid_24:
    movzx RAX, BYTE[rbp-105]
; condition
    test RAX, RAX
    jz end_if_164
    if_164:
    mov RAX, QWORD[rbp-96]
    mov qword [rbp], RAX
; 设置变量_
    mov RAX, QWORD[rbp-104]
    mov qword [rbp], RAX
; 设置变量_
    end_if_164:
    mov RAX, QWORD[rbp-88]
    mov qword [rbp], RAX
; 设置变量_
    end_if_156:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_135
    mov QWORD [rsp+16+8], 3
    mov QWORD [rsp+16+16], 3
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-121], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-121]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-121]
    mov QWORD[RBX+8], RAX
; 设置变量p.ThisBlock
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_95
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    func_end__home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse
_home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_29
    mov QWORD [rsp+8+8], 2
    mov QWORD [rsp+8+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov QWORD[rbp-64], 0
; 设置变量stopPos
    mov QWORD[rbp-72], 0
; 设置变量bracketCount
    mov QWORD [rbp-80+0], 0
    ; 零值结构体 tok




    for_34: ; for循环开始
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne for_34_body
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    je for_34_body
    jne for_34_end
    for_34_body:


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-80]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; condition
    test RAX, RAX
    jz end_if_165
    if_165:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_136
    mov QWORD [rsp+0+8], 24
    mov QWORD [rsp+0+16], 24
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_165:
    sub rsp, 56; switch target spill
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_56
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_8_0
    mov QWORD [rsp+32], str_57
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_8_1
    mov QWORD [rsp+32], str_95
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_8_2
    jmp switch_end_switch_8
    add rsp, 56
    case_switch_8_0:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量bracketCount
    jmp switch_end_switch_8
    case_switch_8_1:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    sub QWORD[rbp-72], RBX
; 设置变量bracketCount
    jmp switch_end_switch_8
    case_switch_8_2:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_166
    if_166:
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-64], RAX
; 设置变量stopPos
    end_if_166:
    jmp switch_end_switch_8
    switch_end_switch_8:
    for_34_continue:


    jmp for_34; for循环
    for_34_end: ; for循环结束
    mov RBX, QWORD[rbp+-48]
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    mov QWORD[RBX], RAX
; 设置变量self.cond
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_95
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_137
    mov QWORD [rsp+16+8], 2
    mov QWORD [rsp+16+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-88], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, qword [rbp-88]
    mov QWORD[RBX+8], RAX
; 设置变量p.ThisBlock
    func_end__home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse
_home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_30
    mov QWORD [rsp+8+8], 6
    mov QWORD [rsp+8+16], 6
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_167
    if_167:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next




    for_35: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-72], RAX
; 设置变量t
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_168
    if_168:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_35_end
    end_if_168:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_169
    if_169:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_138
    mov QWORD [rsp+0+8], 22
    mov QWORD [rsp+0+16], 22
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_169:
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-72]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; condition
    test RAX, RAX
    jz end_if_170
    if_170:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_35_continue
    end_if_170:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-80], RBX
; 设置变量ib
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, [rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_139
    mov QWORD [rsp+16+8], 6
    mov QWORD [rsp+16+16], 6
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    for_35_continue:


    jmp for_35; for循环
    for_35_end: ; for循环结束
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse
    end_if_167:
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, [rbp-56]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_139
    mov QWORD [rsp+16+8], 6
    mov QWORD [rsp+16+16], 6
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    func_end__home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne
_home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, [rbp-56]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
    func_end__home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
_home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je if_171
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; right operand
    cmp R12, RCX
    je if_171
    jne end_if_171
    if_171:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-72], RAX
; 设置变量t1
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量t2
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_STRING]
; right operand
    cmp R12, RCX
    jne end_if_172
    if_172:
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+16], RAX
; 设置变量self.Alias
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-88], RAX
; 设置变量s
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-88]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量self.Path
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
    end_if_172:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_140
    mov QWORD [rsp+0+8], 28
    mov QWORD [rsp+0+16], 28
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_171:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_STRING]
; right operand
    cmp R12, RCX
    jne end_if_173
    if_173:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-96], RAX
; 设置变量s
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-96]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量self.Path
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
    end_if_173:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_140
    mov QWORD [rsp+0+8], 28
    mov QWORD [rsp+0+16], 28
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    func_end__home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-104], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_89
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov QWORD [rbp-72], 0
    mov QWORD [rbp-72+8], 0
    mov QWORD [rbp-72+16], 0; 空容器
; 设置变量args
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok




    for_36: ; for循环开始
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_91
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz for_36_end
    for_36_body:


    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_174
    if_174:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_63
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    jmp for_36_continue
    end_if_174:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-88], RAX
; 设置变量tr
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_175
    if_175:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_141
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_175:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__TypeRef
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    for_36_continue:


    jmp for_36; for循环
    for_36_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_91
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RAX, QWORD [rbp-72]
    mov QWORD [rbp-128+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rbp-128+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rbp-128+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-104]; 恢复返回槽地址
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-120]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-112]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_56
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov QWORD [rbp-72], 0
    mov QWORD [rbp-72+8], 0
    mov QWORD [rbp-72+16], 0; 空容器
; 设置变量args
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok




    for_37: ; for循环开始
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz for_37_end
    for_37_body:


    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_176
    if_176:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_63
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    jmp for_37_continue
    end_if_176:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-88], RAX
; 设置变量at
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_177
    if_177:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_142
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_177:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__TypeRef
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    for_37_continue:


    jmp for_37; for循环
    for_37_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_57
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov QWORD [rbp-112], 0
    mov QWORD [rbp-112+8], 0
    mov QWORD [rbp-112+16], 0; 空容器
; 设置变量rets
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_178
    if_178:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_56
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok




    for_38: ; for循环开始
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_57
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz for_38_end
    for_38_body:


    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_179
    if_179:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    jmp for_38_continue
    end_if_179:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-120], RAX
; 设置变量rt
    mov RAX, QWORD[rbp-120]
; left operand
    cmp RAX, 0
    jne end_if_180
    if_180:
    jmp for_38_end
    end_if_180:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-120]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__TypeRef
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量tok
    for_38_continue:


    jmp for_38; for循环
    for_38_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_57
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    jmp end_if_178
    else_if_178:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-128], RAX
; 设置变量rt1
    mov RAX, QWORD[rbp-128]
; left operand
    cmp RAX, 0
    je end_if_181
    if_181:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__TypeRef
    end_if_181:
    end_if_178:
    mov RDI, 168
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov QWORD [RBX+144], RAX
    mov QWORD [RBX+152], RAX
    mov QWORD [RBX+160], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefFunc]
    mov QWORD [RBX+0], RCX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-72]
    mov QWORD [RBX+120+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [RBX+120+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [RBX+120+16], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-112]
    mov QWORD [RBX+144+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [RBX+144+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [RBX+144+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-56], RAX
; 设置变量tok
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_182
    if_182:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_182:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_58
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_183
    if_183:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_58
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-64], RAX
; 设置变量elem
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_184
    if_184:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_184:
    mov RDI, 168
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov QWORD [RBX+144], RAX
    mov QWORD [RBX+152], RAX
    mov QWORD [RBX+160], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefPointer]
    mov QWORD [RBX+0], RCX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-64]
    mov QWORD [RBX+72], RCX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_183:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; right operand
    cmp R12, RCX
    jne end_if_185
    and_mid_25:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_27
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_185
    if_185:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_27
    mov QWORD [rsp+8+8], 2
    mov QWORD [rsp+8+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_185:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_186
    if_186:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_89
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-56], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_91
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_187
    if_187:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_91
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-72], RAX
; 设置变量elem2
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_188
    if_188:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_188:
    mov RDI, 168
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov QWORD [RBX+144], RAX
    mov QWORD [RBX+152], RAX
    mov QWORD [RBX+160], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefSlice]
    mov QWORD [RBX+0], RCX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-72]
    mov QWORD [RBX+72], RCX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_187:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NUMBER]
; right operand
    cmp R12, RCX
    jne end_if_189
    if_189:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_atoi
    mov QWORD[rbp-80], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_91
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-88], RAX
; 设置变量elem3
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_190
    if_190:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_190:
    mov RDI, 168
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov QWORD [RBX+144], RAX
    mov QWORD [RBX+152], RAX
    mov QWORD [RBX+160], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefArray]
    mov QWORD [RBX+0], RCX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-88]
    mov QWORD [RBX+72], RCX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-80]
    mov QWORD [RBX+80], RCX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_189:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_143
    mov QWORD [rsp+0+8], 9
    mov QWORD [rsp+0+16], 9
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_186:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je end_if_191
    and_mid_26:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; right operand
    cmp R12, RCX
    je end_if_191
    if_191:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_191:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-176]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    mov RAX, QWORD [RBP-176]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [RBP-176+8]
    mov QWORD [rbp-112+8], RAX
    mov RAX, QWORD [RBP-176+16]
    mov QWORD [rbp-112+16], RAX
; 设置变量name
    sub rsp, 16; register args buffer
    lea RAX, [rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty
; condition
    test RAX, RAX
    jz end_if_192
    if_192:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_192:
    sub rsp, 16; register args buffer
    lea RAX, [rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Name_length
; left operand
    cmp RAX, 1
    jne end_if_193
    and_mid_27:
    sub rsp, 48; register args buffer
    sub rsp, 16; register args buffer
    lea RAX, [rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-176]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_first
    mov RAX, QWORD [RBP-176]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-176+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-176+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_144
    mov QWORD [rsp+24+8], 3
    mov QWORD [rsp+24+16], 3
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_193
    if_193:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-56], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_194
    if_194:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_89
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-120], RAX
; 设置变量kt
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_91
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-128], RAX
; 设置变量vt
    mov RAX, QWORD[rbp-120]
; left operand
    cmp RAX, 0
    je if_195
    mov RAX, QWORD[rbp-128]
; left operand
    cmp RAX, 0
    je if_195
    jne end_if_195
    if_195:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_195:
    mov RDI, 168
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov QWORD [RBX+144], RAX
    mov QWORD [RBX+152], RAX
    mov QWORD [RBX+160], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefMap]
    mov QWORD [RBX+0], RCX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-120]
    mov QWORD [RBX+88], RCX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rbp-128]
    mov QWORD [RBX+96], RCX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov RAX, RBX
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    end_if_194:
    end_if_193:
    mov RDI, 168
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov QWORD [RBX+96], RAX
    mov QWORD [RBX+104], RAX
    mov QWORD [RBX+112], RAX
    mov QWORD [RBX+120], RAX
    mov QWORD [RBX+128], RAX
    mov QWORD [RBX+136], RAX
    mov QWORD [RBX+144], RAX
    mov QWORD [RBX+152], RAX
    mov QWORD [RBX+160], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_parser_TypeRefNamed]
    mov QWORD [RBX+0], RCX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-112]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [RBX+24+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-136], RBX
; 设置变量tr
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-56], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_196
    if_196:
    mov RBX, QWORD [RBP-136]
    test RBX, RBX
    je _panic_nil_deref
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-176]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs
    mov RAX, QWORD [RBP-176]
    mov QWORD [RBX+48+0], RAX
    mov RAX, QWORD [RBP-176+8]
    mov QWORD [RBX+48+8], RAX
    mov RAX, QWORD [RBP-176+16]
    mov QWORD [RBX+48+16], RAX
; 设置变量tr.genericArgs
    end_if_196:
    mov RAX, QWORD[rbp-136]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_newParser progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_newParser
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_newParser
_home_gx_Desktop_tiny_selfhost_parser_newParser:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RDI, 72
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-48]
    mov QWORD [RBX+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-56], RBX
; 设置变量r
    mov RDI, 8
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], 0
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-64], RBX
; 设置变量fb
    mov RDI, 96
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov QWORD [RBX+56], RAX
    mov QWORD [RBX+64], RAX
    mov QWORD [RBX+72], RAX
    mov QWORD [RBX+80], RAX
    mov QWORD [RBX+88], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量root
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RDI, 8
    call std_memory_malloc
    mov R12, RAX; save data_ptr
    mov RAX, QWORD [rbp-64]
    mov QWORD [R12+0], RAX
    mov QWORD [RBX+8], R12
    lea RCX, [rel __vtable_FileBlock_Block]
    mov QWORD [RBX], RCX
    ; box FileBlock → Block
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-72]
    mov QWORD[RBX], RAX
; 设置变量r.Block
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-72]
    mov QWORD[RBX+8], RAX
; 设置变量r.ThisBlock
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD[RBX+24], 0
; 设置变量r.Reporter
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD QWORD[RBX+48], 0
    mov QWORD [RBX+48+8], 0
    mov QWORD [RBX+48+16], 0
; 设置变量r.File
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_newParser
    func_end__home_gx_Desktop_tiny_selfhost_parser_newParser:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_report progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_report
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_report
_home_gx_Desktop_tiny_selfhost_parser_Parser_report:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov RAX, [rbp+16]; 保存栈参数3槽0到栈
    mov [rbp-104], RAX
    mov RAX, [rbp+24]; 保存栈参数3槽1到栈
    mov [rbp-96], RAX
    mov RAX, [rbp+32]; 保存栈参数3槽2到栈
    mov [rbp-88], RAX
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-80], RDX; 保存参数2槽0到栈
    mov QWORD [rbp-72], RCX; 保存参数2槽1到栈
    mov QWORD [rbp-64], R8; 保存参数2槽2到栈
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
; left operand
    cmp RAX, 0
    je end_if_197
    if_197:
    mov QWORD[rbp-112], 0
; 设置变量line
    mov QWORD[rbp-120], 0
; 设置变量col
    mov QWORD[rbp-128], 0
; 设置变量off
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
; left operand
    cmp RAX, 0
    je end_if_198
    if_198:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+48]
    mov QWORD[rbp-112], RAX
; 设置变量line
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-120], RAX
; 设置变量col
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+40]
    mov QWORD[rbp-128], RAX
; 设置变量off
    end_if_198:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0], RAX
; 参数0
    sub rsp, 8; align stack for stack args
    push QWORD [rbp-104+16]
    push QWORD [rbp-104+8]
    push QWORD [rbp-104+0]
; 参数8
    mov RBX, QWORD[rbp+-48]
    mov RBX, QWORD [RBX+32]
    push RBX
; 参数7
    mov RBX, QWORD[rbp+-48]
    mov RBX, QWORD [RBX+24]
    push RBX
; 参数6
    push QWORD[rbp-128]
; 参数5
    push QWORD[rbp-120]
; 参数4
    push QWORD[rbp-112]
; 参数3
    mov RBX, QWORD[rbp+-48]
    push QWORD [RBX+48+16]
    push QWORD [RBX+48+8]
    push QWORD [RBX+48+0]
; 参数2
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-80]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_byCode
    add rsp, 96; clean stack args
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_Reporter_add
    end_if_197:
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_report:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_errorDiag progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_errorDiag
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_errorDiag
_home_gx_Desktop_tiny_selfhost_parser_errorDiag:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov RAX, [rbp+16]; 保存栈参数2槽0到栈
    mov [rbp-96], RAX
    mov RAX, [rbp+24]; 保存栈参数2槽1到栈
    mov [rbp-88], RAX
    mov RAX, [rbp+32]; 保存栈参数2槽2到栈
    mov [rbp-80], RAX
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    sub rsp, 8; align stack for stack args
    push QWORD [rbp-96+16]
    push QWORD [rbp-96+8]
    push QWORD [rbp-96+0]
; 参数3
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_ERROR]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+16+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+16+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+16+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_report
    add rsp, 32; clean stack args
    func_end__home_gx_Desktop_tiny_selfhost_parser_errorDiag:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_next progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_next
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_next
_home_gx_Desktop_tiny_selfhost_parser_Parser_next:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 248; 分配局部变量空间(248字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24]
; left operand
    cmp RAX, 0
    je end_if_199
    if_199:
    mov RBX, QWORD[rbp+-48]
    movzx RAX, BYTE [RBX+73]
; condition
    test RAX, RAX
    jz end_if_200
    if_200:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    end_if_200:
    end_if_199:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-56], RAX
; 设置变量tok
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; right operand
    cmp R12, RCX
    jne end_if_201
    if_201:
    sub rsp, 56; switch target spill
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_76
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_9_0
    mov QWORD [rsp+32], str_9
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_9_0
    mov QWORD [rsp+32], str_45
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_9_0
    jmp switch_end_switch_9
    add rsp, 56
    case_switch_9_0:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_9
    switch_end_switch_9:
    end_if_201:
    sub rsp, 32; register args buffer
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-240]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_string
    mov RAX, QWORD [RBP-240]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-240+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-240+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; right operand
    cmp R12, RCX
    jne end_if_202
    if_202:
    sub rsp, 56; switch target spill
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_27
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_0
    mov QWORD [rsp+32], str_29
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_1
    mov QWORD [rsp+32], str_42
    mov QWORD [rsp+32+8], 3
    mov QWORD [rsp+32+16], 3
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_2
    mov QWORD [rsp+32], str_17
    mov QWORD [rsp+32+8], 5
    mov QWORD [rsp+32+16], 5
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_2
    mov QWORD [rsp+32], str_32
    mov QWORD [rsp+32+8], 3
    mov QWORD [rsp+32+16], 3
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_2
    mov QWORD [rsp+32], str_30
    mov QWORD [rsp+32+8], 6
    mov QWORD [rsp+32+16], 6
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_3
    mov QWORD [rsp+32], str_35
    mov QWORD [rsp+32+8], 3
    mov QWORD [rsp+32+16], 3
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_4
    mov QWORD [rsp+32], str_36
    mov QWORD [rsp+32+8], 6
    mov QWORD [rsp+32+16], 6
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_4
    mov QWORD [rsp+32], str_14
    mov QWORD [rsp+32+8], 5
    mov QWORD [rsp+32+16], 5
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_5
    mov QWORD [rsp+32], str_18
    mov QWORD [rsp+32+8], 8
    mov QWORD [rsp+32+16], 8
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_5
    mov QWORD [rsp+32], str_28
    mov QWORD [rsp+32+8], 3
    mov QWORD [rsp+32+16], 3
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_6
    mov QWORD [rsp+32], str_37
    mov QWORD [rsp+32+8], 6
    mov QWORD [rsp+32+16], 6
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_7
    mov QWORD [rsp+32], str_41
    mov QWORD [rsp+32+8], 4
    mov QWORD [rsp+32+16], 4
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_10_8
    jmp switch_end_switch_10
    add rsp, 56
    case_switch_10_0:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-64], RBX
; 设置变量f
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_1:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量i
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_2:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-80], RBX
; 设置变量v
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+16+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+16+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+16+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_3:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-88], RBX
; 设置变量ib
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_4:
    mov RDI, 24
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-96], RBX
; 设置变量rb
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_5:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_6:
    mov RDI, 8
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], 0
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-104], RBX
; 设置变量fb
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_7:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-112], RBX
; 设置变量sb
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    case_switch_10_8:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    jmp switch_end_switch_10
    switch_end_switch_10:
    end_if_202:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    jne end_if_203
    if_203:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-240]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    mov RAX, QWORD [RBP-240]
    mov QWORD [rbp-136+0], RAX
    mov RAX, QWORD [RBP-240+8]
    mov QWORD [rbp-136+8], RAX
    mov RAX, QWORD [RBP-240+16]
    mov QWORD [rbp-136+16], RAX
; 设置变量name
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-144], RAX
; 设置变量nt
    mov RBX, QWORD [RBP-144]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rbp-168+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rbp-168+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rbp-168+16], RAX
; 设置变量v
    mov RBX, QWORD [RBP-144]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_204
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-144]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_204
    jz else_if_204
    if_204:
    sub rsp, 8; align stack for stack args
    sub rsp, 16; register args buffer
    lea RAX, [rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-240]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    push QWORD [RBP-240+16]
    push QWORD [RBP-240+8]
    push QWORD [RBP-240]
; 参数2
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_145
    mov QWORD [rsp+8+8], 5
    mov QWORD [rsp+8+16], 5
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_errorDiag
    add rsp, 32; clean stack args
    jmp end_if_204
    else_if_204:
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_81
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_75
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_62
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_66
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_59
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_73
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_51
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_93
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_54
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_97
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_79
    mov QWORD [rsp+24+8], 3
    mov QWORD [rsp+24+16], 3
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_86
    mov QWORD [rsp+24+8], 3
    mov QWORD [rsp+24+16], 3
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_61
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_65
    mov QWORD [rsp+24+8], 2
    mov QWORD [rsp+24+16], 2
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-168]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-168+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-168+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_74
    mov QWORD [rsp+24+8], 1
    mov QWORD [rsp+24+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_205
    jz else_if_205
    if_205:
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-176], RBX
; 设置变量vb
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-176]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD [rbp-136]
    mov QWORD [rsp+16+0], RAX
    mov RAX, QWORD [rbp-136+8]
    mov QWORD [rsp+16+8], RAX
    mov RAX, QWORD [rbp-136+16]
    mov QWORD [rsp+16+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName
    jmp end_if_205
    else_if_205:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_56
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_206
    if_206:
    mov RDI, 56
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov QWORD [RBX+48], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-184], RBX
; 设置变量cb
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-184]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD [rbp-136]
    mov QWORD [rsp+16+0], RAX
    mov RAX, QWORD [rbp-136+8]
    mov QWORD [rsp+16+8], RAX
    mov RAX, QWORD [rbp-136+16]
    mov QWORD [rsp+16+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName
    jmp end_if_206
    else_if_206:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-136]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-136+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-136+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov QWORD [rsp+32], -1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName
    mov QWORD[rbp-192], RAX
; 设置变量e
    mov RAX, QWORD[rbp-192]
; left operand
    cmp RAX, 0
    je end_if_207
    if_207:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-192]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_146
    mov QWORD [rsp+16+8], 4
    mov QWORD [rsp+16+16], 4
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    end_if_207:
    end_if_206:
    end_if_205:
    end_if_204:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    end_if_203:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; right operand
    cmp R12, RCX
    jne end_if_208
    and_mid_28:
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-56]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; condition
    test RAX, RAX
    jz end_if_208
    if_208:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    end_if_208:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_99
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_209
    if_209:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_99
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+8]
; left operand
    cmp RAX, 0
    je end_if_210
    and_mid_29:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+56]
; left operand
    cmp RAX, 0
    je end_if_210
    if_210:
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+56]
    mov QWORD[RBX+8], RAX
; 设置变量self.ThisBlock
    end_if_210:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    end_if_209:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_211
    if_211:
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_95
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov QWORD[rbp-200], 1
; 设置变量depth




    for_39: ; for循环开始
    mov RAX, QWORD[rbp-200]
; left operand
    cmp RAX, 0
    jle for_39_end
    for_39_body:


    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-208], RAX
; 设置变量t
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-208]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_212
    if_212:
    mov RAX, QWORD[rbp-200]
    mov RBX, 1
    mov QWORD[rbp-200], RAX
    add QWORD[rbp-200], RBX
; 设置变量depth
    end_if_212:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-208]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_99
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_213
    if_213:
    mov RAX, QWORD[rbp-200]
    mov RBX, 1
    mov QWORD[rbp-200], RAX
    sub QWORD[rbp-200], RBX
; 设置变量depth
    end_if_213:
    mov RBX, QWORD [RBP-208]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_214
    if_214:
    jmp for_39_end
    end_if_214:
    for_39_continue:


    jmp for_39; for循环
    for_39_end: ; for循环结束
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    end_if_211:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
    cmp RAX, RBX
    sete al
    movzx RAX, al
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_next:
    add rsp, 248; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse
_home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX], 0
    mov QWORD [RBX+8], 0
    mov QWORD [RBX+16], 0; 空容器
; 设置变量self.Values
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-64], RAX
; 设置变量tok
    mov RAX, QWORD[rbp-64]
    mov qword [rbp], RAX
; 设置变量_




    for_40: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-72], RAX
; 设置变量t
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_215
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-72]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_215
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_99
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_215
    jz end_if_215
    if_215:
    jmp for_40_end
    end_if_215:
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RBX, QWORD [RBX+16]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD[rbp-80], RAX
; 设置变量stopPos




    for_41: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量pt
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_216
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-88]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_216
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_99
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_216
    jz end_if_216
    if_216:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-80], RAX
; 设置变量stopPos
    jmp for_41_end
    end_if_216:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_217
    if_217:
    jmp for_41_end
    end_if_217:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RBX, QWORD [RBX+16]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD[rbp-80], RAX
; 设置变量stopPos
    for_41_continue:


    jmp for_41; for循环
    for_41_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    mov QWORD[rbp-96], RAX
; 设置变量e
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 0
    je end_if_218
    if_218:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Expression
    end_if_218:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-104], RAX
; 设置变量sep
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_219
    if_219:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_40_continue
    end_if_219:
    jmp for_40_end
    for_40_continue:


    jmp for_40; for循环
    for_40_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_147
    mov QWORD [rsp+16+8], 6
    mov QWORD [rsp+16+16], 6
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    func_end__home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse
_home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_37
    mov QWORD [rsp+8+8], 6
    mov QWORD [rsp+8+16], 6
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    jne else_if_220
    if_220:
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBP-64]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+16], RAX
; 设置变量self.name
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    jmp end_if_220
    else_if_220:
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX], 0
    mov QWORD [RBX+8], 0
    mov QWORD [RBX+16], 0
; 设置变量self.name
    end_if_220:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody
    func_end__home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody
_home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_221
    if_221:
    mov QWORD[rbp-72], 0
; 设置变量depth




    for_42: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-80], RAX
; 设置变量t
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_222
    if_222:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量depth
    end_if_222:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_91
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_223
    if_223:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    sub QWORD[rbp-72], RBX
; 设置变量depth
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_224
    if_224:
    jmp for_42_end
    end_if_224:
    end_if_223:
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_225
    if_225:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_148
    mov QWORD [rsp+0+8], 26
    mov QWORD [rsp+0+16], 26
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_225:
    for_42_continue:


    jmp for_42; for循环
    for_42_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    end_if_221:
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-64]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_226
    if_226:
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    push str_149
    push 7
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    push RBX
    mov RBX, QWORD [RCX+8]
    push RBX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-176], RAX
    mov QWORD [RBP-176+8], R9
    mov QWORD [RBP-176+16], R12
    push QWORD [RBP-176]
    push QWORD [RBP-176+8]
    push str_57
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+16], RAX
    mov QWORD [rsp+16+8], R9
    mov QWORD [rsp+16+16], R12
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-88], RAX
; 设置变量n1
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody
    end_if_226:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_95
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX+24], 0
    mov QWORD [RBX+24+8], 0
    mov QWORD [RBX+24+16], 0; 空容器
; 设置变量self.fields
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    push str_149
    push 7
    mov RCX, QWORD[rbp+-48]
    mov RBX, QWORD [RCX]
    push RBX
    mov RBX, QWORD [RCX+8]
    push RBX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-176], RAX
    mov QWORD [RBP-176+8], R9
    mov QWORD [RBP-176+16], R12
    push QWORD [RBP-176]
    push QWORD [RBP-176+8]
    push str_57
    push 1
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+16], RAX
    mov QWORD [rsp+16+8], R9
    mov QWORD [rsp+16+16], R12
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-96], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-96]
    mov QWORD[RBX+8], RAX
; 设置变量p.ThisBlock




    for_43: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_99
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_227
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_227
    jne end_if_227
    if_227:
    jmp for_43_end
    end_if_227:
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-64]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_228
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_228
    jz end_if_228
    if_228:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_43_continue
    end_if_228:
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    jne end_if_229
    if_229:
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rbp-120+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rbp-120+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rbp-120+16], RAX
; 设置变量fname
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-128], RAX
; 设置变量t2
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_74
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz else_if_230
    if_230:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-136], RAX
; 设置变量tr
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, 32
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-120]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [rbp-120+8]
    mov QWORD [RBX+0+8], RAX
    mov RAX, QWORD [rbp-120+16]
    mov QWORD [RBX+0+16], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-136]
    mov QWORD [RBX+24], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Field
    jmp end_if_230
    else_if_230:
    mov RBX, QWORD [RBP-128]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je if_231
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_58
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_231
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_89
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; ||-chain leaf
    test RAX, RAX
    jnz if_231
    jz else_if_231
    if_231:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[rbp-144], RAX
; 设置变量tr2
    mov RAX, QWORD[rbp-144]
; left operand
    cmp RAX, 0
    je end_if_232
    if_232:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, 32
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-120]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [rbp-120+8]
    mov QWORD [RBX+0+8], RAX
    mov RAX, QWORD [rbp-120+16]
    mov QWORD [RBX+0+16], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD[rbp-144]
    mov QWORD [RBX+24], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Field
    end_if_232:
    jmp end_if_231
    else_if_231:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX+24]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, 32
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov RBX, QWORD [RSP]
    mov RAX, QWORD [rbp-120]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [rbp-120+8]
    mov QWORD [RBX+0+8], RAX
    mov RAX, QWORD [rbp-120+16]
    mov QWORD [RBX+0+16], RAX
    mov RBX, QWORD [RSP]
    mov QWORD [RBX+24], 0
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_push__T__Field
    end_if_231:
    end_if_230:
    jmp for_43_continue
    end_if_229:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    for_43_continue:


    jmp for_43; for循环
    for_43_end: ; for循环结束
    func_end__home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl
_home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_41
    mov QWORD [rsp+8+8], 4
    mov QWORD [rsp+8+16], 4
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-56], RAX
; 设置变量nameTok
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NAME]
; right operand
    cmp R12, RCX
    je end_if_233
    if_233:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_150
    mov QWORD [rsp+0+8], 14
    mov QWORD [rsp+0+16], 14
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_233:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量tok
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_KEYWORD]
; right operand
    cmp R12, RCX
    jne end_if_234
    and_mid_30:
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_37
    mov QWORD [rsp+24+8], 6
    mov QWORD [rsp+24+16], 6
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_eq
; condition
    test RAX, RAX
    jz end_if_234
    if_234:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RDI, 48
    call std_memory_malloc
    push RAX; save new obj
    mov RBX, QWORD [RSP]
    mov RAX, 0
    mov QWORD [RBX+0], RAX
    mov QWORD [RBX+8], RAX
    mov QWORD [RBX+16], RAX
    mov QWORD [RBX+24], RAX
    mov QWORD [RBX+32], RAX
    mov QWORD [RBX+40], RAX
    mov RBX, QWORD [RSP]
    mov RCX, QWORD [RBP-56]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+24]
    mov QWORD [RBX+0+0], RAX
    mov RAX, QWORD [RCX+24+8]
    mov QWORD [RBX+0+8], RAX
    mov RAX, QWORD [RCX+24+16]
    mov QWORD [RBX+0+16], RAX
    mov RBX, QWORD [RSP]
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量sb
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody
    jmp func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl
    end_if_234:




    for_44: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-80], RAX
; 设置变量t
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_235
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-80]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_235
    jz end_if_235
    if_235:
    jmp for_44_end
    end_if_235:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_236
    if_236:
    mov QWORD[rbp-88], 0
; 设置变量depth




    for_45: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov QWORD[rbp-96], RAX
; 设置变量x
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_95
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_237
    if_237:
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量depth
    end_if_237:
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_99
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_238
    if_238:
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    sub QWORD[rbp-88], RBX
; 设置变量depth
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_239
    if_239:
    jmp for_45_end
    end_if_239:
    end_if_238:
    mov RBX, QWORD [RBP-96]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    jne end_if_240
    if_240:
    jmp for_45_end
    end_if_240:
    for_45_continue:


    jmp for_45; for循环
    for_45_end: ; for循环结束
    jmp for_44_end
    end_if_236:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    for_44_continue:


    jmp for_44; for循环
    for_44_end: ; for循环结束
    func_end__home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody
_home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov BYTE [rbp-64], DL; 保存参数2到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-72], RAX
; 设置变量tok
    sub rsp, 32; register args buffer
    push str_151
    push 2
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-72]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_string
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    sub rsp, 48; register args buffer
    mov RBX, QWORD[rbp-72]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RBX
; 参数1
    mov QWORD [rsp+16], str_74
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_241
    if_241:
    movzx RAX, BYTE[rbp-64]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_242
    if_242:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_152
    mov QWORD [rsp+0+8], 48
    mov QWORD [rsp+0+16], 48
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_242:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], str_74
    mov QWORD [rsp+8+8], 1
    mov QWORD [rsp+8+16], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RBX, QWORD[rbp+-48]
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    mov QWORD[RBX+24], RAX
; 设置变量self.typ
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-72], RAX
; 设置变量tok
    end_if_241:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
; right operand
    cmp R12, RCX
    je end_if_243
    if_243:
    sub rsp, 32; register args buffer
    push str_153
    push 51
    mov RDX, QWORD [RBP-72]
    test RDX, RDX
    je _panic_nil_deref
    mov RCX, QWORD [RDX+24]
    push RCX
    mov RCX, QWORD [RDX+24+8]
    push RCX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    push str_154
    push 6
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_243:
    sub rsp, 56; switch target spill
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_81
    mov QWORD [rsp+32+8], 1
    mov QWORD [rsp+32+16], 1
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_0
    mov QWORD [rsp+32], str_75
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_1
    mov QWORD [rsp+32], str_61
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_2
    mov QWORD [rsp+32], str_65
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_2
    mov QWORD [rsp+32], str_62
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_66
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_59
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_73
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_93
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_97
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_54
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    mov QWORD [rsp+32], str_51
    mov QWORD [rsp+32+8], 2
    mov QWORD [rsp+32+16], 2
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_11_3
    jmp case_switch_11_4
    add rsp, 56
    case_switch_11_0:
    jmp switch_end_switch_11
    case_switch_11_1:
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+41], 1
; 设置变量self.isDefine
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+41], 1
; 设置变量self.isDefine
    jmp switch_end_switch_11
    case_switch_11_2:
    jmp switch_end_switch_11
    case_switch_11_3:
    jmp switch_end_switch_11
    case_switch_11_4:
    sub rsp, 32; register args buffer
    push str_155
    push 34
    mov RDX, QWORD [RBP-72]
    test RDX, RDX
    je _panic_nil_deref
    mov RCX, QWORD [RDX+24]
    push RCX
    mov RCX, QWORD [RDX+24+8]
    push RCX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    push str_154
    push 6
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [RBP-128], RAX
    mov QWORD [RBP-128+8], R9
    mov QWORD [RBP-128+16], R12
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    jmp switch_end_switch_11
    switch_end_switch_11:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [RBX+24+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [RBX+24+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RBX, QWORD [RBX+16]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD[rbp-80], RAX
; 设置变量stopPos




    for_46: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量pt
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_244
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-88]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_244
    jz end_if_244
    if_244:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+56]
    mov QWORD[rbp-80], RAX
; 设置变量stopPos
    jmp for_46_end
    end_if_244:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RBX, QWORD [RBX+16]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+24]
    mov QWORD[rbp-80], RAX
; 设置变量stopPos
    for_46_continue:


    jmp for_46; for循环
    for_46_end: ; for循环结束
    mov RBX, QWORD[rbp+-48]
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    mov QWORD[RBX+32], RAX
; 设置变量self.value
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+16], str_156
    mov QWORD [rsp+16+8], 3
    mov QWORD [rsp+16+16], 3
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    mov QWORD[rbp-96], RAX
; 设置变量node
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    func_end__home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames
_home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈




    for_47: ; for循环开始


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-64], RAX
; 设置变量nt
    sub rsp, 8; align stack for stack args
    mov RAX, QWORD[rbp-64]
    push QWORD [RAX+96]
    push QWORD [RAX+88]
    push QWORD [RAX+80]
    push QWORD [RAX+72]
    push QWORD [RAX+64]
    push QWORD [RAX+56]
    push QWORD [RAX+48]
    push QWORD [RAX+40]
    push QWORD [RAX+32]
    push QWORD [RAX+24]
    push QWORD [RAX+16]
    push QWORD [RAX+8]
    push QWORD [RAX]
; 参数0
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    add rsp, 112; clean stack args
; ||-chain leaf
    test RAX, RAX
    jnz if_245
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_NONE]
; right operand
    cmp R12, RCX
    je if_245
    jne end_if_245
    if_245:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_157
    mov QWORD [rsp+0+8], 47
    mov QWORD [rsp+0+16], 47
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_245:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    mov RAX, QWORD [RBP-128]
    mov QWORD [rbp-88+0], RAX
    mov RAX, QWORD [RBP-128+8]
    mov QWORD [rbp-88+8], RAX
    mov RAX, QWORD [RBP-128+16]
    mov QWORD [rbp-88+16], RAX
; 设置变量n
    sub rsp, 32; register args buffer
    push str_158
    push 15
    sub rsp, 16; register args buffer
    lea RBX, [rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Name_string
    push QWORD [RBP-128]
    push QWORD [RBP-128+8]
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println1_string
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call std_slices_push__T__Name
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-96], RAX
; 设置变量sep
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz end_if_246
    if_246:
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    jmp for_47_continue
    end_if_246:
    jmp for_47_end
    for_47_continue:


    jmp for_47; for循环
    for_47_end: ; for循环结束
    func_end__home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword
_home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-80], RDX; 保存参数2槽0到栈
    mov QWORD [rbp-72], RCX; 保存参数2槽1到栈
    mov QWORD [rbp-64], R8; 保存参数2槽2到栈
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+41], 0
; 设置变量self.isDefine
    sub rsp, 56; switch target spill
    mov RAX, QWORD [rbp-80]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rsp+0+16], RAX
; switch target
    mov QWORD [rsp+32], str_42
    mov QWORD [rsp+32+8], 3
    mov QWORD [rsp+32+16], 3
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_12_0
    mov QWORD [rsp+32], str_17
    mov QWORD [rsp+32+8], 5
    mov QWORD [rsp+32+16], 5
; switch case value
    mov RDI, QWORD [rsp+0]
    mov RSI, QWORD [rsp+8]
    mov RDX, QWORD [rsp+16]
    mov RCX, QWORD [rsp+32]
    mov R8, QWORD [rsp+40]
    mov R9, QWORD [rsp+48]
    call std_strings_eq
    cmp RAX, 0
    jne case_switch_12_1
    jmp case_switch_12_2
    add rsp, 56
    case_switch_12_0:
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+40], 0
; 设置变量self.isConst
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+40], 0
; 设置变量self.isConst
    jmp switch_end_switch_12
    case_switch_12_1:
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+40], 1
; 设置变量self.isConst
    mov RBX, QWORD[rbp+-48]
    mov BYTE[RBX+40], 1
; 设置变量self.isConst
    jmp switch_end_switch_12
    case_switch_12_2:
    sub rsp, 32; register args buffer
    push str_159
    push 33
    mov RAX, QWORD [rbp-80]
    push RAX
    mov RAX, QWORD [rbp-80+8]
    push RAX
    pop R12
    pop R13
    pop R14
    pop R15
    mov R9, R14
    add R9, R12
    lea RDI, [R9+8]
    and RDI, -8
    mov RDI, RDI
    call std_memory_malloc
    mov RAX, RAX
    mov RDI, RAX
    add RDI, R14
    mov RSI, R13
    mov RCX, R12
    rep movsb
    mov RDI, RAX
    mov RSI, R15
    mov RCX, R14
    rep movsb
    mov R9, R14
    add R9, R12
    mov byte [RAX+R9], 0
    mov byte [RAX+R9+1], 0
    lea R12, [R9+8]
    and R12, -8
    dec R12
    mov QWORD [rsp+0], RAX
    mov QWORD [rsp+0+8], R9
    mov QWORD [rsp+0+16], R12
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    jmp switch_end_switch_12
    switch_end_switch_12:
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD [rbp-80]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX], 0
    mov QWORD [RBX+8], 0
    mov QWORD [RBX+16], 0; 空容器
; 设置变量self.names
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody
    func_end__home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName
_home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-80], RDX; 保存参数2槽0到栈
    mov QWORD [rbp-72], RCX; 保存参数2槽1到栈
    mov QWORD [rbp-64], R8; 保存参数2槽2到栈
    mov RBX, QWORD[rbp+-48]
    mov QWORD QWORD[RBX], 0
    mov QWORD [RBX+8], 0
    mov QWORD [RBX+16], 0; 空容器
; 设置变量self.names
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD [rbp-80]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call std_slices_push__T__Name
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量sep




    for_48: ; for循环开始
    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_DELIMITER]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], str_63
    mov QWORD [rsp+16+8], 1
    mov QWORD [rsp+16+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数2
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
; condition
    test RAX, RAX
    jz for_48_end
    for_48_body:


    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    mov RAX, QWORD [RBP-144]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [RBP-144+8]
    mov QWORD [rbp-112+8], RAX
    mov RAX, QWORD [RBP-144+16]
    mov QWORD [rbp-112+16], RAX
; 设置变量n
    sub rsp, 32; register args buffer
    mov RBX, QWORD[rbp+-48]
    lea RBX, [RBX]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD [rbp-112]
    mov QWORD [rsp+8+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [rsp+8+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [rsp+8+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数1
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call std_slices_push__T__Name
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-56]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    mov QWORD[rbp-88], RAX
; 设置变量sep
    for_48_continue:


    jmp for_48; for循环
    for_48_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], 0
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody
    func_end__home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_initFreeHeads progbits alloc exec nowrite align=16
global std_memory_initFreeHeads
; ==============================
; Function: std_memory_initFreeHeads
std_memory_initFreeHeads:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov RAX, QWORD[rel __global_std_memory_gFreeHeads]
; left operand
    cmp RAX, 0
    je end_if_247
    if_247:
    jmp func_end_std_memory_initFreeHeads
    end_if_247:
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-48], RAX
; 设置变量cur
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov RBX, 480
    mov QWORD [rsp+0], RAX
    add QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-56], RAX
; 设置变量nb
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
    mov RBX, 480
    add RCX, RBX
; right operand
    cmp R12, RCX
    jnb end_if_248
    if_248:
    jmp func_end_std_memory_initFreeHeads
    end_if_248:
    mov RAX, QWORD[rbp-48]
    mov QWORD[rel __global_std_memory_gFreeHeads], RAX
; 设置变量gFreeHeads
    func_end_std_memory_initFreeHeads:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_blkSizeOfTiny progbits alloc exec nowrite align=16
global std_memory_blkSizeOfTiny
; ==============================
; Function: std_memory_blkSizeOfTiny
std_memory_blkSizeOfTiny:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_249
    if_249:
    mov RAX, 32
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfTiny
    end_if_249:
    mov QWORD[rbp-56], 32
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量i




    for_49: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jnb for_49_end
    for_49_body:


    mov RAX, QWORD[rbp-56]
    mov RBX, 3
    mov QWORD[rbp-72], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存移位计数
    mov cl, byte [rsp]
    sar QWORD[rbp-72], cl
    add rsp, 8; 清理移位计数
    pop RAX; 恢复RAX(左子结果)
; 设置变量step
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 16
    jnb end_if_250
    if_250:
    mov QWORD[rbp-72], 16
; 设置变量step
    end_if_250:
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-72]
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量s
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量i
    for_49_continue:


    jmp for_49; for循环
    for_49_end: ; for循环结束
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RBX
    mov RBX, 1
    sub RAX, RBX
    mov RCX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RDX, 1
    sub RCX, RDX
    mov RBX, RCX
    not RBX
    and RAX, RBX
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfTiny
    func_end_std_memory_blkSizeOfTiny:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_blkSizeOfSmall progbits alloc exec nowrite align=16
global std_memory_blkSizeOfSmall
; ==============================
; Function: std_memory_blkSizeOfSmall
std_memory_blkSizeOfSmall:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_251
    if_251:
    mov RAX, 2048
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfSmall
    end_if_251:
    mov RAX, 4096
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfSmall
    func_end_std_memory_blkSizeOfSmall:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_blkSizeOfMiddle progbits alloc exec nowrite align=16
global std_memory_blkSizeOfMiddle
; ==============================
; Function: std_memory_blkSizeOfMiddle
std_memory_blkSizeOfMiddle:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD[rbp-56], 4096
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量i




    for_50: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jnb for_50_end
    for_50_body:


    mov RAX, QWORD[rbp-56]
    mov RBX, 3
    push RBX; 暂存移位计数
    mov cl, byte [rsp]
    sar RAX, cl
    add rsp, 8; 清理移位计数
    add QWORD[rbp-56], RAX
; 设置变量s
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量i
    for_50_continue:


    jmp for_50; for循环
    for_50_end: ; for循环结束
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfMiddle
    func_end_std_memory_blkSizeOfMiddle:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_blkSizeOf progbits alloc exec nowrite align=16
global std_memory_blkSizeOf
; ==============================
; Function: std_memory_blkSizeOf
std_memory_blkSizeOf:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 33
    jnbe end_if_252
    if_252:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOfTiny
; return值存入RAX
    jmp func_end_std_memory_blkSizeOf
    end_if_252:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 35
    jnbe end_if_253
    if_253:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov RCX, 34
    mov QWORD [rsp+0], RBX
    sub QWORD [rsp+0], RCX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOfSmall
; return值存入RAX
    jmp func_end_std_memory_blkSizeOf
    end_if_253:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov RCX, 36
    mov QWORD [rsp+0], RBX
    sub QWORD [rsp+0], RCX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOfMiddle
; return值存入RAX
    jmp func_end_std_memory_blkSizeOf
    func_end_std_memory_blkSizeOf:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_slotOfTiny progbits alloc exec nowrite align=16
global std_memory_slotOfTiny
; ==============================
; Function: std_memory_slotOfTiny
std_memory_slotOfTiny:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 32
    jnbe end_if_254
    if_254:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_slotOfTiny
    end_if_254:
    mov QWORD[rbp-56], 32
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量cls




    for_51: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 33
    jnb for_51_end
    for_51_body:


    mov RAX, QWORD[rbp-56]
    mov RBX, 3
    mov QWORD[rbp-72], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存移位计数
    mov cl, byte [rsp]
    sar QWORD[rbp-72], cl
    add rsp, 8; 清理移位计数
    pop RAX; 恢复RAX(左子结果)
; 设置变量step
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 16
    jnb end_if_255
    if_255:
    mov QWORD[rbp-72], 16
; 设置变量step
    end_if_255:
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-72]
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量next
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jb end_if_256
    if_256:
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_memory_slotOfTiny
    end_if_256:
    mov RAX, QWORD[rbp-80]
    mov QWORD[rbp-56], RAX
; 设置变量s
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量cls
    for_51_continue:


    jmp for_51; for循环
    for_51_end: ; for循环结束
    mov RAX, 33
; return值存入RAX
    jmp func_end_std_memory_slotOfTiny
    func_end_std_memory_slotOfTiny:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_slotOfSmall progbits alloc exec nowrite align=16
global std_memory_slotOfSmall
; ==============================
; Function: std_memory_slotOfSmall
std_memory_slotOfSmall:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 2048
    jnbe end_if_257
    if_257:
    mov RAX, 34
; return值存入RAX
    jmp func_end_std_memory_slotOfSmall
    end_if_257:
    mov RAX, 35
; return值存入RAX
    jmp func_end_std_memory_slotOfSmall
    func_end_std_memory_slotOfSmall:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_slotOfMiddle progbits alloc exec nowrite align=16
global std_memory_slotOfMiddle
; ==============================
; Function: std_memory_slotOfMiddle
std_memory_slotOfMiddle:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 4096
    jnbe end_if_258
    if_258:
    mov RAX, 36
; return值存入RAX
    jmp func_end_std_memory_slotOfMiddle
    end_if_258:
    mov QWORD[rbp-56], 4096
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量cls




    for_52: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 23
    jnb for_52_end
    for_52_body:


    mov RAX, QWORD[rbp-56]
    mov RBX, 3
    push RBX; 暂存移位计数
    mov cl, byte [rsp]
    sar RAX, cl
    add rsp, 8; 清理移位计数
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-72], RBX
    add QWORD[rbp-72], RAX
; 设置变量next
    mov RAX, QWORD[rbp-72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jb end_if_259
    if_259:
    mov RBX, QWORD[rbp-64]
    mov RAX, 36
    add RAX, RBX
    mov RBX, 1
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_memory_slotOfMiddle
    end_if_259:
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-56], RAX
; 设置变量s
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量cls
    for_52_continue:


    jmp for_52; for循环
    for_52_end: ; for循环结束
    mov RAX, 59
; return值存入RAX
    jmp func_end_std_memory_slotOfMiddle
    func_end_std_memory_slotOfMiddle:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_slotOf progbits alloc exec nowrite align=16
global std_memory_slotOf
; ==============================
; Function: std_memory_slotOf
std_memory_slotOf:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_TINY_MAX]
; right operand
    cmp R12, RCX
    jnbe end_if_260
    if_260:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOfTiny
; return值存入RAX
    jmp func_end_std_memory_slotOf
    end_if_260:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_SMALL_MAX]
; right operand
    cmp R12, RCX
    jnbe end_if_261
    if_261:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOfSmall
; return值存入RAX
    jmp func_end_std_memory_slotOf
    end_if_261:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_MIDDLE_MAX]
; right operand
    cmp R12, RCX
    jnbe end_if_262
    if_262:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOfMiddle
; return值存入RAX
    jmp func_end_std_memory_slotOf
    end_if_262:
    mov RAX, 60
; return值存入RAX
    jmp func_end_std_memory_slotOf
    func_end_std_memory_slotOf:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_headOf progbits alloc exec nowrite align=16
global std_memory_headOf
; ==============================
; Function: std_memory_headOf
std_memory_headOf:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, 8
    imul RAX, RBX
    mov RBX, QWORD[rel __global_std_memory_gFreeHeads]
    mov QWORD[rbp-56], RBX
    add QWORD[rbp-56], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_headOf
    func_end_std_memory_headOf:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_setHead progbits alloc exec nowrite align=16
global std_memory_setHead
; ==============================
; Function: std_memory_setHead
std_memory_setHead:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, 8
    imul RAX, RBX
    mov RBX, QWORD[rel __global_std_memory_gFreeHeads]
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD[rbp-64]
    mov QWORD [RAX], RBX
; expression statement
    func_end_std_memory_setHead:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freeListClassOf progbits alloc exec nowrite align=16
global std_memory_freeListClassOf
; ==============================
; Function: std_memory_freeListClassOf
std_memory_freeListClassOf:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOf
    mov QWORD[rbp-56], RAX
; 设置变量cls
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 60
    jb end_if_263
    if_263:
    mov RAX, 60
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    end_if_263:




    for_53: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    jbe for_53_end
    for_53_body:


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOf
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jnbe end_if_264
    if_264:
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    end_if_264:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    sub QWORD[rbp-56], RBX
; 设置变量cls
    for_53_continue:


    jmp for_53; for循环
    for_53_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOf
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jbe end_if_265
    if_265:
    mov RAX, 60
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    end_if_265:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    func_end_std_memory_freeListClassOf:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_insertFreeList progbits alloc exec nowrite align=16
global std_memory_insertFreeList
; ==============================
; Function: std_memory_insertFreeList
std_memory_insertFreeList:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    mov QWORD[rbp-56], RAX
    and QWORD[rbp-56], RBX
; 设置变量size
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeListClassOf
    mov QWORD[rbp-64], RAX
; 设置变量cls
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 60
    jb end_if_266
    if_266:
    jmp func_end_std_memory_insertFreeList
    end_if_266:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_headOf
    mov QWORD[rbp-72], RAX
; 设置变量oldHead
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeSetNext
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeSetPrev
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    je end_if_267
    if_267:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeSetPrev
    end_if_267:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_setHead
    func_end_std_memory_insertFreeList:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_removeFreeList progbits alloc exec nowrite align=16
global std_memory_removeFreeList
; ==============================
; Function: std_memory_removeFreeList
std_memory_removeFreeList:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freePrev
    mov QWORD[rbp-56], RAX
; 设置变量prev
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeNext
    mov QWORD[rbp-64], RAX
; 设置变量next
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    mov QWORD[rbp-72], RAX
    and QWORD[rbp-72], RBX
; 设置变量size
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeListClassOf
    mov QWORD[rbp-80], RAX
; 设置变量cls
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 60
    jb end_if_268
    if_268:
    jmp func_end_std_memory_removeFreeList
    end_if_268:
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    je else_if_269
    if_269:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeSetNext
    jmp end_if_269
    else_if_269:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_setHead
    end_if_269:
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    je end_if_270
    if_270:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeSetPrev
    end_if_270:
    func_end_std_memory_removeFreeList:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_commit progbits alloc exec nowrite align=16
global std_memory_commit
; ==============================
; Function: std_memory_commit
std_memory_commit:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 248; 分配局部变量空间(248字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-64], RAX
; 设置变量chunk
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rel __global_std_memory_CHUNK_SIZE]
    mov QWORD [rsp+0], RAX
    add QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-72], RAX
; 设置变量nb
    mov RAX, QWORD[rbp-72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-64]
    mov RAX, QWORD[rel __global_std_memory_CHUNK_SIZE]
    add RCX, RAX
; right operand
    cmp R12, RCX
    jnb end_if_271
    if_271:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_commit
    end_if_271:
    mov QWORD[rbp-80], 0
; 设置变量prev
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-88], RAX
; 设置变量p
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD[rel __global_std_memory_CHUNK_SIZE]
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量end
    mov QWORD[rbp-104], 0
; 设置变量firstPrevFree
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jbe end_if_272
    if_272:
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-112], RAX
    sub QWORD[rbp-112], RBX
; 设置变量_pfp
    mov RAX, QWORD[rbp-112]
    mov RAX, QWORD [RAX]
    mov QWORD[rbp-120], RAX
; 设置变量pf
    mov RAX, QWORD[rbp-120]
    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    and RAX, RBX
; left operand
    cmp RAX, 0
    je end_if_273
    and_mid_31:
    mov RAX, QWORD[rbp-120]
    mov RDX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    and RAX, RBX
; left operand
    cmp RAX, 32
    jb end_if_273
    if_273:
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-104], RBX
; 设置变量firstPrevFree
    end_if_273:
    end_if_272:




    for_54: ; for循环开始
    mov RAX, QWORD[rbp-88]
    mov RDX, QWORD[rbp-56]
    add RAX, RDX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jnbe for_54_end
    for_54_body:


    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD[rbp-128], RBX
; 设置变量flags
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je else_if_274
    if_274:
    mov RDX, QWORD[rbp-128]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-128], RDX
    or QWORD[rbp-128], RBX
; 设置变量flags
    jmp end_if_274
    else_if_274:
    mov RBX, QWORD[rbp-128]
    mov RDX, QWORD[rbp-104]
    mov QWORD[rbp-128], RBX
    or QWORD[rbp-128], RDX
; 设置变量flags
    end_if_274:
    mov RBX, QWORD[rbp-56]
    mov RDX, QWORD[rbp-128]
    mov QWORD[rbp-136], RBX
    or QWORD[rbp-136], RDX
; 设置变量full
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-136]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-136]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_insertFreeList
    mov RBX, QWORD[rbp-88]
    mov QWORD[rbp-80], RBX
; 设置变量prev
    mov RDX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-88], RDX
    add QWORD[rbp-88], RBX
; 设置变量p
    for_54_continue:


    jmp for_54; for循环
    for_54_end: ; for循环结束
    mov RBX, QWORD[rbp-96]
    mov RDX, QWORD[rbp-88]
    mov QWORD[rbp-144], RBX
    sub QWORD[rbp-144], RDX
; 设置变量tail
    mov RAX, QWORD[rbp-144]
; left operand
    cmp RAX, 32
    jb else_if_275
    if_275:
    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD[rbp-152], RBX
; 设置变量flags
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je end_if_276
    if_276:
    mov RDX, QWORD[rbp-152]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-152], RDX
    or QWORD[rbp-152], RBX
; 设置变量flags
    end_if_276:
    mov RBX, QWORD[rbp-144]
    mov RDX, QWORD[rbp-152]
    mov QWORD[rbp-160], RBX
    or QWORD[rbp-160], RDX
; 设置变量full
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-160]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-160]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_insertFreeList
    jmp end_if_275
    else_if_275:
    mov RAX, QWORD[rbp-144]
; left operand
    cmp RAX, 0
    jbe end_if_277
    and_mid_32:
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je end_if_277
    if_277:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_removeFreeList
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-168], RAX
; 设置变量prevRaw
    mov RDX, QWORD[rbp-168]
    mov RSI, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    mov QWORD[rbp-176], RDX
    and QWORD[rbp-176], RBX
; 设置变量prevPure
    mov RDX, QWORD[rbp-176]
    mov RSI, QWORD[rbp-144]
    mov QWORD[rbp-184], RDX
    add QWORD[rbp-184], RSI
; 设置变量newSize
    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD[rbp-192], RBX
; 设置变量flags2
    mov RAX, QWORD[rbp-168]
    mov RDX, QWORD[rel __global_std_memory_PREV_FREE]
    and RAX, RDX
; left operand
    cmp RAX, 0
    je end_if_278
    if_278:
    mov RDX, QWORD[rbp-192]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-192], RDX
    or QWORD[rbp-192], RSI
; 设置变量flags2
    end_if_278:
    mov RDX, QWORD[rbp-184]
    mov RSI, QWORD[rbp-192]
    mov QWORD[rbp-200], RDX
    or QWORD[rbp-200], RSI
; 设置变量full2
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-200]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-200]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_insertFreeList
    end_if_277:
    end_if_275:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_headOf
; return值存入RAX
    jmp func_end_std_memory_commit
    func_end_std_memory_commit:
    add rsp, 248; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_coalesce progbits alloc exec nowrite align=16
global std_memory_coalesce
; ==============================
; Function: std_memory_coalesce
std_memory_coalesce:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-56], RAX
; 设置变量raw
    mov RAX, QWORD[rbp-56]
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    mov QWORD[rbp-64], RAX
    and QWORD[rbp-64], RBX
; 设置变量pure
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-72], RAX
; 设置变量brkTop
    mov RAX, QWORD[rbp-48]
    mov RCX, QWORD[rbp-64]
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RCX
; 设置变量nextBlk
    mov RAX, QWORD[rbp-80]
    mov RCX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RCX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jnbe end_if_279
    if_279:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-88], RAX
; 设置变量ns
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    je end_if_280
    and_mid_33:
    mov RAX, QWORD[rbp-88]
    mov RCX, QWORD[rel __global_std_memory_IS_FREE]
    and RAX, RCX
; left operand
    cmp RAX, 0
    je end_if_280
    if_280:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_removeFreeList
    mov RBX, QWORD[rbp-88]
    mov RDX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RCX
    and RBX, RCX
    add QWORD[rbp-64], RBX
; 设置变量pure
    end_if_280:
    end_if_279:
    mov RAX, QWORD[rbp-56]
    mov RDX, QWORD[rel __global_std_memory_PREV_FREE]
    and RAX, RDX
; left operand
    cmp RAX, 0
    je else_if_281
    if_281:
    mov RDX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-96], RDX
    sub QWORD[rbp-96], RBX
; 设置变量prevFooterP
    mov RBX, QWORD[rbp-96]
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-104], RAX
; 设置变量prevFooter
    mov RBX, QWORD[rbp-104]
    mov RDX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RCX
    mov QWORD[rbp-112], RBX
    and QWORD[rbp-112], RCX
; 设置变量prevSize
    mov RBX, QWORD[rbp-48]
    mov RDX, QWORD[rbp-112]
    mov QWORD[rbp-120], RBX
    sub QWORD[rbp-120], RDX
; 设置变量prevBlk
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-120]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_removeFreeList
    mov RDX, QWORD[rbp-104]
    mov RCX, QWORD[rel __global_std_memory_PREV_FREE]
    and RDX, RCX
    mov RCX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD[rbp-128], RDX
    or QWORD[rbp-128], RCX
; 设置变量mergedFlags
    mov RDX, QWORD[rbp-112]
    mov RBX, QWORD[rbp-64]
    mov QWORD[rbp-64], RDX
    add QWORD[rbp-64], RBX
; 设置变量pure
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-48], RBX
; 设置变量blk
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-128]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-128]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    jmp end_if_281
    else_if_281:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-64]
    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-64]
    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    end_if_281:
    mov RBX, QWORD[rbp-48]
    mov RDX, QWORD[rbp-64]
    mov QWORD[rbp-136], RBX
    add QWORD[rbp-136], RDX
; 设置变量nextAfter
    mov RAX, QWORD[rbp-136]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RBX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jnbe end_if_282
    if_282:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-136]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-144], RAX
; 设置变量ns2
    mov RAX, QWORD[rbp-144]
; left operand
    cmp RAX, 0
    je end_if_283
    if_283:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-136]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-144]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-136]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-144]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    end_if_283:
    end_if_282:
    mov RAX, QWORD[rbp-48]
; return值存入RAX
    jmp func_end_std_memory_coalesce
    func_end_std_memory_coalesce:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_malloc progbits alloc exec nowrite align=16
global std_memory_malloc
; ==============================
; Function: std_memory_malloc
std_memory_malloc:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 344; 分配局部变量空间(344字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    call std_memory_initFreeHeads
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, 2
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-56], RBX
    add QWORD[rbp-56], RAX
; 设置变量req
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RAX, 4
    mov QWORD[rbp-64], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-64]
    imul RAX, qword [rsp]
    mov QWORD[rbp-64], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量minReq
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-64]
; right operand
    cmp R12, RCX
    jnb end_if_284
    if_284:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-56], RAX
; 设置变量req
    end_if_284:
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_LARGE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_285
    if_285:
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RBX, RAX
    mov RAX, 1
    sub RBX, RAX
    mov RCX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RDX, 1
    sub RCX, RDX
    mov RAX, RCX
    not RAX
    mov QWORD[rbp-72], RBX
    and QWORD[rbp-72], RAX
; 设置变量aligned
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-80], RAX
; 设置变量old
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RBX
    add QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-88], RAX
; 设置变量nb
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
    mov RAX, QWORD[rbp-72]
    add RCX, RAX
; right operand
    cmp R12, RCX
    jnb end_if_286
    if_286:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_286:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    mov RBX, QWORD[rbp-80]
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量p
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackAllocAll
    mov RAX, QWORD[rbp-96]
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_285:
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_MIDDLE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_287
    if_287:
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RBX, RAX
    mov RDX, 1
    sub RBX, RDX
    mov RDX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RSI, 1
    sub RDX, RSI
    mov RAX, RDX
    not RAX
    mov QWORD[rbp-104], RBX
    and QWORD[rbp-104], RAX
; 设置变量aligned
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-112], RAX
; 设置变量old
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-112]
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+0], RBX
    add QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-120], RAX
; 设置变量nb
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-112]
    mov RAX, QWORD[rbp-104]
    add RCX, RAX
; right operand
    cmp R12, RCX
    jnb end_if_288
    if_288:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_288:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD[rbp-104]
    mov RAX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD [rsp+8], RBX
    or QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD[rbp-104]
    mov RAX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD [rsp+8], RBX
    or QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-112]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_coalesce
    mov QWORD[rbp-128], RAX
; 设置变量merged
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-136], RAX
; 设置变量mRaw
    mov RBX, QWORD[rbp-136]
    mov RDX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RAX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RAX
    mov QWORD[rbp-144], RBX
    and QWORD[rbp-144], RAX
; 设置变量mPure
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    mov RBX, QWORD[rbp-128]
    mov RDX, QWORD[rbp-144]
    mov QWORD[rbp-152], RBX
    add QWORD[rbp-152], RDX
; 设置变量nextM
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-160], RAX
; 设置变量brkTop
    mov RAX, QWORD[rbp-152]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RBX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-160]
; right operand
    cmp R12, RCX
    jnbe end_if_289
    if_289:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-152]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-168], RAX
; 设置变量ns
    mov RAX, QWORD[rbp-168]
; left operand
    cmp RAX, 0
    je end_if_290
    if_290:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-152]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-168]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    not RBX
    mov QWORD [rsp+8], RDX
    and QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-152]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-168]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    not RBX
    mov QWORD [rsp+8], RDX
    and QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    end_if_290:
    end_if_289:
    mov RDX, QWORD[rbp-128]
    mov RSI, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-176], RDX
    add QWORD[rbp-176], RSI
; 设置变量lp
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-176]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackAllocAll
    mov RAX, QWORD[rbp-176]
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_287:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOf
    mov QWORD[rbp-184], RAX
; 设置变量cls
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-184]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOf
    mov QWORD[rbp-192], RAX
; 设置变量blkSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-184]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_headOf
    mov QWORD[rbp-200], RAX
; 设置变量head
    mov RAX, QWORD[rbp-200]
; left operand
    cmp RAX, 0
    jne end_if_291
    if_291:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-184]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-192]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_commit
    mov QWORD[rbp-200], RAX
; 设置变量head
    mov RAX, QWORD[rbp-200]
; left operand
    cmp RAX, 0
    jne end_if_292
    if_292:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_292:
    end_if_291:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-200]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeNext
    mov QWORD[rbp-208], RAX
; 设置变量next
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-184]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-208]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_setHead
    mov RAX, QWORD[rbp-208]
; left operand
    cmp RAX, 0
    je end_if_293
    if_293:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-208]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeSetPrev
    end_if_293:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-200]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov RDX, RAX
    mov RSI, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RAX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RAX
    mov QWORD[rbp-216], RDX
    and QWORD[rbp-216], RAX
; 设置变量rawSize
    mov RDX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RAX, 4
    mov QWORD[rbp-224], RDX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-224]
    imul RAX, qword [rsp]
    mov QWORD[rbp-224], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量minBlk
    mov RAX, QWORD[rbp-224]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOf
    mov RCX, RAX
; right operand
    cmp R12, RCX
    jnb end_if_294
    if_294:
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOf
    mov QWORD[rbp-224], RAX
; 设置变量minBlk
    end_if_294:
    mov RBX, QWORD[rbp-216]
    mov QWORD[rbp-232], RBX
; 设置变量useSize
    mov QWORD[rbp-240], 0
; 设置变量rem
    mov RAX, QWORD[rbp-216]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-192]
    mov RDX, QWORD[rbp-224]
    add RCX, RDX
; right operand
    cmp R12, RCX
    jb else_if_295
    if_295:
    mov RBX, QWORD[rbp-192]
    mov QWORD[rbp-232], RBX
; 设置变量useSize
    mov RDX, QWORD[rbp-216]
    mov RSI, QWORD[rbp-192]
    mov QWORD[rbp-240], RDX
    sub QWORD[rbp-240], RSI
; 设置变量rem
    jmp end_if_295
    else_if_295:
    mov RAX, QWORD[rbp-216]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-192]
; right operand
    cmp R12, RCX
    jnb end_if_296
    if_296:
    mov RBX, QWORD[rbp-192]
    mov QWORD[rbp-232], RBX
; 设置变量useSize
    end_if_296:
    end_if_295:
    mov RAX, QWORD[rbp-240]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-224]
; right operand
    cmp R12, RCX
    jb else_if_297
    if_297:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-200]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-232]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-200]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-232]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    mov RDX, QWORD[rbp-200]
    mov RSI, QWORD[rbp-232]
    mov QWORD[rbp-248], RDX
    add QWORD[rbp-248], RSI
; 设置变量remBlk
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-248]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-240]
    mov RSI, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RSI
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-248]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-240]
    mov RSI, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RSI
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-248]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_insertFreeList
    mov RDX, QWORD[rbp-248]
    mov RSI, QWORD[rbp-240]
    mov QWORD[rbp-256], RDX
    add QWORD[rbp-256], RSI
; 设置变量afterRem
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-264], RAX
; 设置变量brkRem
    mov RAX, QWORD[rbp-256]
    mov RDX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RDX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-264]
; right operand
    cmp R12, RCX
    jnbe end_if_298
    if_298:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-256]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-272], RAX
; 设置变量nsr
    mov RAX, QWORD[rbp-272]
; left operand
    cmp RAX, 0
    je end_if_299
    if_299:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-256]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-272]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RSI
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-256]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-272]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD [rsp+8], RDX
    or QWORD [rsp+8], RSI
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    end_if_299:
    end_if_298:
    jmp end_if_297
    else_if_297:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-200]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-232]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-200]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-232]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    end_if_297:
    mov RDX, QWORD[rbp-200]
    mov RSI, QWORD[rbp-232]
    mov QWORD[rbp-280], RDX
    add QWORD[rbp-280], RSI
; 设置变量nextBlk
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-288], RAX
; 设置变量brkTop
    mov RAX, QWORD[rbp-280]
    mov RDX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RDX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-288]
; right operand
    cmp R12, RCX
    jnbe end_if_300
    if_300:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-280]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-296], RAX
; 设置变量ns
    mov RAX, QWORD[rbp-296]
; left operand
    cmp RAX, 0
    je end_if_301
    if_301:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-280]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-296]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    not RBX
    mov QWORD [rsp+8], RDX
    and QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-280]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDX, QWORD[rbp-296]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    not RBX
    mov QWORD [rsp+8], RDX
    and QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    end_if_301:
    end_if_300:
    mov RDX, QWORD[rbp-200]
    mov RSI, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-304], RDX
    add QWORD[rbp-304], RSI
; 设置变量sp
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-304]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackAllocAll
    mov RAX, QWORD[rbp-304]
; return值存入RAX
    jmp func_end_std_memory_malloc
    func_end_std_memory_malloc:
    add rsp, 344; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freeAt progbits alloc exec nowrite align=16
global std_memory_freeAt
; ==============================
; Function: std_memory_freeAt
std_memory_freeAt:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-56], RAX
; 设置变量raw
    mov RAX, QWORD[rbp-56]
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    mov QWORD[rbp-64], RAX
    and QWORD[rbp-64], RBX
; 设置变量pure
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_LARGE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_302
    if_302:
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-72], RAX
; 设置变量cur
    mov RAX, QWORD[rbp-48]
    mov RCX, QWORD[rbp-64]
    add RAX, RCX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jne end_if_303
    if_303:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeAt
    end_if_303:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_freeAt
    end_if_302:
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_MIDDLE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_304
    if_304:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_coalesce
    mov QWORD[rbp-80], RAX
; 设置变量merged
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSizeRaw
    mov QWORD[rbp-88], RAX
; 设置变量mRaw
    mov RAX, QWORD[rbp-88]
    mov RCX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    mov QWORD[rbp-96], RAX
    and QWORD[rbp-96], RBX
; 设置变量mPure
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-104], RAX
; 设置变量cur
    mov RAX, QWORD[rbp-80]
    mov RCX, QWORD[rbp-96]
    add RAX, RCX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jne end_if_305
    if_305:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeAt
    end_if_305:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-80]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_insertFreeList
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeAt
    end_if_304:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_coalesce
    mov QWORD[rbp-112], RAX
; 设置变量merged
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-112]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_insertFreeList
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeAt
    func_end_std_memory_freeAt:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_free progbits alloc exec nowrite align=16
global std_memory_free
; ==============================
; Function: std_memory_free
std_memory_free:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_306
    if_306:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_free
    end_if_306:
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    je end_if_307
    and_mid_35:
    mov RAX, QWORD[rel __global_std_memory_gAllLeakOverflow]
; left operand
    cmp RAX, 0
    jne end_if_307
    and_mid_34:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_isTrackedAll
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_307
    if_307:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_free
    end_if_307:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_flagLoad
    mov QWORD[rbp-56], RAX
; 设置变量flags
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rel __global_std_memory_RC_BIT]
    and RAX, RBX
; left operand
    cmp RAX, 0
    je end_if_308
    if_308:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_rcDec
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_free
    end_if_308:
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-64], RAX
    sub QWORD[rbp-64], RBX
; 设置变量base
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeAt
    mov BYTE[rbp-65], al
; 设置变量ok
    movzx RAX, BYTE[rbp-65]
; condition
    test RAX, RAX
    jz end_if_309
    if_309:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackFreeAll
    end_if_309:
    movzx RAX, BYTE[rbp-65]
; return值存入RAX
    jmp func_end_std_memory_free
    func_end_std_memory_free:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_memmove progbits alloc exec nowrite align=16
global std_memory_memmove
; ==============================
; Function: std_memory_memmove
std_memory_memmove:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov rdi, [rbp-48]
    mov rsi, [rbp-56]
    mov rdx, [rbp-64]
    call _memmove
    func_end_std_memory_memmove:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_memset progbits alloc exec nowrite align=16
global std_memory_memset
; ==============================
; Function: std_memory_memset
std_memory_memset:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov BYTE [rbp-56], SIL; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    movzx RAX, BYTE[rbp-56]
; left operand
    cmp RAX, 0
    jne end_if_310
    if_310:
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-72], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-72]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-72], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量words
    mov QWORD[rbp-80], 0
; 设置变量i




    for_55: ; for循环开始
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jnb for_55_end
    for_55_body:


    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, QWORD[rbp-80]
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-88], RBX
    add QWORD[rbp-88], RAX
; 设置变量p
    mov RBX, 0
    mov RAX, QWORD[rbp-88]
    mov QWORD [RAX], RBX
; expression statement
    mov RBX, QWORD[rbp-80]
    mov RAX, 1
    mov QWORD[rbp-80], RBX
    add QWORD[rbp-80], RAX
; 设置变量i
    for_55_continue:


    jmp for_55; for循环
    for_55_end: ; for循环结束
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, QWORD[rbp-72]
    imul RAX, RBX
    mov RBX, QWORD[rbp-64]
    mov QWORD[rbp-96], RBX
    sub QWORD[rbp-96], RAX
; 设置变量rem
    mov QWORD[rbp-104], 0
; 设置变量j




    for_56: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jnb for_56_end
    for_56_body:


    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RCX, QWORD[rbp-72]
    imul RAX, RCX
    mov RBX, QWORD[rbp-48]
    add RBX, RAX
    mov RCX, QWORD[rbp-104]
    mov QWORD[rbp-112], RBX
    add QWORD[rbp-112], RCX
; 设置变量bp
    movzx RBX, BYTE[rbp-56]
    mov RAX, QWORD[rbp-112]
    mov BYTE [RAX], bl
; expression statement
    mov RAX, QWORD[rbp-104]
    mov RCX, 1
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RCX
; 设置变量j
    for_56_continue:


    jmp for_56; for循环
    for_56_end: ; for循环结束
    mov RAX, QWORD[rbp-48]
; return值存入RAX
    jmp func_end_std_memory_memset
    end_if_310:
    mov QWORD[rbp-120], 0
; 设置变量b




    for_57: ; for循环开始
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-64]
; right operand
    cmp R12, RCX
    jnb for_57_end
    for_57_body:


    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-128], RAX
    add QWORD[rbp-128], RBX
; 设置变量bp2
    movzx RAX, BYTE[rbp-56]
    mov RBX, QWORD[rbp-128]
    mov BYTE [RBX], al
; expression statement
    mov RAX, QWORD[rbp-120]
    mov RCX, 1
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RCX
; 设置变量b
    for_57_continue:


    jmp for_57; for循环
    for_57_end: ; for循环结束
    mov RAX, QWORD[rbp-48]
; return值存入RAX
    jmp func_end_std_memory_memset
    func_end_std_memory_memset:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_hdrSizeRaw progbits alloc exec nowrite align=16
global std_memory_hdrSizeRaw
; ==============================
; Function: std_memory_hdrSizeRaw
std_memory_hdrSizeRaw:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_hdrSizeRaw
    func_end_std_memory_hdrSizeRaw:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_hdrSetSizeRaw progbits alloc exec nowrite align=16
global std_memory_hdrSetSizeRaw
; ==============================
; Function: std_memory_hdrSetSizeRaw
std_memory_hdrSetSizeRaw:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量_p
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-64]
    mov QWORD [RBX], RAX
; expression statement
    func_end_std_memory_hdrSetSizeRaw:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_hdrSetFooter progbits alloc exec nowrite align=16
global std_memory_hdrSetFooter
; ==============================
; Function: std_memory_hdrSetFooter
std_memory_hdrSetFooter:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-56]
    mov RBX, -4
    mov QWORD[rbp-64], RAX
    and QWORD[rbp-64], RBX
; 设置变量pureSize
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-64]
    add RAX, RBX
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-72], RAX
    sub QWORD[rbp-72], RBX
; 设置变量_p
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-72]
    mov QWORD [RBX], RAX
; expression statement
    func_end_std_memory_hdrSetFooter:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_rcLoad progbits alloc exec nowrite align=16
global std_memory_rcLoad
; ==============================
; Function: std_memory_rcLoad
std_memory_rcLoad:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RAX, 2
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-56], RBX
    sub QWORD[rbp-56], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_rcLoad
    func_end_std_memory_rcLoad:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_rcStore progbits alloc exec nowrite align=16
global std_memory_rcStore
; ==============================
; Function: std_memory_rcStore
std_memory_rcStore:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RAX, 2
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-64], RBX
    sub QWORD[rbp-64], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD[rbp-64]
    mov QWORD [RAX], RBX
; expression statement
    func_end_std_memory_rcStore:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_flagLoad progbits alloc exec nowrite align=16
global std_memory_flagLoad
; ==============================
; Function: std_memory_flagLoad
std_memory_flagLoad:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-56], RAX
    sub QWORD[rbp-56], RBX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_flagLoad
    func_end_std_memory_flagLoad:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freeNext progbits alloc exec nowrite align=16
global std_memory_freeNext
; ==============================
; Function: std_memory_freeNext
std_memory_freeNext:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_freeNext
    func_end_std_memory_freeNext:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freeSetNext progbits alloc exec nowrite align=16
global std_memory_freeSetNext
; ==============================
; Function: std_memory_freeSetNext
std_memory_freeSetNext:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量_p
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-64]
    mov QWORD [RBX], RAX
; expression statement
    func_end_std_memory_freeSetNext:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freePrev progbits alloc exec nowrite align=16
global std_memory_freePrev
; ==============================
; Function: std_memory_freePrev
std_memory_freePrev:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RAX, 2
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-56], RBX
    add QWORD[rbp-56], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_freePrev
    func_end_std_memory_freePrev:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freeSetPrev progbits alloc exec nowrite align=16
global std_memory_freeSetPrev
; ==============================
; Function: std_memory_freeSetPrev
std_memory_freeSetPrev:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RAX, 2
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-56]
    mov RAX, QWORD[rbp-64]
    mov QWORD [RAX], RBX
; expression statement
    func_end_std_memory_freeSetPrev:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_freeRC progbits alloc exec nowrite align=16
global std_memory_freeRC
; ==============================
; Function: std_memory_freeRC
std_memory_freeRC:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_311
    if_311:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeRC
    end_if_311:
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    je end_if_312
    and_mid_37:
    mov RAX, QWORD[rel __global_std_memory_gAllLeakOverflow]
; left operand
    cmp RAX, 0
    jne end_if_312
    and_mid_36:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_isTrackedAll
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_312
    if_312:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeRC
    end_if_312:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, 3
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
    sub QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeAt
    mov BYTE[rbp-49], al
; 设置变量ok
    movzx RAX, BYTE[rbp-49]
; condition
    test RAX, RAX
    jz end_if_313
    if_313:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackFreeAll
    end_if_313:
    movzx RAX, BYTE[rbp-49]
; return值存入RAX
    jmp func_end_std_memory_freeRC
    func_end_std_memory_freeRC:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_rcDec progbits alloc exec nowrite align=16
global std_memory_rcDec
; ==============================
; Function: std_memory_rcDec
std_memory_rcDec:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_314
    if_314:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_rcDec
    end_if_314:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_rcLoad
    mov QWORD[rbp-56], RAX
; 设置变量rc
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    jne end_if_315
    if_315:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_rcDec
    end_if_315:
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 1
    jnbe end_if_316
    if_316:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_rcStore
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackFree
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_freeRC
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_rcDec
    end_if_316:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD [rsp+8], RAX
    sub QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_rcStore
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_rcDec
    func_end_std_memory_rcDec:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_dropInc progbits alloc exec nowrite align=16
global std_memory_dropInc
; ==============================
; Function: std_memory_dropInc
std_memory_dropInc:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov RAX, QWORD[rel __global_std_memory_gDropCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gDropCount], RAX
    add QWORD[rel __global_std_memory_gDropCount], RBX
; 设置变量gDropCount
    func_end_std_memory_dropInc:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_initLeakTracker progbits alloc exec nowrite align=16
global std_memory_initLeakTracker
; ==============================
; Function: std_memory_initLeakTracker
std_memory_initLeakTracker:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov RAX, QWORD[rel __global_std_memory_gLeaks]
; left operand
    cmp RAX, 0
    je end_if_317
    if_317:
    jmp func_end_std_memory_initLeakTracker
    end_if_317:
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-48], RAX
; 设置变量cur
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, 2
    imul RAX, RBX
    mov QWORD[rbp-56], 65536
    add QWORD[rbp-56], RAX
; 设置变量total
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
    add QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-64], RAX
; 设置变量nb
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
    mov RAX, QWORD[rbp-56]
    add RCX, RAX
; right operand
    cmp R12, RCX
    jnb end_if_318
    if_318:
    jmp func_end_std_memory_initLeakTracker
    end_if_318:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    mov RBX, QWORD[rbp-48]
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rel __global_std_memory_gLeaks], RBX
    add QWORD[rel __global_std_memory_gLeaks], RAX
; 设置变量gLeaks
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RBX
    mov RBX, 32768
    mov QWORD[rel __global_std_memory_gLeakSizes], RAX
    add QWORD[rel __global_std_memory_gLeakSizes], RBX
; 设置变量gLeakSizes
    func_end_std_memory_initLeakTracker:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_initAllLeakTracker progbits alloc exec nowrite align=16
global std_memory_initAllLeakTracker
; ==============================
; Function: std_memory_initAllLeakTracker
std_memory_initAllLeakTracker:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    je end_if_319
    if_319:
    jmp func_end_std_memory_initAllLeakTracker
    end_if_319:
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-48], RAX
; 设置变量cur
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, 2
    imul RAX, RBX
    mov QWORD[rbp-56], 65536
    add QWORD[rbp-56], RAX
; 设置变量total
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
    add QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_brk
    mov QWORD[rbp-64], RAX
; 设置变量nb
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
    mov RAX, QWORD[rbp-56]
    add RCX, RAX
; right operand
    cmp R12, RCX
    jnb end_if_320
    if_320:
    jmp func_end_std_memory_initAllLeakTracker
    end_if_320:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetSizeRaw
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_hdrSetFooter
    mov RBX, QWORD[rbp-48]
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov QWORD[rel __global_std_memory_gAllLeaks], RBX
    add QWORD[rel __global_std_memory_gAllLeaks], RAX
; 设置变量gAllLeaks
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rel __global_std_memory_PTR_SIZE]
    add RAX, RBX
    mov RBX, 32768
    mov QWORD[rel __global_std_memory_gAllLeakSizes], RAX
    add QWORD[rel __global_std_memory_gAllLeakSizes], RBX
; 设置变量gAllLeakSizes
    func_end_std_memory_initAllLeakTracker:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_leakLoad progbits alloc exec nowrite align=16
global std_memory_leakLoad
; ==============================
; Function: std_memory_leakLoad
std_memory_leakLoad:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-56]
    mov RBX, 8
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_leakLoad
    func_end_std_memory_leakLoad:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_leakStore progbits alloc exec nowrite align=16
global std_memory_leakStore
; ==============================
; Function: std_memory_leakStore
std_memory_leakStore:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov RAX, QWORD[rbp-56]
    mov RBX, 8
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-72], RBX
    add QWORD[rbp-72], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD[rbp-72]
    mov QWORD [RAX], RBX
; expression statement
    func_end_std_memory_leakStore:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_leakSizeLoad progbits alloc exec nowrite align=16
global std_memory_leakSizeLoad
; ==============================
; Function: std_memory_leakSizeLoad
std_memory_leakSizeLoad:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-56]
    mov RBX, 8
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_memory_leakSizeLoad
    func_end_std_memory_leakSizeLoad:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_leakSizeStore progbits alloc exec nowrite align=16
global std_memory_leakSizeStore
; ==============================
; Function: std_memory_leakSizeStore
std_memory_leakSizeStore:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov RAX, QWORD[rbp-56]
    mov RBX, 8
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-72], RBX
    add QWORD[rbp-72], RAX
; 设置变量_p
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD[rbp-72]
    mov QWORD [RAX], RBX
; expression statement
    func_end_std_memory_leakSizeStore:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_trackFree progbits alloc exec nowrite align=16
global std_memory_trackFree
; ==============================
; Function: std_memory_trackFree
std_memory_trackFree:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_321
    if_321:
    jmp func_end_std_memory_trackFree
    end_if_321:
    call std_memory_initLeakTracker
    mov RAX, QWORD[rel __global_std_memory_gFreeCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gFreeCount], RAX
    add QWORD[rel __global_std_memory_gFreeCount], RBX
; 设置变量gFreeCount
    mov QWORD[rbp-56], 0
; 设置变量i




    for_58: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_gLeakCount]
; right operand
    cmp R12, RCX
    jnb for_58_end
    for_58_body:


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakLoad
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jne end_if_322
    if_322:
    mov RAX, QWORD[rel __global_std_memory_gLeakCount]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    sub QWORD[rbp-64], RBX
; 设置变量lastIdx
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakLoad
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_leakStore
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gLeakSizes]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gLeakSizes]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakSizeLoad
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_leakSizeStore
    mov RAX, QWORD[rel __global_std_memory_gLeakCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gLeakCount], RAX
    sub QWORD[rel __global_std_memory_gLeakCount], RBX
; 设置变量gLeakCount
    jmp func_end_std_memory_trackFree
    end_if_322:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_58_continue:


    jmp for_58; for循环
    for_58_end: ; for循环结束
    func_end_std_memory_trackFree:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_trackAllocAll progbits alloc exec nowrite align=16
global std_memory_trackAllocAll
; ==============================
; Function: std_memory_trackAllocAll
std_memory_trackAllocAll:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_323
    if_323:
    jmp func_end_std_memory_trackAllocAll
    end_if_323:
    call std_memory_initAllLeakTracker
    mov RAX, QWORD[rel __global_std_memory_gAllAllocCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gAllAllocCount], RAX
    add QWORD[rel __global_std_memory_gAllAllocCount], RBX
; 设置变量gAllAllocCount
    mov RAX, QWORD[rel __global_std_memory_gAllLeakCount]
; left operand
    cmp RAX, 4096
    jnb else_if_324
    if_324:
    mov RAX, QWORD[rel __global_std_memory_gAllLeakCount]
    mov QWORD[rbp-64], RAX
; 设置变量cntV
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_leakStore
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeakSizes]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_leakSizeStore
    mov RAX, QWORD[rel __global_std_memory_gAllLeakCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gAllLeakCount], RAX
    add QWORD[rel __global_std_memory_gAllLeakCount], RBX
; 设置变量gAllLeakCount
    jmp end_if_324
    else_if_324:
    mov QWORD[rel __global_std_memory_gAllLeakOverflow], 1
; 设置变量gAllLeakOverflow
    end_if_324:
    func_end_std_memory_trackAllocAll:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_trackFreeAll progbits alloc exec nowrite align=16
global std_memory_trackFreeAll
; ==============================
; Function: std_memory_trackFreeAll
std_memory_trackFreeAll:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_325
    if_325:
    jmp func_end_std_memory_trackFreeAll
    end_if_325:
    call std_memory_initAllLeakTracker
    mov RAX, QWORD[rel __global_std_memory_gAllFreeCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gAllFreeCount], RAX
    add QWORD[rel __global_std_memory_gAllFreeCount], RBX
; 设置变量gAllFreeCount
    mov QWORD[rbp-56], 0
; 设置变量i




    for_59: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_gAllLeakCount]
; right operand
    cmp R12, RCX
    jnb for_59_end
    for_59_body:


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakLoad
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jne end_if_326
    if_326:
    mov RAX, QWORD[rel __global_std_memory_gAllLeakCount]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    sub QWORD[rbp-64], RBX
; 设置变量lastIdx
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakLoad
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_leakStore
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeakSizes]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeakSizes]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakSizeLoad
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_leakSizeStore
    mov RAX, QWORD[rel __global_std_memory_gAllLeakCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gAllLeakCount], RAX
    sub QWORD[rel __global_std_memory_gAllLeakCount], RBX
; 设置变量gAllLeakCount
    jmp func_end_std_memory_trackFreeAll
    end_if_326:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_59_continue:


    jmp for_59; for循环
    for_59_end: ; for循环结束
    func_end_std_memory_trackFreeAll:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_memory_isTrackedAll progbits alloc exec nowrite align=16
global std_memory_isTrackedAll
; ==============================
; Function: std_memory_isTrackedAll
std_memory_isTrackedAll:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_327
    if_327:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    end_if_327:
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    jne end_if_328
    if_328:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    end_if_328:
    mov QWORD[rbp-56], 0
; 设置变量i




    for_60: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_gAllLeakCount]
; right operand
    cmp R12, RCX
    jnb for_60_end
    for_60_body:


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_leakLoad
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jne end_if_329
    if_329:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    end_if_329:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_60_continue:


    jmp for_60; for循环
    for_60_end: ; for循环结束
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    func_end_std_memory_isTrackedAll:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_compare progbits alloc exec nowrite align=16
global std_strings_compare
; ==============================
; Function: std_strings_compare
std_strings_compare:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 216; 分配局部变量空间(216字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-96], RAX
; 设置变量aPtr
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-104], RAX
; 设置变量aLen
    mov RAX, QWORD [rbp-88]
    mov QWORD [rbp-112], RAX
; 设置变量bPtr
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-120], RAX
; 设置变量bLen
    mov RAX, QWORD[rbp-104]
    mov QWORD[rbp-128], RAX
; 设置变量minLen
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge end_if_330
    if_330:
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-128], RAX
; 设置变量minLen
    end_if_330:
    mov QWORD[rbp-136], 0
; 设置变量i




    for_61: ; for循环开始
    mov RAX, QWORD[rbp-136]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-128]
; right operand
    cmp R12, RCX
    jge for_61_end
    for_61_body:


    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-136]
    mov QWORD[rbp-144], RAX
    add QWORD[rbp-144], RBX
; 设置变量_p16
    mov RAX, QWORD[rbp-144]
    movzx RAX, BYTE [RAX]
    mov QWORD[rbp-152], RAX
; 设置变量ca
    mov RAX, QWORD[rbp-112]
    mov RBX, QWORD[rbp-136]
    mov QWORD[rbp-160], RAX
    add QWORD[rbp-160], RBX
; 设置变量_p17
    mov RAX, QWORD[rbp-160]
    movzx RAX, BYTE [RAX]
    mov QWORD[rbp-168], RAX
; 设置变量cb
    mov RAX, QWORD[rbp-152]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-168]
; right operand
    cmp R12, RCX
    jge end_if_331
    if_331:
    mov RAX, -1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_331:
    mov RAX, QWORD[rbp-152]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-168]
; right operand
    cmp R12, RCX
    jle end_if_332
    if_332:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_332:
    mov RAX, QWORD[rbp-136]
    mov RBX, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RBX
; 设置变量i
    for_61_continue:


    jmp for_61; for循环
    for_61_end: ; for循环结束
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-120]
; right operand
    cmp R12, RCX
    jge end_if_333
    if_333:
    mov RAX, -1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_333:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-120]
; right operand
    cmp R12, RCX
    jle end_if_334
    if_334:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_334:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_compare
    func_end_std_strings_compare:
    add rsp, 216; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_atoi progbits alloc exec nowrite align=16
global std_strings_atoi
; ==============================
; Function: std_strings_atoi
std_strings_atoi:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], 10
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_parse
; return值存入RAX
    jmp func_end_std_strings_atoi
    func_end_std_strings_atoi:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_itoa progbits alloc exec nowrite align=16
global std_strings_itoa
; ==============================
; Function: std_strings_itoa
std_strings_itoa:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 10
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-80]; 大值返回槽地址
    call std_strings_toString
    mov RAX, QWORD [RBP-80]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [RBP-80+8]
    mov RAX, QWORD [RBP-80+16]
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_itoa
    func_end_std_strings_itoa:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_bufNew progbits alloc exec nowrite align=16
global std_strings_bufNew
; ==============================
; Function: std_strings_bufNew
std_strings_bufNew:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
; return值存入RAX
    jmp func_end_std_strings_bufNew
    func_end_std_strings_bufNew:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_bufSetByte progbits alloc exec nowrite align=16
global std_strings_bufSetByte
; ==============================
; Function: std_strings_bufSetByte
std_strings_bufSetByte:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量_p28
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-72]
    mov BYTE [RBX], al
; expression statement
    func_end_std_strings_bufSetByte:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_clone progbits alloc exec nowrite align=16
global std_strings_clone
; ==============================
; Function: std_strings_clone
std_strings_clone:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 184; 分配局部变量空间(184字节, 含对齐)
    mov QWORD [rbp-152], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-72], RAX
; 设置变量sLen
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_335
    if_335:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-176+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rbp-176+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rbp-176+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-152]; 恢复返回槽地址
    mov RAX, QWORD [rbp-176]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-168]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_clone
    end_if_335:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-80], RAX
; 设置变量sPtr
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量bufN
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-96], RAX
; 设置变量buf
    mov QWORD[rbp-104], 0
; 设置变量i




    for_62: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_62_end
    for_62_body:


    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-104]
    mov QWORD[rbp-112], RAX
    add QWORD[rbp-112], RBX
; 设置变量_p51
    mov RAX, QWORD[rbp-80]
    mov RBX, QWORD[rbp-104]
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量_p52
    mov RAX, QWORD[rbp-120]
    movzx RAX, BYTE [RAX]
    mov QWORD[rbp-128], RAX
; 设置变量_pc_p52
    mov RAX, QWORD[rbp-128]
    mov RBX, QWORD[rbp-112]
    mov BYTE [RBX], al
; expression statement
    mov RAX, QWORD[rbp-104]
    mov RBX, 1
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量i
    for_62_continue:


    jmp for_62; for循环
    for_62_end: ; for循环结束
    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-72]
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RBX
; 设置变量_p53
    mov RAX, 0
    mov RBX, QWORD[rbp-136]
    mov BYTE [RBX], al
; expression statement
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-176]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-176]
    mov QWORD [rbp-176+0], RAX
    mov RAX, QWORD [RBP-176+8]
    mov RAX, QWORD [RBP-176+16]
; return值存入返回槽
    mov R10, QWORD [rbp-152]; 恢复返回槽地址
    mov RAX, QWORD [rbp-176]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-168]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_clone
    func_end_std_strings_clone:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_replaceAll progbits alloc exec nowrite align=16
global std_strings_replaceAll
; ==============================
; Function: std_strings_replaceAll
std_strings_replaceAll:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 264; 分配局部变量空间(264字节, 含对齐)
    mov QWORD [rbp-232], R10; 保存返回槽地址
    mov RAX, [rbp+16]; 保存栈参数2槽0到栈
    mov [rbp-112], RAX
    mov RAX, [rbp+24]; 保存栈参数2槽1到栈
    mov [rbp-104], RAX
    mov RAX, [rbp+32]; 保存栈参数2槽2到栈
    mov [rbp-96], RAX
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-120], RAX
; 设置变量oLen
    mov RAX, QWORD[rbp-120]
; left operand
    cmp RAX, 0
    jne end_if_336
    if_336:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-256]; 大值返回槽地址
    call std_strings_clone
    mov RAX, QWORD [RBP-256]
    mov QWORD [rbp-256+0], RAX
    mov RAX, QWORD [RBP-256+8]
    mov RAX, QWORD [RBP-256+16]
; return值存入返回槽
    mov R10, QWORD [rbp-232]; 恢复返回槽地址
    mov RAX, QWORD [rbp-256]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-248]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-240]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_replaceAll
    end_if_336:
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-128], RAX
; 设置变量sLen
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-112]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-112+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-136], RAX
; 设置变量nLen
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-144], RAX
; 设置变量sU8
    mov RAX, QWORD [rbp-112]
    mov QWORD [rbp-152], RAX
; 设置变量nU8
    mov QWORD[rbp-160], 0
; 设置变量cnt
    mov QWORD[rbp-168], 0
; 设置变量scan
    call std_strings_notFound
    mov QWORD[rbp-176], RAX
; 设置变量nf




    for_63: ; for循环开始


    sub rsp, 8; align stack for stack args
    push QWORD[rbp-168]
; 参数2
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_indexFrom
    add rsp, 16; clean stack args
    mov QWORD[rbp-184], RAX
; 设置变量idx
    mov RAX, QWORD[rbp-184]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-176]
; right operand
    cmp R12, RCX
    jl end_if_337
    if_337:
    jmp for_63_end
    end_if_337:
    mov RAX, QWORD[rbp-160]
    mov RBX, 1
    mov QWORD[rbp-160], RAX
    add QWORD[rbp-160], RBX
; 设置变量cnt
    mov RAX, QWORD[rbp-184]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-168], RAX
    add QWORD[rbp-168], RBX
; 设置变量scan
    for_63_continue:


    jmp for_63; for循环
    for_63_end: ; for循环结束
    mov RBX, QWORD[rbp-136]
    mov RCX, QWORD[rbp-120]
    sub RBX, RCX
    mov RAX, QWORD[rbp-160]
    imul RAX, RBX
    mov RCX, QWORD[rbp-128]
    mov QWORD[rbp-192], RCX
    add QWORD[rbp-192], RAX
; 设置变量outLen
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp-192]
    mov RAX, 1
    mov QWORD [rsp+0], RCX
    add QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-200], RAX
; 设置变量out
    mov QWORD[rbp-208], 0
; 设置变量o
    mov QWORD[rbp-168], 0
; 设置变量scan




    for_64: ; for循环开始


    sub rsp, 8; align stack for stack args
    push QWORD[rbp-168]
; 参数2
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_indexFrom
    add rsp, 16; clean stack args
    mov QWORD[rbp-216], RAX
; 设置变量idx
    mov RAX, QWORD[rbp-216]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-176]
; right operand
    cmp R12, RCX
    jl end_if_338
    if_338:




    for_65: ; for循环开始
    mov RAX, QWORD[rbp-168]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-128]
; right operand
    cmp R12, RCX
    jge for_65_end
    for_65_body:


    mov RAX, QWORD[rbp-144]
    mov RBX, QWORD[rbp-168]
    add RAX, RBX
    movzx RCX, BYTE [RAX]
    mov RAX, QWORD[rbp-200]
    mov RBX, QWORD[rbp-208]
    add RAX, RBX
    mov BYTE [RAX], cl
; expression statement
    mov RCX, QWORD[rbp-208]
    mov RAX, 1
    mov QWORD[rbp-208], RCX
    add QWORD[rbp-208], RAX
; 设置变量o
    mov RCX, QWORD[rbp-168]
    mov RAX, 1
    mov QWORD[rbp-168], RCX
    add QWORD[rbp-168], RAX
; 设置变量scan
    for_65_continue:


    jmp for_65; for循环
    for_65_end: ; for循环结束
    jmp for_64_end
    end_if_338:




    for_66: ; for循环开始
    mov RAX, QWORD[rbp-168]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-216]
; right operand
    cmp R12, RCX
    jge for_66_end
    for_66_body:


    mov RAX, QWORD[rbp-144]
    mov RBX, QWORD[rbp-168]
    add RAX, RBX
    movzx RCX, BYTE [RAX]
    mov RAX, QWORD[rbp-200]
    mov RBX, QWORD[rbp-208]
    add RAX, RBX
    mov BYTE [RAX], cl
; expression statement
    mov RCX, QWORD[rbp-208]
    mov RAX, 1
    mov QWORD[rbp-208], RCX
    add QWORD[rbp-208], RAX
; 设置变量o
    mov RCX, QWORD[rbp-168]
    mov RAX, 1
    mov QWORD[rbp-168], RCX
    add QWORD[rbp-168], RAX
; 设置变量scan
    for_66_continue:


    jmp for_66; for循环
    for_66_end: ; for循环结束
    mov QWORD[rbp-224], 0
; 设置变量j




    for_67: ; for循环开始
    mov RAX, QWORD[rbp-224]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-136]
; right operand
    cmp R12, RCX
    jge for_67_end
    for_67_body:


    mov RAX, QWORD[rbp-152]
    mov RBX, QWORD[rbp-224]
    add RAX, RBX
    movzx RCX, BYTE [RAX]
    mov RAX, QWORD[rbp-200]
    mov RBX, QWORD[rbp-208]
    add RAX, RBX
    mov BYTE [RAX], cl
; expression statement
    mov RCX, QWORD[rbp-208]
    mov RAX, 1
    mov QWORD[rbp-208], RCX
    add QWORD[rbp-208], RAX
; 设置变量o
    mov RCX, QWORD[rbp-224]
    mov RAX, 1
    mov QWORD[rbp-224], RCX
    add QWORD[rbp-224], RAX
; 设置变量j
    for_67_continue:


    jmp for_67; for循环
    for_67_end: ; for循环结束
    mov RCX, QWORD[rbp-216]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-168], RCX
    add QWORD[rbp-168], RAX
; 设置变量scan
    for_64_continue:


    jmp for_64; for循环
    for_64_end: ; for循环结束
    mov RAX, 0
    mov RBX, QWORD[rbp-200]
    mov RCX, QWORD[rbp-208]
    add RBX, RCX
    mov BYTE [RBX], al
; expression statement
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-200]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-208]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-208]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-256]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-256]
    mov QWORD [rbp-256+0], RAX
    mov RAX, QWORD [RBP-256+8]
    mov RAX, QWORD [RBP-256+16]
; return值存入返回槽
    mov R10, QWORD [rbp-232]; 恢复返回槽地址
    mov RAX, QWORD [rbp-256]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-248]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-240]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_replaceAll
    func_end_std_strings_replaceAll:
    add rsp, 264; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_parseUint progbits alloc exec nowrite align=16
global std_strings_parseUint
; ==============================
; Function: std_strings_parseUint
std_strings_parseUint:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-72], RCX; 保存参数1到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-80], RAX
; 设置变量sLen
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    jne end_if_339
    if_339:
    mov RAX, 0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseUint
    end_if_339:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-88], RAX
; 设置变量p
    mov RAX, QWORD[rbp-88]
    mov QWORD[rbp-96], RAX
; 设置变量pU8
    mov QWORD[rbp-104], 0
; 设置变量v
    mov QWORD[rbp-112], 0
; 设置变量i




    for_68: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_68_end
    for_68_body:


    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-112]
    add RAX, RBX
    movzx RAX, BYTE [RAX]
    mov BYTE[rbp-113], al
; 设置变量b
    mov QWORD[rbp-121], 0
; 设置变量d
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 48
    jb else_if_340
    and_mid_38:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 57
    jnbe else_if_340
    if_340:
    movzx RAX, BYTE[rbp-113]
    mov RBX, 48
    mov QWORD[rbp-121], RAX
    sub QWORD[rbp-121], RBX
; 设置变量d
    jmp end_if_340
    else_if_340:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 97
    jb else_if_341
    and_mid_39:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 122
    jnbe else_if_341
    if_341:
    movzx RAX, BYTE[rbp-113]
    mov RBX, 97
    sub RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-121], RAX
    add QWORD[rbp-121], RBX
; 设置变量d
    jmp end_if_341
    else_if_341:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 65
    jb else_if_342
    and_mid_40:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 90
    jnbe else_if_342
    if_342:
    movzx RAX, BYTE[rbp-113]
    mov RBX, 65
    sub RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-121], RAX
    add QWORD[rbp-121], RBX
; 设置变量d
    jmp end_if_342
    else_if_342:
    mov RAX, 0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseUint
    end_if_342:
    end_if_341:
    end_if_340:
    mov RAX, QWORD[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jl end_if_343
    if_343:
    mov RAX, 0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseUint
    end_if_343:
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-72]
    imul RAX, RBX
    mov RBX, QWORD[rbp-121]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量v
    mov RAX, QWORD[rbp-112]
    mov RBX, 1
    mov QWORD[rbp-112], RAX
    add QWORD[rbp-112], RBX
; 设置变量i
    for_68_continue:


    jmp for_68; for循环
    for_68_end: ; for循环结束
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    mov RDX, 1
; return值存入RDX
    jmp func_end_std_strings_parseUint
    func_end_std_strings_parseUint:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_digitToF64 progbits alloc exec nowrite align=16
global std_strings_digitToF64
; ==============================
; Function: std_strings_digitToF64
std_strings_digitToF64:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jne end_if_344
    if_344:
    mov RAX, 0x0
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_344:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 1
    jne end_if_345
    if_345:
    mov RAX, 0x3ff0000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_345:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 2
    jne end_if_346
    if_346:
    mov RAX, 0x4000000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_346:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 3
    jne end_if_347
    if_347:
    mov RAX, 0x4008000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_347:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 4
    jne end_if_348
    if_348:
    mov RAX, 0x4010000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_348:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 5
    jne end_if_349
    if_349:
    mov RAX, 0x4014000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_349:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 6
    jne end_if_350
    if_350:
    mov RAX, 0x4018000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_350:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 7
    jne end_if_351
    if_351:
    mov RAX, 0x401c000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_351:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 8
    jne end_if_352
    if_352:
    mov RAX, 0x4020000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_352:
    mov RAX, 0x4022000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    func_end_std_strings_digitToF64:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_parseFloat progbits alloc exec nowrite align=16
global std_strings_parseFloat
; ==============================
; Function: std_strings_parseFloat
std_strings_parseFloat:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 216; 分配局部变量空间(216字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
    mov QWORD[rbp-72], RAX
; 设置变量sLen
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_353
    if_353:
    mov RAX, 0x0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_353:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-80], RAX
; 设置变量p
    mov RAX, QWORD[rbp-80]
    mov QWORD[rbp-88], RAX
; 设置变量pU8
    mov QWORD[rbp-96], 0
; 设置变量i
    mov DWORD[rbp-104], 0; 64bit low
    mov DWORD[rbp-100], 1072693248; 64bit high
; 设置变量sign
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-96]
    add RAX, RBX
    movzx RAX, BYTE [RAX]
; left operand
    cmp RAX, 43
    jne else_if_354
    if_354:
    mov RAX, QWORD[rbp-96]
    mov RBX, 1
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量i
    jmp end_if_354
    else_if_354:
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-96]
    add RAX, RBX
    movzx RAX, BYTE [RAX]
; left operand
    cmp RAX, 45
    jne end_if_355
    if_355:
    mov DWORD[rbp-104], 0; 64bit low
    mov DWORD[rbp-100], 3220176896; 64bit high
; 设置变量sign
    mov RAX, QWORD[rbp-96]
    mov RBX, 1
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量i
    end_if_355:
    end_if_354:
    mov DWORD[rbp-112], 0; 64bit low
    mov DWORD[rbp-108], 0; 64bit high
; 设置变量intPart
    mov BYTE[rbp-113], 0
; 设置变量sawDigit




    for_69: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_69_end
    for_and_mid_4:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-96]
    add RAX, RBX
    movzx RAX, BYTE [RAX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isDigitByte
; condition
    test RAX, RAX
    jz for_69_end
    for_69_body:


    mov RAX, QWORD[rbp-112]
    mov RBX, 0x4024000000000000
    movq XMM0, RAX
    movq XMM1, RBX
    mulsd XMM0, XMM1
    movq RAX, XMM0
    mov RBX, RAX
    sub rsp, 16; register args buffer
    mov RDX, QWORD[rbp-88]
    mov RSI, QWORD[rbp-96]
    add RDX, RSI
    movzx RAX, BYTE [RDX]
    movzx RAX, al; zero-extend u8
    mov RCX, RAX
    mov RDX, 48
    mov QWORD [rsp+0], RCX
    sub QWORD [rsp+0], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_digitToF64
    movq XMM0, RBX
    movq XMM1, RAX
    addsd XMM0, XMM1
    movq QWORD[rbp-112], XMM0
; 设置变量intPart
    mov BYTE[rbp-113], 1
; 设置变量sawDigit
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    for_69_continue:


    jmp for_69; for循环
    for_69_end: ; for循环结束
    mov DWORD[rbp-121], 0; 64bit low
    mov DWORD[rbp-117], 0; 64bit high
; 设置变量frac
    mov DWORD[rbp-129], 0; 64bit low
    mov DWORD[rbp-125], 1072693248; 64bit high
; 设置变量fracDiv
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge end_if_356
    and_mid_41:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 46
    jne end_if_356
    if_356:
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i




    for_70: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_70_end
    for_and_mid_5:
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isDigitByte
; condition
    test RAX, RAX
    jz for_70_end
    for_70_body:


    mov RCX, QWORD[rbp-121]
    mov RBX, 0x4024000000000000
    movq XMM0, RCX
    movq XMM1, RBX
    mulsd XMM0, XMM1
    movq RCX, XMM0
    mov RBX, RCX
    sub rsp, 16; register args buffer
    mov RDX, QWORD[rbp-88]
    mov RSI, QWORD[rbp-96]
    add RDX, RSI
    movzx RAX, BYTE [RDX]
    movzx RAX, al; zero-extend u8
    mov RCX, RAX
    mov RDX, 48
    mov QWORD [rsp+0], RCX
    sub QWORD [rsp+0], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_digitToF64
    movq XMM0, RBX
    movq XMM1, RAX
    addsd XMM0, XMM1
    movq QWORD[rbp-121], XMM0
; 设置变量frac
    mov RCX, QWORD[rbp-129]
    mov RAX, 0x4024000000000000
    movq XMM0, RCX
    movq XMM1, RAX
    mulsd XMM0, XMM1
    movq QWORD[rbp-129], XMM0
; 设置变量fracDiv
    mov BYTE[rbp-113], 1
; 设置变量sawDigit
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    for_70_continue:


    jmp for_70; for循环
    for_70_end: ; for循环结束
    end_if_356:
    movzx RCX, BYTE[rbp-113]
    cmp RCX, 0
    sete cl
    movzx RCX, cl
    mov RAX, RCX
; condition
    test RAX, RAX
    jz end_if_357
    if_357:
    mov RAX, 0x0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_357:
    mov RAX, QWORD[rbp-121]
    mov RCX, QWORD[rbp-129]
    movq XMM0, RAX
    movq XMM1, RCX
    divsd XMM0, XMM1
    movq RAX, XMM0
    mov RCX, QWORD[rbp-112]
    mov QWORD[rbp-137], RCX
    movq XMM0, QWORD[rbp-137]
    movq XMM1, RAX
    addsd XMM0, XMM1
    movq QWORD[rbp-137], XMM0
; 设置变量v
    mov QWORD[rbp-145], 1
; 设置变量expSign
    mov QWORD[rbp-153], 0
; 设置变量expVal
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge end_if_358
    and_mid_42:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 101
    je if_358
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 69
    je if_358
    jne end_if_358
    if_358:
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge else_if_359
    and_mid_43:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 43
    jne else_if_359
    if_359:
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    jmp end_if_359
    else_if_359:
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge end_if_360
    and_mid_44:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 45
    jne end_if_360
    if_360:
    mov QWORD[rbp-145], -1
; 设置变量expSign
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    end_if_360:
    end_if_359:
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge if_361
    sub rsp, 16; register args buffer
    mov RSI, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RSI, RAX
    movzx RAX, BYTE [RSI]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isDigitByte
    mov RCX, RAX
    cmp RCX, 0
    sete cl
    movzx RCX, cl
    mov RAX, RCX
; ||-chain leaf
    test RAX, RAX
    jnz if_361
    jz end_if_361
    if_361:
    mov RAX, 0x0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_361:




    for_71: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_71_end
    for_and_mid_6:
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isDigitByte
; condition
    test RAX, RAX
    jz for_71_end
    for_71_body:


    mov RCX, QWORD[rbp-153]
    mov RBX, 10
    imul RCX, RBX
    mov RBX, RCX
    mov RCX, QWORD[rbp-88]
    mov RDX, QWORD[rbp-96]
    add RCX, RDX
    movzx RAX, BYTE [RCX]
    mov RCX, 48
    sub RAX, RCX
    movzx RAX, al; zero-extend u8
    mov QWORD[rbp-153], RBX
    add QWORD[rbp-153], RAX
; 设置变量expVal
    mov RSI, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RSI
    add QWORD[rbp-96], RAX
; 设置变量i
    for_71_continue:


    jmp for_71; for循环
    for_71_end: ; for循环结束
    end_if_358:
    mov DWORD[rbp-161], 0; 64bit low
    mov DWORD[rbp-157], 1072693248; 64bit high
; 设置变量pow10
    mov QWORD[rbp-169], 0
; 设置变量k




    for_72: ; for循环开始
    mov RAX, QWORD[rbp-169]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-153]
; right operand
    cmp R12, RCX
    jge for_72_end
    for_and_mid_7:
    mov RAX, QWORD[rbp-169]
; left operand
    cmp RAX, 308
    jge for_72_end
    for_72_body:


    mov RSI, QWORD[rbp-161]
    mov RAX, 0x4024000000000000
    movq XMM0, RSI
    movq XMM1, RAX
    mulsd XMM0, XMM1
    movq QWORD[rbp-161], XMM0
; 设置变量pow10
    mov RSI, QWORD[rbp-169]
    mov RAX, 1
    mov QWORD[rbp-169], RSI
    add QWORD[rbp-169], RAX
; 设置变量k
    for_72_continue:


    jmp for_72; for循环
    for_72_end: ; for循环结束
    mov RAX, QWORD[rbp-145]
; left operand
    cmp RAX, 0
    jge end_if_362
    if_362:
    mov RAX, QWORD[rbp-104]
    mov RDX, QWORD[rbp-137]
    movq XMM0, RAX
    movq XMM1, RDX
    mulsd XMM0, XMM1
    movq RAX, XMM0
    mov RDX, QWORD[rbp-161]
    movq XMM0, RAX
    movq XMM1, RDX
    divsd XMM0, XMM1
    movq RAX, XMM0
; return值存入RAX
    mov RDX, 1
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_362:
    mov RAX, QWORD[rbp-104]
    mov RDX, QWORD[rbp-137]
    movq XMM0, RAX
    movq XMM1, RDX
    mulsd XMM0, XMM1
    movq RAX, XMM0
    mov RDX, QWORD[rbp-161]
    movq XMM0, RAX
    movq XMM1, RDX
    mulsd XMM0, XMM1
    movq RAX, XMM0
; return值存入RAX
    mov RDX, 1
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    func_end_std_strings_parseFloat:
    add rsp, 216; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_isDigitByte progbits alloc exec nowrite align=16
global std_strings_isDigitByte
; ==============================
; Function: std_strings_isDigitByte
std_strings_isDigitByte:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov BYTE [rbp-48], DIL; 保存参数0到栈
    movzx RAX, BYTE[rbp-48]
    mov RBX, 48
    cmp RAX, RBX
    setge al
    movzx RAX, al
    movzx RBX, BYTE[rbp-48]
    mov RCX, 57
    cmp RBX, RCX
    setle bl
    movzx RBX, bl
    and RAX, RBX
; return值存入RAX
    jmp func_end_std_strings_isDigitByte
    func_end_std_strings_isDigitByte:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_isDigit progbits alloc exec nowrite align=16
global std_strings_isDigit
; ==============================
; Function: std_strings_isDigit
std_strings_isDigit:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov BYTE [rbp-48], DIL; 保存参数0到栈
    movzx RAX, BYTE[rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量bi
    mov RAX, QWORD[rbp-56]
    mov RBX, 48
    cmp RAX, RBX
    setge al
    movzx RAX, al
    mov RBX, QWORD[rbp-56]
    mov RCX, 57
    cmp RBX, RCX
    setle bl
    movzx RBX, bl
    and RAX, RBX
; return值存入RAX
    jmp func_end_std_strings_isDigit
    func_end_std_strings_isDigit:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_isAlpha progbits alloc exec nowrite align=16
global std_strings_isAlpha
; ==============================
; Function: std_strings_isAlpha
std_strings_isAlpha:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov BYTE [rbp-48], DIL; 保存参数0到栈
    movzx RAX, BYTE[rbp-48]
    mov RBX, 65
    cmp RAX, RBX
    setge al
    movzx RAX, al
    movzx RBX, BYTE[rbp-48]
    mov RCX, 90
    cmp RBX, RCX
    setle bl
    movzx RBX, bl
    and RAX, RBX
    movzx RBX, BYTE[rbp-48]
    mov RCX, 97
    cmp RBX, RCX
    setge bl
    movzx RBX, bl
    movzx RCX, BYTE[rbp-48]
    mov RDX, 122
    cmp RCX, RDX
    setle cl
    movzx RCX, cl
    and RBX, RCX
    or RAX, RBX
; return值存入RAX
    jmp func_end_std_strings_isAlpha
    func_end_std_strings_isAlpha:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_isIntDigit progbits alloc exec nowrite align=16
global std_strings_isIntDigit
; ==============================
; Function: std_strings_isIntDigit
std_strings_isIntDigit:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov BYTE [rbp-48], DIL; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 0
; 设置变量d
    movzx RAX, BYTE[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量bi
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 48
    jl else_if_363
    and_mid_45:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 57
    jg else_if_363
    if_363:
    mov RAX, QWORD[rbp-72]
    mov RBX, 48
    mov QWORD[rbp-64], RAX
    sub QWORD[rbp-64], RBX
; 设置变量d
    jmp end_if_363
    else_if_363:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 97
    jl else_if_364
    and_mid_46:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 102
    jg else_if_364
    if_364:
    mov RBX, QWORD[rbp-72]
    mov RAX, 97
    sub RBX, RAX
    mov RAX, 10
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量d
    jmp end_if_364
    else_if_364:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 65
    jl else_if_365
    and_mid_47:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 70
    jg else_if_365
    if_365:
    mov RBX, QWORD[rbp-72]
    mov RAX, 65
    sub RBX, RAX
    mov RAX, 10
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量d
    jmp end_if_365
    else_if_365:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_isIntDigit
    end_if_365:
    end_if_364:
    end_if_363:
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-56]
    cmp RAX, RBX
    setl al
    movzx RAX, al
; return值存入RAX
    jmp func_end_std_strings_isIntDigit
    func_end_std_strings_isIntDigit:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_fromByte progbits alloc exec nowrite align=16
global std_strings_fromByte
; ==============================
; Function: std_strings_fromByte
std_strings_fromByte:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-72], R10; 保存返回槽地址
    mov BYTE [rbp-48], DIL; 保存参数0到栈
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 2
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-56], RAX
; 设置变量buf
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量bufu8
    movzx RAX, BYTE[rbp-48]
    mov RBX, QWORD[rbp-64]
    mov BYTE [RBX], al
; expression statement
    mov RAX, 0
    mov RBX, QWORD[rbp-64]
    mov RCX, 1
    add RBX, RCX
    mov BYTE [RBX], al
; expression statement
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov QWORD [rsp+16], 1
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-96]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-96]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [RBP-96+8]
    mov RAX, QWORD [RBP-96+16]
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_fromByte
    func_end_std_strings_fromByte:
    add rsp, 104; 清理局部变量 + 对齐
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


section .text.std_strings_eq progbits alloc exec nowrite align=16
global std_strings_eq
global __string_eq
; ==============================
; Function: std_strings_eq
__string_eq:
std_strings_eq:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_compare
; left operand
    cmp RAX, 0
    jne end_if_366
    if_366:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_eq
    end_if_366:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_eq
    func_end_std_strings_eq:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_ne progbits alloc exec nowrite align=16
global std_strings_ne
global __string_ne
; ==============================
; Function: std_strings_ne
__string_ne:
std_strings_ne:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RAX, QWORD [rbp-88]
    mov QWORD [rsp+24+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rsp+24+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rsp+24+16], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数1
    mov R9, QWORD [rsp+40]; 装载参数1
    add rsp, 48; 释放寄存器参数 buffer
    call std_strings_compare
; left operand
    cmp RAX, 0
    je end_if_367
    if_367:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_ne
    end_if_367:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_ne
    func_end_std_strings_ne:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_toCstring progbits alloc exec nowrite align=16
global std_strings_toCstring
global __string_toCstring
; ==============================
; Function: std_strings_toCstring
__string_toCstring:
std_strings_toCstring:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov RDI, QWORD [rbp-64]
    mov RSI, QWORD [rbp-64+8]
    mov RDX, QWORD [rbp-64+16]
    call __string_len
    mov QWORD[rbp-72], RAX
; 设置变量n
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量bufN
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-88], RAX
; 设置变量buf
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-96], RAX
; 设置变量src
    mov QWORD[rbp-104], 0
; 设置变量i




    for_73: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_73_end
    for_73_body:


    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-104]
    mov QWORD[rbp-112], RAX
    add QWORD[rbp-112], RBX
; 设置变量_dst
    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-104]
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量_src
    mov RAX, QWORD[rbp-120]
    movzx RAX, BYTE [RAX]
    mov QWORD[rbp-128], RAX
; 设置变量_ch
    mov RAX, QWORD[rbp-128]
    mov RBX, QWORD[rbp-112]
    mov BYTE [RBX], al
; expression statement
    mov RAX, QWORD[rbp-104]
    mov RBX, 1
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量i
    for_73_continue:


    jmp for_73; for循环
    for_73_end: ; for循环结束
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-72]
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RBX
; 设置变量_tail
    mov RAX, 0
    mov RBX, QWORD[rbp-136]
    mov BYTE [RBX], al
; expression statement
    mov QWORD[rbp-144], 0
; 设置变量r
    lea RAX, [rbp-144]
    mov QWORD[rbp-152], RAX
; 设置变量rp
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-152]
    mov QWORD [RAX], RBX
; expression statement
    mov RAX, QWORD[rbp-144]
; return值存入RAX
    jmp func_end_std_strings_toCstring
    func_end_std_strings_toCstring:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_toU64 progbits alloc exec nowrite align=16
global std_strings_toU64
global __string_toU64
; ==============================
; Function: std_strings_toU64
__string_toU64:
std_strings_toU64:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    lea RAX, [rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量p
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量_p12
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_strings_toU64
    func_end_std_strings_toU64:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_fromI64 progbits alloc exec nowrite align=16
global std_strings_fromI64
global __string_fromI64
; ==============================
; Function: std_strings_fromI64
__string_fromI64:
std_strings_fromI64:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD[rbp-56], 0
; 设置变量x
    lea RAX, [rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量p
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量_p13
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-72]
    mov QWORD [RBX], RAX
; expression statement
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end_std_strings_fromI64
    func_end_std_strings_fromI64:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_toString progbits alloc exec nowrite align=16
global std_strings_toString
global __string_toString
; ==============================
; Function: std_strings_toString
__string_toString:
std_strings_toString:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 280; 分配局部变量空间(280字节, 含对齐)
    mov QWORD [rbp-248], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov BYTE[rbp-57], 0
; 设置变量neg
    mov QWORD[rbp-65], 0
; 设置变量num
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 0
    jge else_if_368
    if_368:
    mov BYTE[rbp-57], 1
; 设置变量neg
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], 0
    sub QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_toU64
    mov QWORD[rbp-65], RAX
; 设置变量num
    jmp end_if_368
    else_if_368:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_toU64
    mov QWORD[rbp-65], RAX
; 设置变量num
    end_if_368:
    mov QWORD[rbp-73], 1
; 设置变量digits
    mov RAX, QWORD[rbp-65]
    mov QWORD[rbp-81], RAX
; 设置变量tmp




    for_74: ; for循环开始
    mov RAX, QWORD[rbp-81]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jl for_74_end
    for_74_body:


    mov RAX, QWORD[rbp-81]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-81], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-81]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-81], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量tmp
    mov RAX, QWORD[rbp-73]
    mov RBX, 1
    mov QWORD[rbp-73], RAX
    add QWORD[rbp-73], RBX
; 设置变量digits
    for_74_continue:


    jmp for_74; for循环
    for_74_end: ; for循环结束
    mov RAX, QWORD[rbp-73]
    mov QWORD[rbp-89], RAX
; 设置变量total
    movzx RAX, BYTE[rbp-57]
; condition
    test RAX, RAX
    jz end_if_369
    if_369:
    mov RAX, QWORD[rbp-89]
    mov RBX, 1
    mov QWORD[rbp-89], RAX
    add QWORD[rbp-89], RBX
; 设置变量total
    end_if_369:
    mov RAX, QWORD[rbp-89]
    mov RBX, 1
    mov QWORD[rbp-97], RAX
    add QWORD[rbp-97], RBX
; 设置变量bufN
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-97]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-105], RAX
; 设置变量buf
    mov RAX, QWORD[rbp-65]
    mov QWORD[rbp-113], RAX
; 设置变量v
    mov RAX, QWORD[rbp-113]
; left operand
    cmp RAX, 0
    jne else_if_370
    if_370:
    mov RAX, QWORD[rbp-105]
    mov QWORD[rbp-121], RAX
; 设置变量_p14
    mov RAX, 48
    mov RBX, QWORD[rbp-121]
    mov BYTE [RBX], al
; expression statement
    jmp end_if_370
    else_if_370:
    mov QWORD[rbp-129], 0
; 设置变量i




    for_75: ; for循环开始
    mov RAX, QWORD[rbp-113]
; left operand
    cmp RAX, 0
    jle for_75_end
    for_75_body:


    mov RAX, QWORD[rbp-113]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-137], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-137]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-137], rdx
    pop RAX; 恢复RAX(左子结果)
; 设置变量digit
    mov QWORD[rbp-145], 0
; 设置变量ch
    mov RAX, QWORD[rbp-137]
; left operand
    cmp RAX, 10
    jge else_if_371
    if_371:
    mov RAX, QWORD[rbp-137]
    mov RBX, 48
    mov QWORD[rbp-145], RAX
    add QWORD[rbp-145], RBX
; 设置变量ch
    jmp end_if_371
    else_if_371:
    mov RAX, QWORD[rbp-137]
; left operand
    cmp RAX, 36
    jge else_if_372
    if_372:
    mov RAX, QWORD[rbp-137]
    mov RBX, 97
    add RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-145], RAX
    sub QWORD[rbp-145], RBX
; 设置变量ch
    jmp end_if_372
    else_if_372:
    mov RAX, QWORD[rbp-137]
    mov RBX, 65
    add RAX, RBX
    mov RBX, 36
    mov QWORD[rbp-145], RAX
    sub QWORD[rbp-145], RBX
; 设置变量ch
    end_if_372:
    end_if_371:
    mov RAX, QWORD[rbp-89]
    mov RBX, 1
    sub RAX, RBX
    mov RBX, QWORD[rbp-129]
    sub RAX, RBX
    mov RBX, QWORD[rbp-105]
    mov QWORD[rbp-153], RBX
    add QWORD[rbp-153], RAX
; 设置变量_p15
    mov RBX, QWORD[rbp-145]
    mov RAX, QWORD[rbp-153]
    mov BYTE [RAX], bl
; expression statement
    mov RAX, QWORD[rbp-113]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-113], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-113]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-113], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量v
    mov RAX, QWORD[rbp-129]
    mov RBX, 1
    mov QWORD[rbp-129], RAX
    add QWORD[rbp-129], RBX
; 设置变量i
    for_75_continue:


    jmp for_75; for循环
    for_75_end: ; for循环结束
    end_if_370:
    movzx RAX, BYTE[rbp-57]
; condition
    test RAX, RAX
    jz end_if_373
    if_373:
    mov RAX, QWORD[rbp-105]
    mov QWORD[rbp-161], RAX
; 设置变量_p16
    mov RAX, 45
    mov RBX, QWORD[rbp-161]
    mov BYTE [RBX], al
; expression statement
    end_if_373:
    mov RAX, QWORD[rbp-105]
    mov RBX, QWORD[rbp-89]
    mov QWORD[rbp-169], RAX
    add QWORD[rbp-169], RBX
; 设置变量_p17
    mov RAX, 0
    mov RBX, QWORD[rbp-169]
    mov BYTE [RBX], al
; expression statement
    mov QWORD [rbp-193], 0
    mov QWORD [rbp-193+8], 0
    mov QWORD [rbp-193+16], 0
    ; 零值容器 s
    lea RAX, [rbp-193]
    mov QWORD[rbp-201], RAX
; 设置变量p
    mov RAX, QWORD[rbp-105]
    mov QWORD[rbp-209], RAX
; 设置变量b
    mov RAX, QWORD[rbp-201]
    mov QWORD[rbp-217], RAX
; 设置变量_p18
    mov RBX, QWORD[rbp-209]
    mov RAX, QWORD[rbp-217]
    mov QWORD [RAX], RBX
; expression statement
    mov RAX, QWORD[rbp-201]
    mov RBX, 8
    mov QWORD[rbp-225], RAX
    add QWORD[rbp-225], RBX
; 设置变量_p19
    mov RAX, QWORD[rbp-89]
    mov RBX, QWORD[rbp-225]
    mov QWORD [RBX], RAX
; expression statement
    mov RAX, QWORD[rbp-201]
    mov RBX, 16
    mov QWORD[rbp-233], RAX
    add QWORD[rbp-233], RBX
; 设置变量_p20
    mov RAX, QWORD[rbp-89]
    mov RBX, QWORD[rbp-233]
    mov QWORD [RBX], RAX
; expression statement
    mov RAX, QWORD [rbp-193]
    mov QWORD [rbp-272+0], RAX
    mov RAX, QWORD [rbp-193+8]
    mov QWORD [rbp-272+8], RAX
    mov RAX, QWORD [rbp-193+16]
    mov QWORD [rbp-272+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-248]; 恢复返回槽地址
    mov RAX, QWORD [rbp-272]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-264]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-256]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_toString
    func_end_std_strings_toString:
    add rsp, 280; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_parse progbits alloc exec nowrite align=16
global std_strings_parse
global __string_parse
; ==============================
; Function: std_strings_parse
__string_parse:
std_strings_parse:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 232; 分配局部变量空间(232字节, 含对齐)
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-72], RCX; 保存参数1到栈
    lea RAX, [rbp-64]
    mov QWORD[rbp-80], RAX
; 设置变量p
    mov RAX, QWORD[rbp-80]
    mov QWORD[rbp-88], RAX
; 设置变量_p21
    mov RAX, QWORD[rbp-88]
    mov RAX, QWORD [RAX]
    mov QWORD[rbp-96], RAX
; 设置变量ptrVal
    mov RAX, QWORD[rbp-80]
    mov RBX, 8
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量_p22
    mov RAX, QWORD[rbp-104]
    mov RAX, QWORD [RAX]
    mov QWORD[rbp-112], RAX
; 设置变量n
    mov QWORD[rbp-120], 0
; 设置变量i
    mov BYTE[rbp-121], 0
; 设置变量neg
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-129], RAX
; 设置变量_p23
    mov RAX, QWORD[rbp-129]
    movzx RAX, BYTE [RAX]
    mov QWORD[rbp-137], RAX
; 设置变量c
    mov RAX, QWORD[rbp-137]
; left operand
    cmp RAX, 45
    jne end_if_374
    if_374:
    mov BYTE[rbp-121], 1
; 设置变量neg
    mov QWORD[rbp-120], 1
; 设置变量i
    end_if_374:
    mov QWORD[rbp-145], 0
; 设置变量val
    mov BYTE[rbp-146], 0
; 设置变量bad




    for_76: ; for循环开始
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-112]
; right operand
    cmp R12, RCX
    jge for_76_end
    for_76_body:


    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-154], RAX
    add QWORD[rbp-154], RBX
; 设置变量_p24
    mov RAX, QWORD[rbp-154]
    movzx RAX, BYTE [RAX]
    mov QWORD[rbp-162], RAX
; 设置变量d
    mov QWORD[rbp-170], 0
; 设置变量v
    mov RAX, QWORD[rbp-162]
; left operand
    cmp RAX, 48
    jl else_if_375
    and_mid_48:
    mov RAX, QWORD[rbp-162]
; left operand
    cmp RAX, 57
    jg else_if_375
    if_375:
    mov RAX, QWORD[rbp-162]
    mov RBX, 48
    mov QWORD[rbp-170], RAX
    sub QWORD[rbp-170], RBX
; 设置变量v
    jmp end_if_375
    else_if_375:
    mov RAX, QWORD[rbp-162]
; left operand
    cmp RAX, 97
    jl else_if_376
    and_mid_49:
    mov RAX, QWORD[rbp-162]
; left operand
    cmp RAX, 122
    jg else_if_376
    if_376:
    mov RAX, QWORD[rbp-162]
    mov RBX, 97
    sub RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-170], RAX
    add QWORD[rbp-170], RBX
; 设置变量v
    jmp end_if_376
    else_if_376:
    mov RAX, QWORD[rbp-162]
; left operand
    cmp RAX, 65
    jl else_if_377
    and_mid_50:
    mov RAX, QWORD[rbp-162]
; left operand
    cmp RAX, 90
    jg else_if_377
    if_377:
    mov RAX, QWORD[rbp-162]
    mov RBX, 65
    sub RAX, RBX
    mov RBX, 36
    mov QWORD[rbp-170], RAX
    add QWORD[rbp-170], RBX
; 设置变量v
    jmp end_if_377
    else_if_377:
    mov BYTE[rbp-146], 1
; 设置变量bad
    end_if_377:
    end_if_376:
    end_if_375:
    movzx RAX, BYTE[rbp-146]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_378
    if_378:
    mov RAX, QWORD[rbp-145]
    mov RBX, QWORD[rbp-72]
    imul RAX, RBX
    mov RBX, QWORD[rbp-170]
    mov QWORD[rbp-145], RAX
    add QWORD[rbp-145], RBX
; 设置变量val
    end_if_378:
    mov RAX, QWORD[rbp-120]
    mov RBX, 1
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量i
    for_76_continue:


    jmp for_76; for循环
    for_76_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-145]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_fromI64
    mov QWORD[rbp-178], RAX
; 设置变量r
    movzx RAX, BYTE[rbp-121]
; condition
    test RAX, RAX
    jz end_if_379
    if_379:
    mov RBX, QWORD[rbp-178]
    mov QWORD[rbp-178], 0
    sub QWORD[rbp-178], RBX
; 设置变量r
    end_if_379:
    mov RAX, QWORD[rbp-178]
; return值存入RAX
    jmp func_end_std_strings_parse
    func_end_std_strings_parse:
    add rsp, 232; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_notFound progbits alloc exec nowrite align=16
global std_strings_notFound
; ==============================
; Function: std_strings_notFound
std_strings_notFound:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD[rbp-48], -1
; 设置变量v
    lea RAX, [rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量p
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量_p25
    mov RBX, QWORD[rbp-64]
    mov RAX, QWORD [RBX]
; return值存入RAX
    jmp func_end_std_strings_notFound
    func_end_std_strings_notFound:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_view progbits alloc exec nowrite align=16
global std_strings_view
; ==============================
; Function: std_strings_view
std_strings_view:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-136], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov QWORD [rbp-88], 0
    mov QWORD [rbp-88+8], 0
    mov QWORD [rbp-88+16], 0
    ; 零值容器 result
    lea RAX, [rbp-88]
    mov QWORD[rbp-96], RAX
; 设置变量rp
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量_p26
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RAX, QWORD[rbp-96]
    mov RBX, 8
    mov QWORD[rbp-112], RAX
    add QWORD[rbp-112], RBX
; 设置变量_p27
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-112]
    mov QWORD [RBX], RAX
; expression statement
    mov RAX, QWORD[rbp-96]
    mov RBX, 16
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量_p28
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-120]
    mov QWORD [RBX], RAX
; expression statement
    mov RAX, QWORD [rbp-88]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [rbp-88+8]
    mov QWORD [rbp-160+8], RAX
    mov RAX, QWORD [rbp-88+16]
    mov QWORD [rbp-160+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end_std_strings_view
    func_end_std_strings_view:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_strings_indexFrom progbits alloc exec nowrite align=16
global std_strings_indexFrom
; ==============================
; Function: std_strings_indexFrom
std_strings_indexFrom:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 216; 分配局部变量空间(216字节, 含对齐)
    mov RAX, [rbp+16]; 保存栈参数2槽0到栈
    mov [rbp-96], RAX
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-88], RCX; 保存参数1槽0到栈
    mov QWORD [rbp-80], R8; 保存参数1槽1到栈
    mov QWORD [rbp-72], R9; 保存参数1槽2到栈
    mov RDI, QWORD [rbp-64]
    mov RSI, QWORD [rbp-64+8]
    mov RDX, QWORD [rbp-64+16]
    call __string_len
    mov QWORD[rbp-104], RAX
; 设置变量sLen
    mov RDI, QWORD [rbp-88]
    mov RSI, QWORD [rbp-88+8]
    mov RDX, QWORD [rbp-88+16]
    call __string_len
    mov QWORD[rbp-112], RAX
; 设置变量tLen
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    jne end_if_380
    if_380:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    end_if_380:
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jle end_if_381
    if_381:
    call std_strings_notFound
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    end_if_381:
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-120], RAX
; 设置变量sPtr
    mov RAX, QWORD [rbp-88]
    mov QWORD [rbp-128], RAX
; 设置变量tPtr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-136], RAX
; 设置变量i
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-144], RAX
    sub QWORD[rbp-144], RBX
; 设置变量limit




    for_77: ; for循环开始
    mov RAX, QWORD[rbp-136]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-144]
; right operand
    cmp R12, RCX
    jg for_77_end
    for_77_body:


    mov BYTE[rbp-145], 1
; 设置变量found
    mov QWORD[rbp-153], 0
; 设置变量j




    for_78: ; for循环开始
    mov RAX, QWORD[rbp-153]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-112]
; right operand
    cmp R12, RCX
    jge for_78_end
    for_78_body:


    mov RAX, QWORD[rbp-120]
    mov RBX, QWORD[rbp-136]
    add RAX, RBX
    mov RBX, QWORD[rbp-153]
    mov QWORD[rbp-161], RAX
    add QWORD[rbp-161], RBX
; 设置变量_p29
    mov RAX, QWORD[rbp-128]
    mov RBX, QWORD[rbp-153]
    mov QWORD[rbp-169], RAX
    add QWORD[rbp-169], RBX
; 设置变量_p30
    mov RAX, QWORD[rbp-161]
    movzx RAX, BYTE [RAX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RAX, QWORD[rbp-169]
    movzx RCX, BYTE [RAX]
; right operand
    cmp R12, RCX
    je end_if_382
    if_382:
    mov BYTE[rbp-145], 0
; 设置变量found
    jmp for_78_end
    end_if_382:
    mov RAX, QWORD[rbp-153]
    mov RBX, 1
    mov QWORD[rbp-153], RAX
    add QWORD[rbp-153], RBX
; 设置变量j
    for_78_continue:


    jmp for_78; for循环
    for_78_end: ; for循环结束
    movzx RAX, BYTE[rbp-145]
; condition
    test RAX, RAX
    jz end_if_383
    if_383:
    mov RAX, QWORD[rbp-136]
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    end_if_383:
    mov RAX, QWORD[rbp-136]
    mov RBX, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RBX
; 设置变量i
    for_77_continue:


    jmp for_77; for循环
    for_77_end: ; for循环结束
    call std_strings_notFound
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    func_end_std_strings_indexFrom:
    add rsp, 216; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__Diag progbits alloc exec nowrite align=16
global std_slices_push__T__Diag
; ==============================
; Function: std_slices_push__T__Diag
std_slices_push__T__Diag:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_384
    if_384:
    jmp func_end_std_slices_push__T__Diag
    end_if_384:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_385
    if_385:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Diag
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_385:
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jl end_if_386
    if_386:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Diag
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_386:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__Diag
    mov QWORD[rbp-96], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量valPtr
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-80]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    add QWORD[RBX+8], RCX
; 设置变量hdr.n
    func_end_std_slices_push__T__Diag:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_len__T__Node progbits alloc exec nowrite align=16
global std_slices_len__T__Node
; ==============================
; Function: std_slices_len__T__Node
std_slices_len__T__Node:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
; return值存入RAX
    jmp func_end_std_slices_len__T__Node
    func_end_std_slices_len__T__Node:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__Node progbits alloc exec nowrite align=16
global std_slices_push__T__Node
; ==============================
; Function: std_slices_push__T__Node
std_slices_push__T__Node:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_387
    if_387:
    jmp func_end_std_slices_push__T__Node
    end_if_387:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_388
    if_388:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Node
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_388:
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jl end_if_389
    if_389:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Node
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_389:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__Node
    mov QWORD[rbp-96], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量valPtr
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-80]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    add QWORD[RBX+8], RCX
; 设置变量hdr.n
    func_end_std_slices_push__T__Node:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__Arg progbits alloc exec nowrite align=16
global std_slices_push__T__Arg
; ==============================
; Function: std_slices_push__T__Arg
std_slices_push__T__Arg:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_390
    if_390:
    jmp func_end_std_slices_push__T__Arg
    end_if_390:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_391
    if_391:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Arg
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_391:
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jl end_if_392
    if_392:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Arg
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_392:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__Arg
    mov QWORD[rbp-96], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量valPtr
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-80]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    add QWORD[RBX+8], RCX
; 设置变量hdr.n
    func_end_std_slices_push__T__Arg:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__snap progbits alloc exec nowrite align=16
global std_slices_push__T__snap
; ==============================
; Function: std_slices_push__T__snap
std_slices_push__T__snap:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-64], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-56], RDX; 保存参数1槽1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 0
    jne end_if_393
    if_393:
    jmp func_end_std_slices_push__T__snap
    end_if_393:
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-80], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-96], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 0
    jne end_if_394
    if_394:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__snap
; expression statement
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-96], RAX
; 设置变量curCap
    end_if_394:
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jl end_if_395
    if_395:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__snap
; expression statement
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-96], RAX
; 设置变量curCap
    end_if_395:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__snap
    mov QWORD[rbp-104], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-104]
    mov QWORD[rbp-112], RAX
; 设置变量valPtr
    mov RAX, QWORD [rbp-112]
    mov R14, QWORD [rbp-112]
    sub rsp, 16
    mov RAX, QWORD [rbp-64]
    mov QWORD [rsp+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rsp+8], RAX
    mov RBX, rsp; copySlots base
    mov RAX, QWORD [RBX]
    mov QWORD [R14+0], RAX
    mov RAX, QWORD [RBX+8]
    mov QWORD [R14+8], RAX
    add rsp, 16
; expression statement
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, QWORD[rbp-88]
    mov RDX, 1
    mov QWORD[RBX+8], RCX
    add QWORD[RBX+8], RDX
; 设置变量hdr.n
    func_end_std_slices_push__T__snap:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_len__T__snap progbits alloc exec nowrite align=16
global std_slices_len__T__snap
; ==============================
; Function: std_slices_len__T__snap
std_slices_len__T__snap:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
; return值存入RAX
    jmp func_end_std_slices_len__T__snap
    func_end_std_slices_len__T__snap:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_pop__T__snap progbits alloc exec nowrite align=16
global std_slices_pop__T__snap
; ==============================
; Function: std_slices_pop__T__snap
std_slices_pop__T__snap:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-120], R10; 保存返回槽地址
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-72], RAX
; 设置变量n
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-56]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD [rsp+8], RAX
    sub QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__snap
    mov QWORD[rbp-80], RAX
; 设置变量ptr0
    mov RAX, QWORD[rbp-80]
    mov [rbp-96], RAX
; 设置变量outPtr
    mov RAX, QWORD [rbp-96]
    mov RBX, QWORD [rbp-96] ; copySlots base
    mov RAX, QWORD [RBX]
    mov QWORD [rbp-112+0], RAX
    mov RAX, QWORD [RBX+8]
    mov QWORD [rbp-112+8], RAX
; 设置变量out
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-72]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    sub QWORD[RBX+8], RCX
; 设置变量hdr.n
    mov RAX, QWORD [rbp-112]
    mov QWORD [rbp-136+0], RAX
    mov RAX, QWORD [rbp-112+8]
    mov QWORD [rbp-136+8], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-120]; 恢复返回槽地址
    mov RAX, QWORD [rbp-136]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10+8], RAX
    jmp func_end_std_slices_pop__T__snap
    func_end_std_slices_pop__T__snap:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_maps_get__K__string progbits alloc exec nowrite align=16
global std_maps_get__K__string
; ==============================
; Function: std_maps_get__K__string
std_maps_get__K__string:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 360; 分配局部变量空间(360字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    mov QWORD [rbp-80], R8; 保存参数2到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-88], RAX
; 设置变量mp
    mov QWORD[rbp-96], 8
; 设置变量ps
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量psU
    mov QWORD[rbp-112], 24
; 设置变量kI
    mov RAX, QWORD[rbp-112]
    mov QWORD[rbp-120], RAX
; 设置变量kszU
    mov RAX, QWORD[rbp-104]
    mov RBX, 3
    mov QWORD[rbp-128], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-128]
    imul RAX, qword [rsp]
    mov QWORD[rbp-128], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量strK
    mov QWORD[rbp-136], 0
; 设置变量isStr
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-128]
; right operand
    cmp R12, RCX
    jne end_if_396
    if_396:
    mov QWORD[rbp-136], 1
; 设置变量isStr
    end_if_396:
    lea RAX, [rbp-72]
    mov QWORD[rbp-144], RAX
; 设置变量keyAddr
    mov RAX, QWORD[rbp-144]
    mov QWORD[rbp-152], RAX
; 设置变量kData
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-160], RAX
; 设置变量kLen
    mov RAX, QWORD[rbp-136]
; left operand
    cmp RAX, 1
    jne end_if_397
    if_397:
    mov RAX, QWORD[rbp-144]
    mov QWORD[rbp-168], RAX
; 设置变量sv
    mov RBX, QWORD [RBP-168]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-152], RAX
; 设置变量kData
    mov RBX, QWORD [RBP-168]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-160], RAX
; 设置变量kLen
    end_if_397:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-160]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_maps_fnv1a
    mov DWORD[rbp-172], EAX
; 设置变量h
    mov EAX, DWORD[rbp-172]
    mov QWORD[rbp-180], RAX
; 设置变量hv
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-188], RAX
; 设置变量capU
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+40]
    mov QWORD[rbp-196], RAX
; 设置变量rowU
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-204], RAX
; 设置变量slots
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+32]
    mov QWORD[rbp-212], RAX
; 设置变量vszU
    mov RAX, QWORD[rbp-104]
    mov QWORD[rbp-220], RAX
; 设置变量keyOffU
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-104]
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp-120]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RCX, QWORD[rbp-104]
    mov QWORD [rsp+8], RCX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_maps_roundUpU
    mov QWORD[rbp-228], RBX
    add QWORD[rbp-228], RAX
; 设置变量valOffU
    mov RAX, QWORD[rbp-188]
    mov RBX, 1
    sub RAX, RBX
    mov RBX, QWORD[rbp-180]
    mov QWORD[rbp-236], RBX
    and QWORD[rbp-236], RAX
; 设置变量idx
    mov RCX, QWORD[rbp-236]
    mov QWORD[rbp-244], RCX
; 设置变量widx
    mov QWORD[rbp-252], 0
; 设置变量steps
    mov QWORD[rbp-260], 0
; 设置变量found
    mov QWORD[rbp-268], 0
; 设置变量stopG




    for_79: ; for循环开始
    mov RAX, QWORD[rbp-252]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-188]
; right operand
    cmp R12, RCX
    jnb for_79_end
    for_79_body:


    mov RAX, QWORD[rbp-244]
    mov RBX, QWORD[rbp-196]
    imul RAX, RBX
    mov RBX, QWORD[rbp-204]
    mov QWORD[rbp-276], RBX
    add QWORD[rbp-276], RAX
; 设置变量sb
    mov RCX, QWORD[rbp-276]
    mov QWORD[rbp-284], RCX
; 设置变量mP
    mov RBX, QWORD[rbp-284]
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-285], al
; 设置变量meta
    movzx RAX, BYTE[rbp-285]
; left operand
    cmp RAX, 1
    jne else_if_398
    if_398:
    mov RBX, QWORD[rbp-276]
    mov RAX, QWORD[rbp-220]
    mov QWORD[rbp-293], RBX
    add QWORD[rbp-293], RAX
; 设置变量kf
    mov BYTE[rbp-294], 0
; 设置变量same
    mov RAX, QWORD[rbp-136]
; left operand
    cmp RAX, 1
    jne else_if_399
    if_399:
    mov RCX, QWORD[rbp-293]
    mov QWORD[rbp-302], RCX
; 设置变量sv2
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-302]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD [RBP-302]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RCX, QWORD[rbp-152]
    mov QWORD [rsp+16], RCX
; 参数2
    mov RCX, QWORD[rbp-160]
    mov QWORD [rsp+24], RCX
; 参数3
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    add rsp, 32; 释放寄存器参数 buffer
    call std_maps_bytesEq
    mov BYTE[rbp-294], al
; 设置变量same
    jmp end_if_399
    else_if_399:
    sub rsp, 32; register args buffer
    mov RCX, QWORD[rbp-293]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RCX, QWORD[rbp-120]
    mov QWORD [rsp+8], RCX
; 参数1
    mov RCX, QWORD[rbp-144]
    mov QWORD [rsp+16], RCX
; 参数2
    mov RCX, QWORD[rbp-120]
    mov QWORD [rsp+24], RCX
; 参数3
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    mov RCX, QWORD [rsp+24]; 装载参数3
    add rsp, 32; 释放寄存器参数 buffer
    call std_maps_bytesEq
    mov BYTE[rbp-294], al
; 设置变量same
    end_if_399:
    movzx RAX, BYTE[rbp-294]
; left operand
    cmp RAX, 0
    jne end_if_400
    if_400:
    mov RCX, QWORD[rbp-276]
    mov QWORD[rbp-260], RCX
; 设置变量found
    mov QWORD[rbp-268], 1
; 设置变量stopG
    end_if_400:
    jmp end_if_398
    else_if_398:
    movzx RAX, BYTE[rbp-285]
; left operand
    cmp RAX, 2
    jne else_if_401
    if_401:
    jmp end_if_401
    else_if_401:
    mov QWORD[rbp-268], 1
; 设置变量stopG
    end_if_401:
    end_if_398:
    mov RAX, QWORD[rbp-268]
; left operand
    cmp RAX, 1
    jne end_if_402
    if_402:
    mov RCX, QWORD[rbp-188]
    mov QWORD[rbp-252], RCX
; 设置变量steps
    end_if_402:
    mov RAX, QWORD[rbp-244]
    mov RBX, 1
    mov QWORD[rbp-244], RAX
    add QWORD[rbp-244], RBX
; 设置变量widx
    mov RAX, QWORD[rbp-244]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-188]
; right operand
    cmp R12, RCX
    jb end_if_403
    if_403:
    mov QWORD[rbp-244], 0
; 设置变量widx
    end_if_403:
    mov RAX, QWORD[rbp-252]
    mov RBX, 1
    mov QWORD[rbp-252], RAX
    add QWORD[rbp-252], RBX
; 设置变量steps
    for_79_continue:


    jmp for_79; for循环
    for_79_end: ; for循环结束
    mov RAX, QWORD[rbp-260]
; left operand
    cmp RAX, 0
    je end_if_404
    if_404:
    mov RAX, QWORD[rbp-260]
    mov RBX, QWORD[rbp-228]
    mov QWORD[rbp-310], RAX
    add QWORD[rbp-310], RBX
; 设置变量vf
    sub rsp, 32; register args buffer
    mov RCX, QWORD[rbp-80]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RCX, QWORD[rbp-310]
    mov QWORD [rsp+8], RCX
; 参数1
    mov RCX, QWORD[rbp-212]
    mov QWORD [rsp+16], RCX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_maps_get__K__string
    end_if_404:
    sub rsp, 32; register args buffer
    mov RCX, QWORD[rbp-80]
    mov QWORD [rsp+0], RCX
; 参数0
    mov QWORD [rsp+8], 0
; 参数1
    mov RCX, QWORD[rbp-212]
    mov QWORD [rsp+16], RCX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memset
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_maps_get__K__string
    func_end_std_maps_get__K__string:
    add rsp, 360; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__Expression progbits alloc exec nowrite align=16
global std_slices_push__T__Expression
; ==============================
; Function: std_slices_push__T__Expression
std_slices_push__T__Expression:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_405
    if_405:
    jmp func_end_std_slices_push__T__Expression
    end_if_405:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_406
    if_406:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Expression
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_406:
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jl end_if_407
    if_407:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Expression
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_407:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__Expression
    mov QWORD[rbp-96], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量valPtr
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-80]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    add QWORD[RBX+8], RCX
; 设置变量hdr.n
    func_end_std_slices_push__T__Expression:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_len__T__Arg progbits alloc exec nowrite align=16
global std_slices_len__T__Arg
; ==============================
; Function: std_slices_len__T__Arg
std_slices_len__T__Arg:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-56], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-56]
    mov QWORD[rbp-64], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
; return值存入RAX
    jmp func_end_std_slices_len__T__Arg
    func_end_std_slices_len__T__Arg:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__TypeRef progbits alloc exec nowrite align=16
global std_slices_push__T__TypeRef
; ==============================
; Function: std_slices_push__T__TypeRef
std_slices_push__T__TypeRef:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_408
    if_408:
    jmp func_end_std_slices_push__T__TypeRef
    end_if_408:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_409
    if_409:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__TypeRef
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_409:
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jl end_if_410
    if_410:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__TypeRef
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_410:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__TypeRef
    mov QWORD[rbp-96], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量valPtr
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-80]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    add QWORD[RBX+8], RCX
; 设置变量hdr.n
    func_end_std_slices_push__T__TypeRef:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__Field progbits alloc exec nowrite align=16
global std_slices_push__T__Field
; ==============================
; Function: std_slices_push__T__Field
std_slices_push__T__Field:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    jne end_if_411
    if_411:
    jmp func_end_std_slices_push__T__Field
    end_if_411:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-88]
; left operand
    cmp RAX, 0
    jne end_if_412
    if_412:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Field
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_412:
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jl end_if_413
    if_413:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Field
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-80], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-88], RAX
; 设置变量curCap
    end_if_413:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-64]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__Field
    mov QWORD[rbp-96], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量valPtr
    mov RAX, QWORD[rbp-56]
    mov RBX, QWORD[rbp-104]
    mov QWORD [RBX], RAX
; expression statement
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-80]
    mov RCX, 1
    mov QWORD[RBX+8], RAX
    add QWORD[RBX+8], RCX
; 设置变量hdr.n
    func_end_std_slices_push__T__Field:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_push__T__Name progbits alloc exec nowrite align=16
global std_slices_push__T__Name
; ==============================
; Function: std_slices_push__T__Name
std_slices_push__T__Name:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-72], RSI; 保存参数1槽0到栈
    mov QWORD [rbp-64], RDX; 保存参数1槽1到栈
    mov QWORD [rbp-56], RCX; 保存参数1槽2到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-80], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    jne end_if_414
    if_414:
    jmp func_end_std_slices_push__T__Name
    end_if_414:
    mov RAX, QWORD[rbp-80]
    mov QWORD[rbp-88], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-96], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量curCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 0
    jne end_if_415
    if_415:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Name
; expression statement
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-96], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量curCap
    end_if_415:
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jl end_if_416
    if_416:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov QWORD [rsp+8], 1
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_grow__T__Name
; expression statement
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-96], RAX
; 设置变量curLen
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量curCap
    end_if_416:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call std_slices_elemPtr__T__Name
    mov QWORD[rbp-112], RAX
; 设置变量elemAddr
    mov RAX, QWORD[rbp-112]
    mov QWORD[rbp-120], RAX
; 设置变量valPtr
    mov RAX, QWORD [rbp-120]
    mov R14, QWORD [rbp-120]
    sub rsp, 24
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+16], RAX
    mov RBX, rsp; copySlots base
    mov RAX, QWORD [RBX]
    mov QWORD [R14+0], RAX
    mov RAX, QWORD [RBX+8]
    mov QWORD [R14+8], RAX
    mov RAX, QWORD [RBX+16]
    mov QWORD [R14+16], RAX
    add rsp, 24
; expression statement
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, QWORD[rbp-96]
    mov RDX, 1
    mov QWORD[RBX+8], RCX
    add QWORD[RBX+8], RDX
; 设置变量hdr.n
    func_end_std_slices_push__T__Name:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__Diag progbits alloc exec nowrite align=16
global std_slices_grow__T__Diag
; ==============================
; Function: std_slices_grow__T__Diag
std_slices_grow__T__Diag:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_417
    if_417:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Diag
    end_if_417:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_418
    if_418:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_418
    else_if_418:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_418:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_419
    if_419:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_419:
    mov QWORD[rbp-120], 8
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Diag
    func_end_std_slices_grow__T__Diag:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__Diag progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__Diag
; ==============================
; Function: std_slices_elemPtr__T__Diag
std_slices_elemPtr__T__Diag:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 8
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__Diag
    func_end_std_slices_elemPtr__T__Diag:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__Node progbits alloc exec nowrite align=16
global std_slices_grow__T__Node
; ==============================
; Function: std_slices_grow__T__Node
std_slices_grow__T__Node:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_420
    if_420:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Node
    end_if_420:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_421
    if_421:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_421
    else_if_421:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_421:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_422
    if_422:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_422:
    mov QWORD[rbp-120], 8
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Node
    func_end_std_slices_grow__T__Node:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__Node progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__Node
; ==============================
; Function: std_slices_elemPtr__T__Node
std_slices_elemPtr__T__Node:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 8
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__Node
    func_end_std_slices_elemPtr__T__Node:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__Arg progbits alloc exec nowrite align=16
global std_slices_grow__T__Arg
; ==============================
; Function: std_slices_grow__T__Arg
std_slices_grow__T__Arg:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_423
    if_423:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Arg
    end_if_423:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_424
    if_424:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_424
    else_if_424:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_424:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_425
    if_425:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_425:
    mov QWORD[rbp-120], 8
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Arg
    func_end_std_slices_grow__T__Arg:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__Arg progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__Arg
; ==============================
; Function: std_slices_elemPtr__T__Arg
std_slices_elemPtr__T__Arg:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 8
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__Arg
    func_end_std_slices_elemPtr__T__Arg:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__snap progbits alloc exec nowrite align=16
global std_slices_grow__T__snap
; ==============================
; Function: std_slices_grow__T__snap
std_slices_grow__T__snap:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_426
    if_426:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__snap
    end_if_426:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_427
    if_427:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_427
    else_if_427:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_427:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_428
    if_428:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_428:
    mov QWORD[rbp-120], 16
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__snap
    func_end_std_slices_grow__T__snap:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__snap progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__snap
; ==============================
; Function: std_slices_elemPtr__T__snap
std_slices_elemPtr__T__snap:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 16
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__snap
    func_end_std_slices_elemPtr__T__snap:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__Expression progbits alloc exec nowrite align=16
global std_slices_grow__T__Expression
; ==============================
; Function: std_slices_grow__T__Expression
std_slices_grow__T__Expression:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_429
    if_429:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Expression
    end_if_429:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_430
    if_430:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_430
    else_if_430:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_430:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_431
    if_431:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_431:
    mov QWORD[rbp-120], 8
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Expression
    func_end_std_slices_grow__T__Expression:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__Expression progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__Expression
; ==============================
; Function: std_slices_elemPtr__T__Expression
std_slices_elemPtr__T__Expression:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 8
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__Expression
    func_end_std_slices_elemPtr__T__Expression:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__TypeRef progbits alloc exec nowrite align=16
global std_slices_grow__T__TypeRef
; ==============================
; Function: std_slices_grow__T__TypeRef
std_slices_grow__T__TypeRef:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_432
    if_432:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__TypeRef
    end_if_432:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_433
    if_433:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_433
    else_if_433:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_433:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_434
    if_434:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_434:
    mov QWORD[rbp-120], 8
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__TypeRef
    func_end_std_slices_grow__T__TypeRef:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__TypeRef progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__TypeRef
; ==============================
; Function: std_slices_elemPtr__T__TypeRef
std_slices_elemPtr__T__TypeRef:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 8
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__TypeRef
    func_end_std_slices_elemPtr__T__TypeRef:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__Field progbits alloc exec nowrite align=16
global std_slices_grow__T__Field
; ==============================
; Function: std_slices_grow__T__Field
std_slices_grow__T__Field:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_435
    if_435:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Field
    end_if_435:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_436
    if_436:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_436
    else_if_436:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_436:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_437
    if_437:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_437:
    mov QWORD[rbp-120], 8
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Field
    func_end_std_slices_grow__T__Field:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__Field progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__Field
; ==============================
; Function: std_slices_elemPtr__T__Field
std_slices_elemPtr__T__Field:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 8
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__Field
    func_end_std_slices_elemPtr__T__Field:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_grow__T__Name progbits alloc exec nowrite align=16
global std_slices_grow__T__Name
; ==============================
; Function: std_slices_grow__T__Name
std_slices_grow__T__Name:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 200; 分配局部变量空间(200字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-64], RAX
; 设置变量sAddr
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov RCX, QWORD [RBP-72]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+8]
    mov QWORD[rbp-80], RAX
    sub QWORD[rbp-80], RBX
; 设置变量has
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg end_if_438
    if_438:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Name
    end_if_438:
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
    mov QWORD[rbp-88], RAX
; 设置变量oldLen
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量target
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+16]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    mov RAX, QWORD[rbp-104]
; left operand
    cmp RAX, 512
    jge else_if_439
    if_439:
    mov RAX, QWORD[rbp-104]
    mov RBX, 2
    mov QWORD[rbp-104], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-104]
    imul RAX, qword [rsp]
    mov QWORD[rbp-104], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newCap
    jmp end_if_439
    else_if_439:
    mov RAX, QWORD[rbp-104]
    mov RBX, 4
    mov QWORD[rbp-112], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 保存除数
    mov rax, QWORD[rbp-112]
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov QWORD[rbp-112], rax
    pop RAX; 恢复RAX(左子结果)
; 设置变量q
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-112]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量newCap
    end_if_439:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jge end_if_440
    if_440:
    mov RAX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
; 设置变量newCap
    end_if_440:
    mov QWORD[rbp-120], 24
; 设置变量elemSize
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-128], RAX
; 设置变量oldData
    mov RAX, QWORD[rbp-104]
    mov RBX, QWORD[rbp-120]
    mov QWORD[rbp-136], RAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov RAX, QWORD[rbp-136]
    imul RAX, qword [rsp]
    mov QWORD[rbp-136], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量newBufSize
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-136]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-144], RAX
; 设置变量newData
    mov RBX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-152], RBX
    push RAX; 保护RAX(左子结果)
    push RAX; 暂存乘数
    mov RAX, QWORD[rbp-152]
    imul RAX, qword [rsp]
    mov QWORD[rbp-152], RAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量copyBytes
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-144]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-152]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memmove
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-128]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-144]
    mov QWORD[RBX], RAX
; 设置变量hdr.p
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-104]
    mov QWORD[RBX+16], RAX
; 设置变量hdr.c
    mov RAX, QWORD[rbp-104]
; return值存入RAX
    jmp func_end_std_slices_grow__T__Name
    func_end_std_slices_grow__T__Name:
    add rsp, 200; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_slices_elemPtr__T__Name progbits alloc exec nowrite align=16
global std_slices_elemPtr__T__Name
; ==============================
; Function: std_slices_elemPtr__T__Name
std_slices_elemPtr__T__Name:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD[rbp-64], 24
; 设置变量elemSize
    mov RAX, QWORD[rbp-48]
    mov QWORD[rbp-72], RAX
; 设置变量hdr
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD[rbp-80], RAX
; 设置变量data
    mov RBX, QWORD[rbp-56]
    mov RCX, QWORD[rbp-64]
    imul RBX, RCX
    mov RAX, QWORD[rbp-80]
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_slices_elemPtr__T__Name
    func_end_std_slices_elemPtr__T__Name:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_maps_bytesEq progbits alloc exec nowrite align=16
global std_maps_bytesEq
; ==============================
; Function: std_maps_bytesEq
std_maps_bytesEq:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 136; 分配局部变量空间(136字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-64], RDX; 保存参数2到栈
    mov QWORD [rbp-72], RCX; 保存参数3到栈
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    je end_if_441
    if_441:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_maps_bytesEq
    end_if_441:
    mov QWORD[rbp-80], 0
; 设置变量i




    for_80: ; for循环开始
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jnb for_80_end
    for_80_body:


    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-80]
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量ap
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-80]
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量bp
    mov RAX, QWORD[rbp-88]
    movzx RAX, BYTE [RAX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RAX, QWORD[rbp-96]
    movzx RCX, BYTE [RAX]
; right operand
    cmp R12, RCX
    je end_if_442
    if_442:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_maps_bytesEq
    end_if_442:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量i
    for_80_continue:


    jmp for_80; for循环
    for_80_end: ; for循环结束
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_maps_bytesEq
    func_end_std_maps_bytesEq:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_maps_fnv1a progbits alloc exec nowrite align=16
global std_maps_fnv1a
; ==============================
; Function: std_maps_fnv1a
std_maps_fnv1a:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 120; 分配局部变量空间(120字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov DWORD[rbp-60], 2166136261
; 设置变量h
    mov QWORD[rbp-68], 0
; 设置变量i




    for_81: ; for循环开始
    mov RAX, QWORD[rbp-68]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jnb for_81_end
    for_81_body:


    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-68]
    mov QWORD[rbp-76], RAX
    add QWORD[rbp-76], RBX
; 设置变量bp
    mov RAX, QWORD[rbp-76]
    movzx RAX, BYTE [RAX]
    mov DWORD[rbp-80], EAX
; 设置变量b
    mov EAX, DWORD[rbp-60]
    mov EBX, DWORD[rbp-80]
    mov DWORD[rbp-60], EAX
    xor DWORD[rbp-60], EBX
; 设置变量h
    mov EAX, DWORD[rbp-60]
    mov RBX, 16777619
    mov DWORD[rbp-60], EAX
    push RAX; 保护RAX(左子结果)
    push RBX; 暂存乘数
    mov eax, DWORD[rbp-60]
    imul RAX, qword [rsp]
    mov DWORD[rbp-60], EAX
    add rsp, 8; 清理乘数
    pop RAX; 恢复RAX(左子结果)
; 设置变量h
    mov RAX, QWORD[rbp-68]
    mov RBX, 1
    mov QWORD[rbp-68], RAX
    add QWORD[rbp-68], RBX
; 设置变量i
    for_81_continue:


    jmp for_81; for循环
    for_81_end: ; for循环结束
    mov EAX, DWORD[rbp-60]
; return值存入RAX
    jmp func_end_std_maps_fnv1a
    func_end_std_maps_fnv1a:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_maps_roundUpU progbits alloc exec nowrite align=16
global std_maps_roundUpU
; ==============================
; Function: std_maps_roundUpU
std_maps_roundUpU:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-48], RDI; 保存参数0到栈
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-56]
    add RAX, RBX
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    sub QWORD[rbp-64], RBX
; 设置变量q
    mov RAX, QWORD[rbp-64]
    mov RBX, QWORD[rbp-56]
    push RBX; 保存除数
    mov rax, RAX
    cqo
    idiv qword [rsp]
    add rsp, 8; 清理除数
    mov RAX, rax
    mov RBX, QWORD[rbp-56]
    imul RAX, RBX
; return值存入RAX
    jmp func_end_std_maps_roundUpU
    func_end_std_maps_roundUpU:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


extern _debug_print_stack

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
    str_107 db `NONE`, 0
    str_107_len equ $ - str_107
    str_120 db `u-`, 0
    str_120_len equ $ - str_120
    str_122 db `u~`, 0
    str_122_len equ $ - str_122
    str_36 db `return`, 0
    str_36_len equ $ - str_36
    str_49 db `\"`, 0
    str_49_len equ $ - str_49
    str_53 db `&&`, 0
    str_53_len equ $ - str_53
    str_94 db `\``, 0
    str_94_len equ $ - str_94
    str_102 db `_`, 0
    str_102_len equ $ - str_102
    str_125 db `unexpected EOF in generic params`, 0
    str_125_len equ $ - str_125
    str_140 db `import: expected string path`, 0
    str_140_len equ $ - str_140
    str_147 db `Return`, 0
    str_147_len equ $ - str_147
    str_75 db `:=`, 0
    str_75_len equ $ - str_75
    str_77 db `<`, 0
    str_77_len equ $ - str_77
    str_85 db `>>`, 0
    str_85_len equ $ - str_85
    str_143 db `after '['`, 0
    str_143_len equ $ - str_143
    str_5 db `len=`, 0
    str_5_len equ $ - str_5
    str_71 db `/*`, 0
    str_71_len equ $ - str_71
    str_131 db ` Arg:`, 0
    str_131_len equ $ - str_131
    str_148 db `struct generic parse error`, 0
    str_148_len equ $ - str_148
    str_159 db `var parse error: bad keyword got=`, 0
    str_159_len equ $ - str_159
    str_65 db `--`, 0
    str_65_len equ $ - str_65
    str_80 db `<=`, 0
    str_80_len equ $ - str_80
    str_103 db `unclosed string`, 0
    str_103_len equ $ - str_103
    str_146 db `Expr`, 0
    str_146_len equ $ - str_146
    str_32 db `let`, 0
    str_32_len equ $ - str_32
    str_47 db `!`, 0
    str_47_len equ $ - str_47
    str_96 db `|`, 0
    str_96_len equ $ - str_96
    str_123 db `need '('`, 0
    str_123_len equ $ - str_123
    str_126 db `Fn(`, 0
    str_126_len equ $ - str_126
    str_144 db `map`, 0
    str_144_len equ $ - str_144
    str_145 db `E1002`, 0
    str_145_len equ $ - str_145
    str_64 db `-`, 0
    str_64_len equ $ - str_64
    str_68 db `.`, 0
    str_68_len equ $ - str_68
    str_81 db `=`, 0
    str_81_len equ $ - str_81
    str_129 db `arg need type`, 0
    str_129_len equ $ - str_129
    str_137 db `If`, 0
    str_137_len equ $ - str_137
    str_149 db `Struct(`, 0
    str_149_len equ $ - str_149
    str_152 db `var parse error: type annotation without keyword`, 0
    str_152_len equ $ - str_152
    str_63 db `,`, 0
    str_63_len equ $ - str_63
    str_69 db `...`, 0
    str_69_len equ $ - str_69
    str_153 db `var parse error: expected delimiter after type got=`, 0
    str_153_len equ $ - str_153
    str_2 db `../../../pkg/console/console.cute`, 0
    str_2_len equ $ - str_2
    str_28 db `for`, 0
    str_28_len equ $ - str_28
    str_29 db `if`, 0
    str_29_len equ $ - str_29
    str_105 db `need token \"`, 0
    str_105_len equ $ - str_105
    str_35 db `ret`, 0
    str_35_len equ $ - str_35
    str_50 db `%`, 0
    str_50_len equ $ - str_50
    str_67 db `->`, 0
    str_67_len equ $ - str_67
    str_113 db `  `, 0
    str_113_len equ $ - str_113
    str_16 db `case`, 0
    str_16_len equ $ - str_16
    str_17 db `const`, 0
    str_17_len equ $ - str_17
    str_72 db `//`, 0
    str_72_len equ $ - str_72
    str_76 db `;`, 0
    str_76_len equ $ - str_76
    str_79 db `<<=`, 0
    str_79_len equ $ - str_79
    str_91 db `]`, 0
    str_91_len equ $ - str_91
    str_25 db `false`, 0
    str_25_len equ $ - str_25
    str_13 db `: `, 0
    str_13_len equ $ - str_13
    str_45 db `\r`, 0
    str_45_len equ $ - str_45
    str_51 db `%=`, 0
    str_51_len equ $ - str_51
    str_57 db `)`, 0
    str_57_len equ $ - str_57
    str_104 db `unclosed comment`, 0
    str_104_len equ $ - str_104
    str_151 db `hi`, 0
    str_151_len equ $ - str_151
    str_158 db `var parse name=`, 0
    str_158_len equ $ - str_158
    str_38 db `switch`, 0
    str_38_len equ $ - str_38
    str_142 db `bad fn arg type`, 0
    str_142_len equ $ - str_142
    str_7 db `lines=`, 0
    str_7_len equ $ - str_7
    str_40 db `try`, 0
    str_40_len equ $ - str_40
    str_97 db `|=`, 0
    str_97_len equ $ - str_97
    str_114 db `Node`, 0
    str_114_len equ $ - str_114
    str_118 db `Call(`, 0
    str_118_len equ $ - str_118
    str_39 db `true`, 0
    str_39_len equ $ - str_39
    str_46 db ` `, 0
    str_46_len equ $ - str_46
    str_84 db `>=`, 0
    str_84_len equ $ - str_84
    str_110 db `DELIMITER`, 0
    str_110_len equ $ - str_110
    str_14 db `break`, 0
    str_14_len equ $ - str_14
    str_60 db `+`, 0
    str_60_len equ $ - str_60
    str_62 db `+=`, 0
    str_62_len equ $ - str_62
    str_130 db `Function:`, 0
    str_130_len equ $ - str_130
    str_157 db `var parse error: unexpected terminator in names`, 0
    str_157_len equ $ - str_157
    str_26 db `finally`, 0
    str_26_len equ $ - str_26
    str_127 db `arg need name`, 0
    str_127_len equ $ - str_127
    str_115 db `need name`, 0
    str_115_len equ $ - str_115
    str_133 db `arg need type in `, 0
    str_133_len equ $ - str_133
    str_136 db `if condition parse error`, 0
    str_136_len equ $ - str_136
    str_10 db `UNKNOWN`, 0
    str_10_len equ $ - str_10
    str_21 db `else`, 0
    str_21_len equ $ - str_21
    str_31 db `interface`, 0
    str_31_len equ $ - str_31
    str_54 db `&=`, 0
    str_54_len equ $ - str_54
    str_86 db `>>=`, 0
    str_86_len equ $ - str_86
    str_111 db `NUMBER`, 0
    str_111_len equ $ - str_111
    str_154 db ` type=`, 0
    str_154_len equ $ - str_154
    str_15 db `build`, 0
    str_15_len equ $ - str_15
    str_34 db `range`, 0
    str_34_len equ $ - str_34
    str_73 db `/=`, 0
    str_73_len equ $ - str_73
    str_83 db `>`, 0
    str_83_len equ $ - str_83
    str_87 db `?`, 0
    str_87_len equ $ - str_87
    str_90 db `\\`, 0
    str_90_len equ $ - str_90
    str_41 db `type`, 0
    str_41_len equ $ - str_41
    str_156 db `Var`, 0
    str_156_len equ $ - str_156
    str_160 db `/home/gx/Desktop/代码/tiny/pkg/console/console.cute`, 0
    str_160_len equ $ - str_160
    str_1 db `alloc failed`, 0
    str_1_len equ $ - str_1
    str_48 db `!=`, 0
    str_48_len equ $ - str_48
    str_95 db `{`, 0
    str_95_len equ $ - str_95
    str_119 db `u!`, 0
    str_119_len equ $ - str_119
    str_150 db `type need name`, 0
    str_150_len equ $ - str_150
    str_20 db `defer`, 0
    str_20_len equ $ - str_20
    str_30 db `import`, 0
    str_30_len equ $ - str_30
    str_52 db `&`, 0
    str_52_len equ $ - str_52
    str_61 db `++`, 0
    str_61_len equ $ - str_61
    str_74 db `:`, 0
    str_74_len equ $ - str_74
    str_101 db `size must > 0`, 0
    str_101_len equ $ - str_101
    str_132 db ` need type`, 0
    str_132_len equ $ - str_132
    str_155 db `var parse error: bad operator got=`, 0
    str_155_len equ $ - str_155
    str_56 db `(`, 0
    str_56_len equ $ - str_56
    str_24 db `fallthrough`, 0
    str_24_len equ $ - str_24
    str_22 db `enum`, 0
    str_22_len equ $ - str_22
    str_23 db `except`, 0
    str_23_len equ $ - str_23
    str_82 db `==`, 0
    str_82_len equ $ - str_82
    str_6 db `empty source`, 0
    str_6_len equ $ - str_6
    str_8 db `panic: `, 0
    str_8_len equ $ - str_8
    str_18 db `continue`, 0
    str_18_len equ $ - str_18
    str_33 db `nil`, 0
    str_33_len equ $ - str_33
    str_58 db `*`, 0
    str_58_len equ $ - str_58
    str_70 db `/`, 0
    str_70_len equ $ - str_70
    str_112 db `NAME`, 0
    str_112_len equ $ - str_112
    str_116 db `need name after '.'`, 0
    str_116_len equ $ - str_116
    str_19 db `default`, 0
    str_19_len equ $ - str_19
    str_37 db `struct`, 0
    str_37_len equ $ - str_37
    str_92 db `^`, 0
    str_92_len equ $ - str_92
    str_121 db `u+`, 0
    str_121_len equ $ - str_121
    str_124 db `function need name`, 0
    str_124_len equ $ - str_124
    str_139 db `Import`, 0
    str_139_len equ $ - str_139
    str_55 db `'`, 0
    str_55_len equ $ - str_55
    str_106 db `\", but miss \"`, 0
    str_106_len equ $ - str_106
    str_128 db `unexpected end in fn args`, 0
    str_128_len equ $ - str_128
    str_134 db `for parse error`, 0
    str_134_len equ $ - str_134
    str_43 db `while`, 0
    str_43_len equ $ - str_43
    str_66 db `-=`, 0
    str_66_len equ $ - str_66
    str_93 db `^=`, 0
    str_93_len equ $ - str_93
    str_100 db `~`, 0
    str_100_len equ $ - str_100
    str_108 db `STRING`, 0
    str_108_len equ $ - str_108
    str_109 db `KEYWORD`, 0
    str_109_len equ $ - str_109
    str_135 db `For`, 0
    str_135_len equ $ - str_135
    str_59 db `*=`, 0
    str_59_len equ $ - str_59
    str_117 db `need ',' or ')'`, 0
    str_117_len equ $ - str_117
    str_138 db `import: unexpected EOF`, 0
    str_138_len equ $ - str_138
    str_141 db `bad generic arg`, 0
    str_141_len equ $ - str_141
    str_88 db `@`, 0
    str_88_len equ $ - str_88
    str_89 db `[`, 0
    str_89_len equ $ - str_89
    str_98 db `||`, 0
    str_98_len equ $ - str_98
    str_3 db `open/read failed: `, 0
    str_3_len equ $ - str_3
    str_11 db `未知错误`, 0
    str_11_len equ $ - str_11
    str_42 db `var`, 0
    str_42_len equ $ - str_42
    str_44 db `\t`, 0
    str_44_len equ $ - str_44
    str_78 db `<<`, 0
    str_78_len equ $ - str_78
    str_4 db `path=`, 0
    str_4_len equ $ - str_4
    str_9 db `\n`, 0
    str_9_len equ $ - str_9
    str_12 db `unknown error`, 0
    str_12_len equ $ - str_12
    str_27 db `fn`, 0
    str_27_len equ $ - str_27
    str_99 db `}`, 0
    str_99_len equ $ - str_99
    __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH dq str_160
    __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH_len dq 53
    __global__home_gx_Desktop_tiny_selfhost_cmd_parsedump_FILE_PATH_cap dq 53
section .data._dbg_syms progbits alloc
align 8
_dbg_syms:
    dq _home_gx_Desktop_tiny_selfhost_cmd_parsedump_readFileText
    dq _dbg_sym_0
    dq main
    dq _dbg_sym_1
    dq std_syscall_syscall
    dq _dbg_sym_2
    dq std_syscall_syscall64
    dq _dbg_sym_3
    dq std_syscall_exit
    dq _dbg_sym_4
    dq std_syscall_brk
    dq _dbg_sym_5
    dq std_syscall_write
    dq _dbg_sym_6
    dq std_syscall_read
    dq _dbg_sym_7
    dq std_syscall_open
    dq _dbg_sym_8
    dq std_syscall_close
    dq _dbg_sym_9
    dq std_debug_writeStderr
    dq _dbg_sym_10
    dq std_debug_printStack
    dq _dbg_sym_11
    dq std_debug_panic
    dq _dbg_sym_12
    dq std_builtin_panic
    dq _dbg_sym_13
    dq std_console_print1_string
    dq _dbg_sym_14
    dq std_console_println1_string
    dq _dbg_sym_15
    dq _home_gx_Desktop_tiny_selfhost_errors_isSpaceByte
    dq _dbg_sym_16
    dq _home_gx_Desktop_tiny_selfhost_errors_subStr
    dq _dbg_sym_17
    dq _home_gx_Desktop_tiny_selfhost_errors_trimAsciiSpaces
    dq _dbg_sym_18
    dq _home_gx_Desktop_tiny_selfhost_errors_lookupInText
    dq _dbg_sym_19
    dq _home_gx_Desktop_tiny_selfhost_errors_Catalog_message
    dq _dbg_sym_20
    dq _home_gx_Desktop_tiny_selfhost_errors_localeDefaultUnknown
    dq _dbg_sym_21
    dq _home_gx_Desktop_tiny_selfhost_errors_messageFromCatalog
    dq _dbg_sym_22
    dq _home_gx_Desktop_tiny_selfhost_errors_makeDiag
    dq _dbg_sym_23
    dq _home_gx_Desktop_tiny_selfhost_errors_byCode
    dq _dbg_sym_24
    dq _home_gx_Desktop_tiny_selfhost_errors_Reporter_add
    dq _dbg_sym_25
    dq _home_gx_Desktop_tiny_selfhost_lexer_kwTable
    dq _dbg_sym_26
    dq _home_gx_Desktop_tiny_selfhost_lexer_delimTable
    dq _dbg_sym_27
    dq _home_gx_Desktop_tiny_selfhost_lexer_isKeyword
    dq _dbg_sym_28
    dq _home_gx_Desktop_tiny_selfhost_lexer_isDelimiter
    dq _dbg_sym_29
    dq _home_gx_Desktop_tiny_selfhost_lexer_newRingBuffer
    dq _dbg_sym_30
    dq _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isFull
    dq _dbg_sym_31
    dq _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_isEmpty
    dq _dbg_sym_32
    dq _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_write
    dq _dbg_sym_33
    dq _home_gx_Desktop_tiny_selfhost_lexer_RingBuffer_read
    dq _dbg_sym_34
    dq _home_gx_Desktop_tiny_selfhost_lexer_newLexer
    dq _dbg_sym_35
    dq _home_gx_Desktop_tiny_selfhost_lexer_numberBase
    dq _dbg_sym_36
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_prefetch
    dq _dbg_sym_37
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleNumber
    dq _dbg_sym_38
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleString
    dq _dbg_sym_39
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleDelimiter
    dq _dbg_sym_40
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_findDelimiter
    dq _dbg_sym_41
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_handleComment
    dq _dbg_sym_42
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_next
    dq _dbg_sym_43
    dq _home_gx_Desktop_tiny_selfhost_lexer_Lexer_skipToken
    dq _dbg_sym_44
    dq _home_gx_Desktop_tiny_selfhost_lexer_TokenType_string
    dq _dbg_sym_45
    dq _home_gx_Desktop_tiny_selfhost_lexer_Token_string
    dq _dbg_sym_46
    dq _home_gx_Desktop_tiny_selfhost_lexer_Token_isSemi
    dq _dbg_sym_47
    dq _home_gx_Desktop_tiny_selfhost_lexer_Token_eq
    dq _dbg_sym_48
    dq _home_gx_Desktop_tiny_selfhost_lexer_renderVisible
    dq _dbg_sym_49
    dq _home_gx_Desktop_tiny_selfhost_parser_printIndent
    dq _dbg_sym_50
    dq _home_gx_Desktop_tiny_selfhost_parser_nodeLabel
    dq _dbg_sym_51
    dq _home_gx_Desktop_tiny_selfhost_parser_PrintAst
    dq _dbg_sym_52
    dq _home_gx_Desktop_tiny_selfhost_parser_Name_length
    dq _dbg_sym_53
    dq _home_gx_Desktop_tiny_selfhost_parser_Name_isEmpty
    dq _dbg_sym_54
    dq _home_gx_Desktop_tiny_selfhost_parser_Name_first
    dq _dbg_sym_55
    dq _home_gx_Desktop_tiny_selfhost_parser_Name_string
    dq _dbg_sym_56
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseName
    dq _dbg_sym_57
    dq _home_gx_Desktop_tiny_selfhost_parser_newNodeLabeled
    dq _dbg_sym_58
    dq _home_gx_Desktop_tiny_selfhost_parser_Node_addChild
    dq _dbg_sym_59
    dq _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseArgs
    dq _dbg_sym_60
    dq _home_gx_Desktop_tiny_selfhost_parser_CallBlock_parseWithName
    dq _dbg_sym_61
    dq _home_gx_Desktop_tiny_selfhost_parser_isOp
    dq _dbg_sym_62
    dq _home_gx_Desktop_tiny_selfhost_parser_isUnaryDelim
    dq _dbg_sym_63
    dq _home_gx_Desktop_tiny_selfhost_parser_unaryName
    dq _dbg_sym_64
    dq _home_gx_Desktop_tiny_selfhost_parser_isBinaryDelim
    dq _dbg_sym_65
    dq _home_gx_Desktop_tiny_selfhost_parser_Expression_attach
    dq _dbg_sym_66
    dq _home_gx_Desktop_tiny_selfhost_parser_attachOrRootInline
    dq _dbg_sym_67
    dq _home_gx_Desktop_tiny_selfhost_parser_newLeafNum
    dq _dbg_sym_68
    dq _home_gx_Desktop_tiny_selfhost_parser_newLeafVar
    dq _dbg_sym_69
    dq _home_gx_Desktop_tiny_selfhost_parser_newCallExpr
    dq _dbg_sym_70
    dq _home_gx_Desktop_tiny_selfhost_parser_isExprStop
    dq _dbg_sym_71
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExp
    dq _dbg_sym_72
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseNameOperand
    dq _dbg_sym_73
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpFromName
    dq _dbg_sym_74
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseExpLoop
    dq _dbg_sym_75
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseCallArgs
    dq _dbg_sym_76
    dq _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parse
    dq _dbg_sym_77
    dq _home_gx_Desktop_tiny_selfhost_parser_FnBlock_parseArgs
    dq _dbg_sym_78
    dq _home_gx_Desktop_tiny_selfhost_parser_ForBlock_parse
    dq _dbg_sym_79
    dq _home_gx_Desktop_tiny_selfhost_parser_IfBlock_parse
    dq _dbg_sym_80
    dq _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parse
    dq _dbg_sym_81
    dq _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOne
    dq _dbg_sym_82
    dq _home_gx_Desktop_tiny_selfhost_parser_ImportBlock_parseOneFrom
    dq _dbg_sym_83
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseGenericTypeArgs
    dq _dbg_sym_84
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseFuncTypeRef
    dq _dbg_sym_85
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeRef
    dq _dbg_sym_86
    dq _home_gx_Desktop_tiny_selfhost_parser_newParser
    dq _dbg_sym_87
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_report
    dq _dbg_sym_88
    dq _home_gx_Desktop_tiny_selfhost_parser_errorDiag
    dq _dbg_sym_89
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_next
    dq _dbg_sym_90
    dq _home_gx_Desktop_tiny_selfhost_parser_RetBlock_parse
    dq _dbg_sym_91
    dq _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parse
    dq _dbg_sym_92
    dq _home_gx_Desktop_tiny_selfhost_parser_StructBlock_parseBody
    dq _dbg_sym_93
    dq _home_gx_Desktop_tiny_selfhost_parser_Parser_parseTypeDecl
    dq _dbg_sym_94
    dq _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseBody
    dq _dbg_sym_95
    dq _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseNames
    dq _dbg_sym_96
    dq _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithKeyword
    dq _dbg_sym_97
    dq _home_gx_Desktop_tiny_selfhost_parser_VarBlock_parseWithFirstName
    dq _dbg_sym_98
    dq std_memory_initFreeHeads
    dq _dbg_sym_99
    dq std_memory_blkSizeOfTiny
    dq _dbg_sym_100
    dq std_memory_blkSizeOfSmall
    dq _dbg_sym_101
    dq std_memory_blkSizeOfMiddle
    dq _dbg_sym_102
    dq std_memory_blkSizeOf
    dq _dbg_sym_103
    dq std_memory_slotOfTiny
    dq _dbg_sym_104
    dq std_memory_slotOfSmall
    dq _dbg_sym_105
    dq std_memory_slotOfMiddle
    dq _dbg_sym_106
    dq std_memory_slotOf
    dq _dbg_sym_107
    dq std_memory_headOf
    dq _dbg_sym_108
    dq std_memory_setHead
    dq _dbg_sym_109
    dq std_memory_freeListClassOf
    dq _dbg_sym_110
    dq std_memory_insertFreeList
    dq _dbg_sym_111
    dq std_memory_removeFreeList
    dq _dbg_sym_112
    dq std_memory_commit
    dq _dbg_sym_113
    dq std_memory_coalesce
    dq _dbg_sym_114
    dq std_memory_malloc
    dq _dbg_sym_115
    dq std_memory_freeAt
    dq _dbg_sym_116
    dq std_memory_free
    dq _dbg_sym_117
    dq std_memory_memmove
    dq _dbg_sym_118
    dq std_memory_memset
    dq _dbg_sym_119
    dq std_memory_hdrSizeRaw
    dq _dbg_sym_120
    dq std_memory_hdrSetSizeRaw
    dq _dbg_sym_121
    dq std_memory_hdrSetFooter
    dq _dbg_sym_122
    dq std_memory_rcLoad
    dq _dbg_sym_123
    dq std_memory_rcStore
    dq _dbg_sym_124
    dq std_memory_flagLoad
    dq _dbg_sym_125
    dq std_memory_freeNext
    dq _dbg_sym_126
    dq std_memory_freeSetNext
    dq _dbg_sym_127
    dq std_memory_freePrev
    dq _dbg_sym_128
    dq std_memory_freeSetPrev
    dq _dbg_sym_129
    dq std_memory_freeRC
    dq _dbg_sym_130
    dq std_memory_rcDec
    dq _dbg_sym_131
    dq std_memory_dropInc
    dq _dbg_sym_132
    dq std_memory_initLeakTracker
    dq _dbg_sym_133
    dq std_memory_initAllLeakTracker
    dq _dbg_sym_134
    dq std_memory_leakLoad
    dq _dbg_sym_135
    dq std_memory_leakStore
    dq _dbg_sym_136
    dq std_memory_leakSizeLoad
    dq _dbg_sym_137
    dq std_memory_leakSizeStore
    dq _dbg_sym_138
    dq std_memory_trackFree
    dq _dbg_sym_139
    dq std_memory_trackAllocAll
    dq _dbg_sym_140
    dq std_memory_trackFreeAll
    dq _dbg_sym_141
    dq std_memory_isTrackedAll
    dq _dbg_sym_142
    dq std_strings_compare
    dq _dbg_sym_143
    dq std_strings_atoi
    dq _dbg_sym_144
    dq std_strings_itoa
    dq _dbg_sym_145
    dq std_strings_bufNew
    dq _dbg_sym_146
    dq std_strings_bufSetByte
    dq _dbg_sym_147
    dq std_strings_clone
    dq _dbg_sym_148
    dq std_strings_replaceAll
    dq _dbg_sym_149
    dq std_strings_parseUint
    dq _dbg_sym_150
    dq std_strings_digitToF64
    dq _dbg_sym_151
    dq std_strings_parseFloat
    dq _dbg_sym_152
    dq std_strings_isDigitByte
    dq _dbg_sym_153
    dq std_strings_isDigit
    dq _dbg_sym_154
    dq std_strings_isAlpha
    dq _dbg_sym_155
    dq std_strings_isIntDigit
    dq _dbg_sym_156
    dq std_strings_fromByte
    dq _dbg_sym_157
    dq std_strings_len
    dq _dbg_sym_158
    dq std_strings_cap
    dq _dbg_sym_159
    dq std_strings_eq
    dq _dbg_sym_160
    dq std_strings_ne
    dq _dbg_sym_161
    dq std_strings_toCstring
    dq _dbg_sym_162
    dq std_strings_toU64
    dq _dbg_sym_163
    dq std_strings_fromI64
    dq _dbg_sym_164
    dq std_strings_toString
    dq _dbg_sym_165
    dq std_strings_parse
    dq _dbg_sym_166
    dq std_strings_notFound
    dq _dbg_sym_167
    dq std_strings_view
    dq _dbg_sym_168
    dq std_strings_indexFrom
    dq _dbg_sym_169
    dq std_slices_push__T__Diag
    dq _dbg_sym_170
    dq std_slices_len__T__Node
    dq _dbg_sym_171
    dq std_slices_push__T__Node
    dq _dbg_sym_172
    dq std_slices_push__T__Arg
    dq _dbg_sym_173
    dq std_slices_push__T__snap
    dq _dbg_sym_174
    dq std_slices_len__T__snap
    dq _dbg_sym_175
    dq std_slices_pop__T__snap
    dq _dbg_sym_176
    dq std_maps_get__K__string
    dq _dbg_sym_177
    dq std_slices_push__T__Expression
    dq _dbg_sym_178
    dq std_slices_len__T__Arg
    dq _dbg_sym_179
    dq std_slices_push__T__TypeRef
    dq _dbg_sym_180
    dq std_slices_push__T__Field
    dq _dbg_sym_181
    dq std_slices_push__T__Name
    dq _dbg_sym_182
    dq std_slices_grow__T__Diag
    dq _dbg_sym_183
    dq std_slices_elemPtr__T__Diag
    dq _dbg_sym_184
    dq std_slices_grow__T__Node
    dq _dbg_sym_185
    dq std_slices_elemPtr__T__Node
    dq _dbg_sym_186
    dq std_slices_grow__T__Arg
    dq _dbg_sym_187
    dq std_slices_elemPtr__T__Arg
    dq _dbg_sym_188
    dq std_slices_grow__T__snap
    dq _dbg_sym_189
    dq std_slices_elemPtr__T__snap
    dq _dbg_sym_190
    dq std_slices_grow__T__Expression
    dq _dbg_sym_191
    dq std_slices_elemPtr__T__Expression
    dq _dbg_sym_192
    dq std_slices_grow__T__TypeRef
    dq _dbg_sym_193
    dq std_slices_elemPtr__T__TypeRef
    dq _dbg_sym_194
    dq std_slices_grow__T__Field
    dq _dbg_sym_195
    dq std_slices_elemPtr__T__Field
    dq _dbg_sym_196
    dq std_slices_grow__T__Name
    dq _dbg_sym_197
    dq std_slices_elemPtr__T__Name
    dq _dbg_sym_198
    dq std_maps_bytesEq
    dq _dbg_sym_199
    dq std_maps_fnv1a
    dq _dbg_sym_200
    dq std_maps_roundUpU
    dq _dbg_sym_201
    dq 0
_dbg_sym_0 db `/home/gx/Desktop/______/tiny/selfhost/cmd/parsedump.readFileText`, 0
_dbg_sym_1 db `main`, 0
_dbg_sym_2 db `/home/gx/Desktop/______/tiny/pkg/syscall.syscall`, 0
_dbg_sym_3 db `/home/gx/Desktop/______/tiny/pkg/syscall.syscall64`, 0
_dbg_sym_4 db `/home/gx/Desktop/______/tiny/pkg/syscall.exit`, 0
_dbg_sym_5 db `/home/gx/Desktop/______/tiny/pkg/syscall.brk`, 0
_dbg_sym_6 db `/home/gx/Desktop/______/tiny/pkg/syscall.write`, 0
_dbg_sym_7 db `/home/gx/Desktop/______/tiny/pkg/syscall.read`, 0
_dbg_sym_8 db `/home/gx/Desktop/______/tiny/pkg/syscall.open`, 0
_dbg_sym_9 db `/home/gx/Desktop/______/tiny/pkg/syscall.close`, 0
_dbg_sym_10 db `/home/gx/Desktop/______/tiny/pkg/debug.writeStderr`, 0
_dbg_sym_11 db `/home/gx/Desktop/______/tiny/pkg/debug.printStack`, 0
_dbg_sym_12 db `/home/gx/Desktop/______/tiny/pkg/debug.panic`, 0
_dbg_sym_13 db `/home/gx/Desktop/______/tiny/pkg/builtin.panic`, 0
_dbg_sym_14 db `/home/gx/Desktop/______/tiny/pkg/console.print`, 0
_dbg_sym_15 db `/home/gx/Desktop/______/tiny/pkg/console.println`, 0
_dbg_sym_16 db `/home/gx/Desktop/______/tiny/selfhost/errors.isSpaceByte`, 0
_dbg_sym_17 db `/home/gx/Desktop/______/tiny/selfhost/errors.subStr`, 0
_dbg_sym_18 db `/home/gx/Desktop/______/tiny/selfhost/errors.trimAsciiSpaces`, 0
_dbg_sym_19 db `/home/gx/Desktop/______/tiny/selfhost/errors.lookupInText`, 0
_dbg_sym_20 db `/home/gx/Desktop/______/tiny/selfhost/errors.Catalog.message`, 0
_dbg_sym_21 db `/home/gx/Desktop/______/tiny/selfhost/errors.localeDefaultUnknown`, 0
_dbg_sym_22 db `/home/gx/Desktop/______/tiny/selfhost/errors.messageFromCatalog`, 0
_dbg_sym_23 db `/home/gx/Desktop/______/tiny/selfhost/errors.makeDiag`, 0
_dbg_sym_24 db `/home/gx/Desktop/______/tiny/selfhost/errors.byCode`, 0
_dbg_sym_25 db `/home/gx/Desktop/______/tiny/selfhost/errors.Reporter.add`, 0
_dbg_sym_26 db `/home/gx/Desktop/______/tiny/selfhost/lexer.kwTable`, 0
_dbg_sym_27 db `/home/gx/Desktop/______/tiny/selfhost/lexer.delimTable`, 0
_dbg_sym_28 db `/home/gx/Desktop/______/tiny/selfhost/lexer.isKeyword`, 0
_dbg_sym_29 db `/home/gx/Desktop/______/tiny/selfhost/lexer.isDelimiter`, 0
_dbg_sym_30 db `/home/gx/Desktop/______/tiny/selfhost/lexer.newRingBuffer`, 0
_dbg_sym_31 db `/home/gx/Desktop/______/tiny/selfhost/lexer.RingBuffer.isFull`, 0
_dbg_sym_32 db `/home/gx/Desktop/______/tiny/selfhost/lexer.RingBuffer.isEmpty`, 0
_dbg_sym_33 db `/home/gx/Desktop/______/tiny/selfhost/lexer.RingBuffer.write`, 0
_dbg_sym_34 db `/home/gx/Desktop/______/tiny/selfhost/lexer.RingBuffer.read`, 0
_dbg_sym_35 db `/home/gx/Desktop/______/tiny/selfhost/lexer.newLexer`, 0
_dbg_sym_36 db `/home/gx/Desktop/______/tiny/selfhost/lexer.numberBase`, 0
_dbg_sym_37 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.prefetch`, 0
_dbg_sym_38 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.handleNumber`, 0
_dbg_sym_39 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.handleString`, 0
_dbg_sym_40 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.handleDelimiter`, 0
_dbg_sym_41 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.findDelimiter`, 0
_dbg_sym_42 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.handleComment`, 0
_dbg_sym_43 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.next`, 0
_dbg_sym_44 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Lexer.skipToken`, 0
_dbg_sym_45 db `/home/gx/Desktop/______/tiny/selfhost/lexer.TokenType.string`, 0
_dbg_sym_46 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Token.string`, 0
_dbg_sym_47 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Token.isSemi`, 0
_dbg_sym_48 db `/home/gx/Desktop/______/tiny/selfhost/lexer.Token.eq`, 0
_dbg_sym_49 db `/home/gx/Desktop/______/tiny/selfhost/lexer.renderVisible`, 0
_dbg_sym_50 db `/home/gx/Desktop/______/tiny/selfhost/parser.printIndent`, 0
_dbg_sym_51 db `/home/gx/Desktop/______/tiny/selfhost/parser.nodeLabel`, 0
_dbg_sym_52 db `/home/gx/Desktop/______/tiny/selfhost/parser.PrintAst`, 0
_dbg_sym_53 db `/home/gx/Desktop/______/tiny/selfhost/parser.Name.length`, 0
_dbg_sym_54 db `/home/gx/Desktop/______/tiny/selfhost/parser.Name.isEmpty`, 0
_dbg_sym_55 db `/home/gx/Desktop/______/tiny/selfhost/parser.Name.first`, 0
_dbg_sym_56 db `/home/gx/Desktop/______/tiny/selfhost/parser.Name.string`, 0
_dbg_sym_57 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseName`, 0
_dbg_sym_58 db `/home/gx/Desktop/______/tiny/selfhost/parser.newNodeLabeled`, 0
_dbg_sym_59 db `/home/gx/Desktop/______/tiny/selfhost/parser.Node.addChild`, 0
_dbg_sym_60 db `/home/gx/Desktop/______/tiny/selfhost/parser.CallBlock.parseArgs`, 0
_dbg_sym_61 db `/home/gx/Desktop/______/tiny/selfhost/parser.CallBlock.parseWithName`, 0
_dbg_sym_62 db `/home/gx/Desktop/______/tiny/selfhost/parser.isOp`, 0
_dbg_sym_63 db `/home/gx/Desktop/______/tiny/selfhost/parser.isUnaryDelim`, 0
_dbg_sym_64 db `/home/gx/Desktop/______/tiny/selfhost/parser.unaryName`, 0
_dbg_sym_65 db `/home/gx/Desktop/______/tiny/selfhost/parser.isBinaryDelim`, 0
_dbg_sym_66 db `/home/gx/Desktop/______/tiny/selfhost/parser.Expression.attach`, 0
_dbg_sym_67 db `/home/gx/Desktop/______/tiny/selfhost/parser.attachOrRootInline`, 0
_dbg_sym_68 db `/home/gx/Desktop/______/tiny/selfhost/parser.newLeafNum`, 0
_dbg_sym_69 db `/home/gx/Desktop/______/tiny/selfhost/parser.newLeafVar`, 0
_dbg_sym_70 db `/home/gx/Desktop/______/tiny/selfhost/parser.newCallExpr`, 0
_dbg_sym_71 db `/home/gx/Desktop/______/tiny/selfhost/parser.isExprStop`, 0
_dbg_sym_72 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseExp`, 0
_dbg_sym_73 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseNameOperand`, 0
_dbg_sym_74 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseExpFromName`, 0
_dbg_sym_75 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseExpLoop`, 0
_dbg_sym_76 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseCallArgs`, 0
_dbg_sym_77 db `/home/gx/Desktop/______/tiny/selfhost/parser.FnBlock.parse`, 0
_dbg_sym_78 db `/home/gx/Desktop/______/tiny/selfhost/parser.FnBlock.parseArgs`, 0
_dbg_sym_79 db `/home/gx/Desktop/______/tiny/selfhost/parser.ForBlock.parse`, 0
_dbg_sym_80 db `/home/gx/Desktop/______/tiny/selfhost/parser.IfBlock.parse`, 0
_dbg_sym_81 db `/home/gx/Desktop/______/tiny/selfhost/parser.ImportBlock.parse`, 0
_dbg_sym_82 db `/home/gx/Desktop/______/tiny/selfhost/parser.ImportBlock.parseOne`, 0
_dbg_sym_83 db `/home/gx/Desktop/______/tiny/selfhost/parser.ImportBlock.parseOneFrom`, 0
_dbg_sym_84 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseGenericTypeArgs`, 0
_dbg_sym_85 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseFuncTypeRef`, 0
_dbg_sym_86 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseTypeRef`, 0
_dbg_sym_87 db `/home/gx/Desktop/______/tiny/selfhost/parser.newParser`, 0
_dbg_sym_88 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.report`, 0
_dbg_sym_89 db `/home/gx/Desktop/______/tiny/selfhost/parser.errorDiag`, 0
_dbg_sym_90 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.next`, 0
_dbg_sym_91 db `/home/gx/Desktop/______/tiny/selfhost/parser.RetBlock.parse`, 0
_dbg_sym_92 db `/home/gx/Desktop/______/tiny/selfhost/parser.StructBlock.parse`, 0
_dbg_sym_93 db `/home/gx/Desktop/______/tiny/selfhost/parser.StructBlock.parseBody`, 0
_dbg_sym_94 db `/home/gx/Desktop/______/tiny/selfhost/parser.Parser.parseTypeDecl`, 0
_dbg_sym_95 db `/home/gx/Desktop/______/tiny/selfhost/parser.VarBlock.parseBody`, 0
_dbg_sym_96 db `/home/gx/Desktop/______/tiny/selfhost/parser.VarBlock.parseNames`, 0
_dbg_sym_97 db `/home/gx/Desktop/______/tiny/selfhost/parser.VarBlock.parseWithKeyword`, 0
_dbg_sym_98 db `/home/gx/Desktop/______/tiny/selfhost/parser.VarBlock.parseWithFirstName`, 0
_dbg_sym_99 db `/home/gx/Desktop/______/tiny/pkg/memory.initFreeHeads`, 0
_dbg_sym_100 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOfTiny`, 0
_dbg_sym_101 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOfSmall`, 0
_dbg_sym_102 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOfMiddle`, 0
_dbg_sym_103 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOf`, 0
_dbg_sym_104 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOfTiny`, 0
_dbg_sym_105 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOfSmall`, 0
_dbg_sym_106 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOfMiddle`, 0
_dbg_sym_107 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOf`, 0
_dbg_sym_108 db `/home/gx/Desktop/______/tiny/pkg/memory.headOf`, 0
_dbg_sym_109 db `/home/gx/Desktop/______/tiny/pkg/memory.setHead`, 0
_dbg_sym_110 db `/home/gx/Desktop/______/tiny/pkg/memory.freeListClassOf`, 0
_dbg_sym_111 db `/home/gx/Desktop/______/tiny/pkg/memory.insertFreeList`, 0
_dbg_sym_112 db `/home/gx/Desktop/______/tiny/pkg/memory.removeFreeList`, 0
_dbg_sym_113 db `/home/gx/Desktop/______/tiny/pkg/memory.commit`, 0
_dbg_sym_114 db `/home/gx/Desktop/______/tiny/pkg/memory.coalesce`, 0
_dbg_sym_115 db `/home/gx/Desktop/______/tiny/pkg/memory.malloc`, 0
_dbg_sym_116 db `/home/gx/Desktop/______/tiny/pkg/memory.freeAt`, 0
_dbg_sym_117 db `/home/gx/Desktop/______/tiny/pkg/memory.free`, 0
_dbg_sym_118 db `/home/gx/Desktop/______/tiny/pkg/memory.memmove`, 0
_dbg_sym_119 db `/home/gx/Desktop/______/tiny/pkg/memory.memset`, 0
_dbg_sym_120 db `/home/gx/Desktop/______/tiny/pkg/memory.hdrSizeRaw`, 0
_dbg_sym_121 db `/home/gx/Desktop/______/tiny/pkg/memory.hdrSetSizeRaw`, 0
_dbg_sym_122 db `/home/gx/Desktop/______/tiny/pkg/memory.hdrSetFooter`, 0
_dbg_sym_123 db `/home/gx/Desktop/______/tiny/pkg/memory.rcLoad`, 0
_dbg_sym_124 db `/home/gx/Desktop/______/tiny/pkg/memory.rcStore`, 0
_dbg_sym_125 db `/home/gx/Desktop/______/tiny/pkg/memory.flagLoad`, 0
_dbg_sym_126 db `/home/gx/Desktop/______/tiny/pkg/memory.freeNext`, 0
_dbg_sym_127 db `/home/gx/Desktop/______/tiny/pkg/memory.freeSetNext`, 0
_dbg_sym_128 db `/home/gx/Desktop/______/tiny/pkg/memory.freePrev`, 0
_dbg_sym_129 db `/home/gx/Desktop/______/tiny/pkg/memory.freeSetPrev`, 0
_dbg_sym_130 db `/home/gx/Desktop/______/tiny/pkg/memory.freeRC`, 0
_dbg_sym_131 db `/home/gx/Desktop/______/tiny/pkg/memory.rcDec`, 0
_dbg_sym_132 db `/home/gx/Desktop/______/tiny/pkg/memory.dropInc`, 0
_dbg_sym_133 db `/home/gx/Desktop/______/tiny/pkg/memory.initLeakTracker`, 0
_dbg_sym_134 db `/home/gx/Desktop/______/tiny/pkg/memory.initAllLeakTracker`, 0
_dbg_sym_135 db `/home/gx/Desktop/______/tiny/pkg/memory.leakLoad`, 0
_dbg_sym_136 db `/home/gx/Desktop/______/tiny/pkg/memory.leakStore`, 0
_dbg_sym_137 db `/home/gx/Desktop/______/tiny/pkg/memory.leakSizeLoad`, 0
_dbg_sym_138 db `/home/gx/Desktop/______/tiny/pkg/memory.leakSizeStore`, 0
_dbg_sym_139 db `/home/gx/Desktop/______/tiny/pkg/memory.trackFree`, 0
_dbg_sym_140 db `/home/gx/Desktop/______/tiny/pkg/memory.trackAllocAll`, 0
_dbg_sym_141 db `/home/gx/Desktop/______/tiny/pkg/memory.trackFreeAll`, 0
_dbg_sym_142 db `/home/gx/Desktop/______/tiny/pkg/memory.isTrackedAll`, 0
_dbg_sym_143 db `/home/gx/Desktop/______/tiny/pkg/strings.compare`, 0
_dbg_sym_144 db `/home/gx/Desktop/______/tiny/pkg/strings.atoi`, 0
_dbg_sym_145 db `/home/gx/Desktop/______/tiny/pkg/strings.itoa`, 0
_dbg_sym_146 db `/home/gx/Desktop/______/tiny/pkg/strings.bufNew`, 0
_dbg_sym_147 db `/home/gx/Desktop/______/tiny/pkg/strings.bufSetByte`, 0
_dbg_sym_148 db `/home/gx/Desktop/______/tiny/pkg/strings.clone`, 0
_dbg_sym_149 db `/home/gx/Desktop/______/tiny/pkg/strings.replaceAll`, 0
_dbg_sym_150 db `/home/gx/Desktop/______/tiny/pkg/strings.parseUint`, 0
_dbg_sym_151 db `/home/gx/Desktop/______/tiny/pkg/strings.digitToF64`, 0
_dbg_sym_152 db `/home/gx/Desktop/______/tiny/pkg/strings.parseFloat`, 0
_dbg_sym_153 db `/home/gx/Desktop/______/tiny/pkg/strings.isDigitByte`, 0
_dbg_sym_154 db `/home/gx/Desktop/______/tiny/pkg/strings.isDigit`, 0
_dbg_sym_155 db `/home/gx/Desktop/______/tiny/pkg/strings.isAlpha`, 0
_dbg_sym_156 db `/home/gx/Desktop/______/tiny/pkg/strings.isIntDigit`, 0
_dbg_sym_157 db `/home/gx/Desktop/______/tiny/pkg/strings.fromByte`, 0
_dbg_sym_158 db `/home/gx/Desktop/______/tiny/pkg/strings.len`, 0
_dbg_sym_159 db `/home/gx/Desktop/______/tiny/pkg/strings.cap`, 0
_dbg_sym_160 db `/home/gx/Desktop/______/tiny/pkg/strings.eq`, 0
_dbg_sym_161 db `/home/gx/Desktop/______/tiny/pkg/strings.ne`, 0
_dbg_sym_162 db `/home/gx/Desktop/______/tiny/pkg/strings.toCstring`, 0
_dbg_sym_163 db `/home/gx/Desktop/______/tiny/pkg/strings.toU64`, 0
_dbg_sym_164 db `/home/gx/Desktop/______/tiny/pkg/strings.fromI64`, 0
_dbg_sym_165 db `/home/gx/Desktop/______/tiny/pkg/strings.toString`, 0
_dbg_sym_166 db `/home/gx/Desktop/______/tiny/pkg/strings.parse`, 0
_dbg_sym_167 db `/home/gx/Desktop/______/tiny/pkg/strings.notFound`, 0
_dbg_sym_168 db `/home/gx/Desktop/______/tiny/pkg/strings.view`, 0
_dbg_sym_169 db `/home/gx/Desktop/______/tiny/pkg/strings.indexFrom`, 0
_dbg_sym_170 db `std_slices_push__T__Diag`, 0
_dbg_sym_171 db `std_slices_len__T__Node`, 0
_dbg_sym_172 db `std_slices_push__T__Node`, 0
_dbg_sym_173 db `std_slices_push__T__Arg`, 0
_dbg_sym_174 db `std_slices_push__T__snap`, 0
_dbg_sym_175 db `std_slices_len__T__snap`, 0
_dbg_sym_176 db `std_slices_pop__T__snap`, 0
_dbg_sym_177 db `std_maps_get__K__string`, 0
_dbg_sym_178 db `std_slices_push__T__Expression`, 0
_dbg_sym_179 db `std_slices_len__T__Arg`, 0
_dbg_sym_180 db `std_slices_push__T__TypeRef`, 0
_dbg_sym_181 db `std_slices_push__T__Field`, 0
_dbg_sym_182 db `std_slices_push__T__Name`, 0
_dbg_sym_183 db `std_slices_grow__T__Diag`, 0
_dbg_sym_184 db `std_slices_elemPtr__T__Diag`, 0
_dbg_sym_185 db `std_slices_grow__T__Node`, 0
_dbg_sym_186 db `std_slices_elemPtr__T__Node`, 0
_dbg_sym_187 db `std_slices_grow__T__Arg`, 0
_dbg_sym_188 db `std_slices_elemPtr__T__Arg`, 0
_dbg_sym_189 db `std_slices_grow__T__snap`, 0
_dbg_sym_190 db `std_slices_elemPtr__T__snap`, 0
_dbg_sym_191 db `std_slices_grow__T__Expression`, 0
_dbg_sym_192 db `std_slices_elemPtr__T__Expression`, 0
_dbg_sym_193 db `std_slices_grow__T__TypeRef`, 0
_dbg_sym_194 db `std_slices_elemPtr__T__TypeRef`, 0
_dbg_sym_195 db `std_slices_grow__T__Field`, 0
_dbg_sym_196 db `std_slices_elemPtr__T__Field`, 0
_dbg_sym_197 db `std_slices_grow__T__Name`, 0
_dbg_sym_198 db `std_slices_elemPtr__T__Name`, 0
_dbg_sym_199 db `/home/gx/Desktop/______/tiny/pkg/maps._bytesEq`, 0
_dbg_sym_200 db `/home/gx/Desktop/______/tiny/pkg/maps._fnv1a`, 0
_dbg_sym_201 db `/home/gx/Desktop/______/tiny/pkg/maps._roundUpU`, 0

; ============= vtable section =============
section .data
__vtable_FileBlock_Block:
    dq __gc_drop__FileBlock ; drop_fn

section .text.__gc_drop__FileBlock progbits alloc exec nowrite align=16
__gc_drop__FileBlock:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    mov rbx, rdi
    test rbx, rbx
    jz __gc_drop__FileBlock_done
    call std_memory_dropInc
    mov rdi, rbx
    call std_memory_free
__gc_drop__FileBlock_done:
    pop r12
    pop rbx
    leave
    ret
