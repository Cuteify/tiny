section .bss
    __global_std_memory_gFreeHeads resq 1
    __global_std_memory_gLeaks resq 1
    __global_std_memory_gLeakSizes resq 1
    __global_std_memory_gAllLeaks resq 1
    __global_std_memory_gAllLeakSizes resq 1
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList resb 24
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwReady resb 1
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList resb 24
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimReady resb 1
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
    __global_std_console_ESC dq 27
    __global_std_console_STDOUT_FD dq 1
    __global_std_console_CURSOR_UP dq 65
    __global_std_console_CURSOR_DOWN dq 66
    __global_std_console_CURSOR_RIGHT dq 67
    __global_std_console_CURSOR_LEFT dq 68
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
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_PREFETCH_CAP dq 24
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NONE dq 0
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_STRING dq 1
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_KEYWORD dq 2
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_DELIMITER dq 3
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NUMBER dq 4
    __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NAME dq 5
    __global__home_gx_Desktop_tiny_selfhost_errors_EN dq 0
    __global__home_gx_Desktop_tiny_selfhost_errors_ZH dq 1
    __global__home_gx_Desktop_tiny_selfhost_errors_ERROR dq 0
    __global__home_gx_Desktop_tiny_selfhost_errors_WARNING dq 1
    __global__home_gx_Desktop_tiny_selfhost_errors_NOTE dq 2
    __global__home_gx_Desktop_tiny_selfhost_errors_PANIC dq 3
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
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_testutil_arg1
    mov RAX, QWORD [RBP-144]
    mov QWORD [rbp-64+0], RAX
    mov RAX, QWORD [RBP-144+8]
    mov QWORD [rbp-64+8], RAX
    mov RAX, QWORD [RBP-144+16]
    mov QWORD [rbp-64+16], RAX
; 设置变量path
    mov RDI, QWORD [rbp-64]
    mov RSI, QWORD [rbp-64+8]
    mov RDX, QWORD [rbp-64+16]
    call __string_len
    mov RAX, RAX; len/cap 结果
; left operand
    cmp RAX, 0
    jne end_if_1
    if_1:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_1
    mov QWORD [rsp+0+8], 101
    mov QWORD [rsp+0+16], 101
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println
    mov RAX, 2
; return值存入RAX
    jmp func_end_main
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
    call _home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile
    mov QWORD[rbp-72], RAX
; 设置变量sf
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    movzx RAX, BYTE [RBX+24]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_2
    if_2:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_2
    mov QWORD [rsp+0+8], 25
    mov QWORD [rsp+0+16], 25
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_print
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
    call std_console_println
    mov RAX, 2
; return值存入RAX
    jmp func_end_main
    end_if_2:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_3
    mov QWORD [rsp+0+8], 23
    mov QWORD [rsp+0+16], 23
; 参数0
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_EN]
    mov QWORD [rsp+24], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_loadLocale
    mov QWORD[rbp-80], RAX
; 设置变量cat
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_EN]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_newReporter
    mov QWORD[rbp-88], RAX
; 设置变量rep
    sub rsp, 32; register args buffer
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, RBX; copySlots base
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer
    mov QWORD[rbp-96], RAX
; 设置变量l




    for_1: ; for循环开始


    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next
    mov QWORD[rbp-104], RAX
; 设置变量t
    mov RBX, QWORD [RBP-104]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NONE]
; right operand
    cmp R12, RCX
    jne end_if_3
    if_3:
    jmp for_1_end
    end_if_3:
    sub rsp, 32; register args buffer
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-104]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string
    mov RAX, QWORD [RBP-144]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-144+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-144+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_println
    for_1_continue:


    jmp for_1; for循环
    for_1_end: ; for循环结束
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    movzx RAX, BYTE [RBX+49]
; condition
    test RAX, RAX
    jz end_if_4
    if_4:
    sub rsp, 32; register args buffer
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll
    mov RAX, QWORD [RBP-144]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-144+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-144+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_print
    mov RAX, 1
; return值存入RAX
    jmp func_end_main
    end_if_4:
    mov RAX, 42
; return值存入RAX
    jmp func_end_main
    func_end_main:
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
    je end_if_5
    if_5:
    jmp func_end_std_memory_initFreeHeads
    end_if_5:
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
    jnb end_if_6
    if_6:
    jmp func_end_std_memory_initFreeHeads
    end_if_6:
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
    jne end_if_7
    if_7:
    mov RAX, 32
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfTiny
    end_if_7:
    mov QWORD[rbp-56], 32
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量i




    for_2: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jnb for_2_end
    for_2_body:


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
    jnb end_if_8
    if_8:
    mov QWORD[rbp-72], 16
; 设置变量step
    end_if_8:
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
    for_2_continue:


    jmp for_2; for循环
    for_2_end: ; for循环结束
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
    jne end_if_9
    if_9:
    mov RAX, 2048
; return值存入RAX
    jmp func_end_std_memory_blkSizeOfSmall
    end_if_9:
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




    for_3: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-48]
; right operand
    cmp R12, RCX
    jnb for_3_end
    for_3_body:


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
    for_3_continue:


    jmp for_3; for循环
    for_3_end: ; for循环结束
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
    jnbe end_if_10
    if_10:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOfTiny
; return值存入RAX
    jmp func_end_std_memory_blkSizeOf
    end_if_10:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 35
    jnbe end_if_11
    if_11:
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
    end_if_11:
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
    jnbe end_if_12
    if_12:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_slotOfTiny
    end_if_12:
    mov QWORD[rbp-56], 32
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量cls




    for_4: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 33
    jnb for_4_end
    for_4_body:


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
    jnb end_if_13
    if_13:
    mov QWORD[rbp-72], 16
; 设置变量step
    end_if_13:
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
    jb end_if_14
    if_14:
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_memory_slotOfTiny
    end_if_14:
    mov RAX, QWORD[rbp-80]
    mov QWORD[rbp-56], RAX
; 设置变量s
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量cls
    for_4_continue:


    jmp for_4; for循环
    for_4_end: ; for循环结束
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
    jnbe end_if_15
    if_15:
    mov RAX, 34
; return值存入RAX
    jmp func_end_std_memory_slotOfSmall
    end_if_15:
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
    jnbe end_if_16
    if_16:
    mov RAX, 36
; return值存入RAX
    jmp func_end_std_memory_slotOfMiddle
    end_if_16:
    mov QWORD[rbp-56], 4096
; 设置变量s
    mov QWORD[rbp-64], 0
; 设置变量cls




    for_5: ; for循环开始
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 23
    jnb for_5_end
    for_5_body:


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
    jb end_if_17
    if_17:
    mov RBX, QWORD[rbp-64]
    mov RAX, 36
    add RAX, RBX
    mov RBX, 1
    add RAX, RBX
; return值存入RAX
    jmp func_end_std_memory_slotOfMiddle
    end_if_17:
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-56], RAX
; 设置变量s
    mov RAX, QWORD[rbp-64]
    mov RBX, 1
    mov QWORD[rbp-64], RAX
    add QWORD[rbp-64], RBX
; 设置变量cls
    for_5_continue:


    jmp for_5; for循环
    for_5_end: ; for循环结束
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
    jnbe end_if_18
    if_18:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOfTiny
; return值存入RAX
    jmp func_end_std_memory_slotOf
    end_if_18:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_SMALL_MAX]
; right operand
    cmp R12, RCX
    jnbe end_if_19
    if_19:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOfSmall
; return值存入RAX
    jmp func_end_std_memory_slotOf
    end_if_19:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_MIDDLE_MAX]
; right operand
    cmp R12, RCX
    jnbe end_if_20
    if_20:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_slotOfMiddle
; return值存入RAX
    jmp func_end_std_memory_slotOf
    end_if_20:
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
    jb end_if_21
    if_21:
    mov RAX, 60
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    end_if_21:




    for_6: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    jbe for_6_end
    for_6_body:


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
    jnbe end_if_22
    if_22:
    mov RAX, QWORD[rbp-56]
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    end_if_22:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    sub QWORD[rbp-56], RBX
; 设置变量cls
    for_6_continue:


    jmp for_6; for循环
    for_6_end: ; for循环结束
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
    jbe end_if_23
    if_23:
    mov RAX, 60
; return值存入RAX
    jmp func_end_std_memory_freeListClassOf
    end_if_23:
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
    jb end_if_24
    if_24:
    jmp func_end_std_memory_insertFreeList
    end_if_24:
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
    je end_if_25
    if_25:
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
    end_if_25:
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
    jb end_if_26
    if_26:
    jmp func_end_std_memory_removeFreeList
    end_if_26:
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 0
    je else_if_27
    if_27:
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
    jmp end_if_27
    else_if_27:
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
    end_if_27:
    mov RAX, QWORD[rbp-64]
; left operand
    cmp RAX, 0
    je end_if_28
    if_28:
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
    end_if_28:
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
    jnb end_if_29
    if_29:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_commit
    end_if_29:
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
    jbe end_if_30
    if_30:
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
    je end_if_31
    and_mid_1:
    mov RAX, QWORD[rbp-120]
    mov RDX, QWORD[rel __global_std_memory_FLAG_MASK]
    mov RBX, QWORD[rel __global_std_memory_FLAG_MASK]
    not RBX
    and RAX, RBX
; left operand
    cmp RAX, 32
    jb end_if_31
    if_31:
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-104], RBX
; 设置变量firstPrevFree
    end_if_31:
    end_if_30:




    for_7: ; for循环开始
    mov RAX, QWORD[rbp-88]
    mov RDX, QWORD[rbp-56]
    add RAX, RDX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-96]
; right operand
    cmp R12, RCX
    jnbe for_7_end
    for_7_body:


    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD[rbp-128], RBX
; 设置变量flags
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je else_if_32
    if_32:
    mov RDX, QWORD[rbp-128]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-128], RDX
    or QWORD[rbp-128], RBX
; 设置变量flags
    jmp end_if_32
    else_if_32:
    mov RBX, QWORD[rbp-128]
    mov RDX, QWORD[rbp-104]
    mov QWORD[rbp-128], RBX
    or QWORD[rbp-128], RDX
; 设置变量flags
    end_if_32:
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
    for_7_continue:


    jmp for_7; for循环
    for_7_end: ; for循环结束
    mov RBX, QWORD[rbp-96]
    mov RDX, QWORD[rbp-88]
    mov QWORD[rbp-144], RBX
    sub QWORD[rbp-144], RDX
; 设置变量tail
    mov RAX, QWORD[rbp-144]
; left operand
    cmp RAX, 32
    jb else_if_33
    if_33:
    mov RBX, QWORD[rel __global_std_memory_IS_FREE]
    mov QWORD[rbp-152], RBX
; 设置变量flags
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je end_if_34
    if_34:
    mov RDX, QWORD[rbp-152]
    mov RBX, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-152], RDX
    or QWORD[rbp-152], RBX
; 设置变量flags
    end_if_34:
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
    jmp end_if_33
    else_if_33:
    mov RAX, QWORD[rbp-144]
; left operand
    cmp RAX, 0
    jbe end_if_35
    and_mid_2:
    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    je end_if_35
    if_35:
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
    je end_if_36
    if_36:
    mov RDX, QWORD[rbp-192]
    mov RSI, QWORD[rel __global_std_memory_PREV_FREE]
    mov QWORD[rbp-192], RDX
    or QWORD[rbp-192], RSI
; 设置变量flags2
    end_if_36:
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
    end_if_35:
    end_if_33:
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
    jnbe end_if_37
    if_37:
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
    je end_if_38
    and_mid_3:
    mov RAX, QWORD[rbp-88]
    mov RCX, QWORD[rel __global_std_memory_IS_FREE]
    and RAX, RCX
; left operand
    cmp RAX, 0
    je end_if_38
    if_38:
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
    end_if_38:
    end_if_37:
    mov RAX, QWORD[rbp-56]
    mov RDX, QWORD[rel __global_std_memory_PREV_FREE]
    and RAX, RDX
; left operand
    cmp RAX, 0
    je else_if_39
    if_39:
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
    jmp end_if_39
    else_if_39:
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
    end_if_39:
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
    jnbe end_if_40
    if_40:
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
    je end_if_41
    if_41:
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
    end_if_41:
    end_if_40:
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
    jnb end_if_42
    if_42:
    mov RAX, QWORD[rbp-64]
    mov QWORD[rbp-56], RAX
; 设置变量req
    end_if_42:
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_LARGE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_43
    if_43:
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
    jnb end_if_44
    if_44:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_44:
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
    end_if_43:
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_MIDDLE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_45
    if_45:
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
    jnb end_if_46
    if_46:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_46:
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
    jnbe end_if_47
    if_47:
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
    je end_if_48
    if_48:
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
    end_if_48:
    end_if_47:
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
    end_if_45:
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
    jne end_if_49
    if_49:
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
    jne end_if_50
    if_50:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_malloc
    end_if_50:
    end_if_49:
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
    je end_if_51
    if_51:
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
    end_if_51:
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
    jnb end_if_52
    if_52:
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 0
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_blkSizeOf
    mov QWORD[rbp-224], RAX
; 设置变量minBlk
    end_if_52:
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
    jb else_if_53
    if_53:
    mov RBX, QWORD[rbp-192]
    mov QWORD[rbp-232], RBX
; 设置变量useSize
    mov RDX, QWORD[rbp-216]
    mov RSI, QWORD[rbp-192]
    mov QWORD[rbp-240], RDX
    sub QWORD[rbp-240], RSI
; 设置变量rem
    jmp end_if_53
    else_if_53:
    mov RAX, QWORD[rbp-216]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-192]
; right operand
    cmp R12, RCX
    jnb end_if_54
    if_54:
    mov RBX, QWORD[rbp-192]
    mov QWORD[rbp-232], RBX
; 设置变量useSize
    end_if_54:
    end_if_53:
    mov RAX, QWORD[rbp-240]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-224]
; right operand
    cmp R12, RCX
    jb else_if_55
    if_55:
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
    jnbe end_if_56
    if_56:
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
    je end_if_57
    if_57:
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
    end_if_57:
    end_if_56:
    jmp end_if_55
    else_if_55:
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
    end_if_55:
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
    jnbe end_if_58
    if_58:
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
    je end_if_59
    if_59:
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
    end_if_59:
    end_if_58:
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
    jbe end_if_60
    if_60:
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
    jne end_if_61
    if_61:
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
    end_if_61:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_freeAt
    end_if_60:
    mov RAX, QWORD[rbp-64]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_MIDDLE_MAX]
; right operand
    cmp R12, RCX
    jbe end_if_62
    if_62:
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
    jne end_if_63
    if_63:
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
    end_if_63:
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
    end_if_62:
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
    jne end_if_64
    if_64:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_free
    end_if_64:
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    je end_if_65
    and_mid_5:
    mov RAX, QWORD[rel __global_std_memory_gAllLeakOverflow]
; left operand
    cmp RAX, 0
    jne end_if_65
    and_mid_4:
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
    jz end_if_65
    if_65:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_free
    end_if_65:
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
    je end_if_66
    if_66:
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
    end_if_66:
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
    jz end_if_67
    if_67:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackFreeAll
    end_if_67:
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


section .text.std_memory_memcpy progbits alloc exec nowrite align=16
global std_memory_memcpy
; ==============================
; Function: std_memory_memcpy
std_memory_memcpy:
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
    mov QWORD [rbp-64], RDX; 保存参数2到栈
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




    for_8: ; for循环开始
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jnb for_8_end
    for_8_body:


    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, QWORD[rbp-80]
    imul RAX, RBX
    mov RBX, QWORD[rbp-48]
    mov QWORD[rbp-88], RBX
    add QWORD[rbp-88], RAX
; 设置变量dstP
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, QWORD[rbp-80]
    imul RAX, RBX
    mov RBX, QWORD[rbp-56]
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量srcP
    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD [RAX]
    mov RAX, QWORD[rbp-88]
    mov QWORD [RAX], RBX
; expression statement
    mov RBX, QWORD[rbp-80]
    mov RAX, 1
    mov QWORD[rbp-80], RBX
    add QWORD[rbp-80], RAX
; 设置变量i
    for_8_continue:


    jmp for_8; for循环
    for_8_end: ; for循环结束
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RBX, QWORD[rbp-72]
    imul RAX, RBX
    mov RBX, QWORD[rbp-64]
    mov QWORD[rbp-104], RBX
    sub QWORD[rbp-104], RAX
; 设置变量rem
    mov QWORD[rbp-112], 0
; 设置变量j




    for_9: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jnb for_9_end
    for_9_body:


    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RCX, QWORD[rbp-72]
    imul RAX, RCX
    mov RBX, QWORD[rbp-48]
    add RBX, RAX
    mov RCX, QWORD[rbp-112]
    mov QWORD[rbp-120], RBX
    add QWORD[rbp-120], RCX
; 设置变量dstB
    mov RAX, QWORD[rel __global_std_memory_PTR_SIZE]
    mov RCX, QWORD[rbp-72]
    imul RAX, RCX
    mov RBX, QWORD[rbp-56]
    add RBX, RAX
    mov RCX, QWORD[rbp-112]
    mov QWORD[rbp-128], RBX
    add QWORD[rbp-128], RCX
; 设置变量srcB
    mov RCX, QWORD[rbp-128]
    movzx RBX, BYTE [RCX]
    mov RCX, QWORD[rbp-120]
    mov BYTE [RCX], bl
; expression statement
    mov RBX, QWORD[rbp-112]
    mov RCX, 1
    mov QWORD[rbp-112], RBX
    add QWORD[rbp-112], RCX
; 设置变量j
    for_9_continue:


    jmp for_9; for循环
    for_9_end: ; for循环结束
    mov RAX, QWORD[rbp-48]
; return值存入RAX
    jmp func_end_std_memory_memcpy
    func_end_std_memory_memcpy:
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
    jne end_if_68
    if_68:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeRC
    end_if_68:
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    je end_if_69
    and_mid_7:
    mov RAX, QWORD[rel __global_std_memory_gAllLeakOverflow]
; left operand
    cmp RAX, 0
    jne end_if_69
    and_mid_6:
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
    jz end_if_69
    if_69:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_freeRC
    end_if_69:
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
    jz end_if_70
    if_70:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_trackFreeAll
    end_if_70:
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
    jne end_if_71
    if_71:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_rcDec
    end_if_71:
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
    jne end_if_72
    if_72:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_rcDec
    end_if_72:
    mov RAX, QWORD[rbp-56]
; left operand
    cmp RAX, 1
    jnbe end_if_73
    if_73:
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
    end_if_73:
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
    je end_if_74
    if_74:
    jmp func_end_std_memory_initLeakTracker
    end_if_74:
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
    jnb end_if_75
    if_75:
    jmp func_end_std_memory_initLeakTracker
    end_if_75:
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
    je end_if_76
    if_76:
    jmp func_end_std_memory_initAllLeakTracker
    end_if_76:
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
    jnb end_if_77
    if_77:
    jmp func_end_std_memory_initAllLeakTracker
    end_if_77:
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
    jne end_if_78
    if_78:
    jmp func_end_std_memory_trackFree
    end_if_78:
    call std_memory_initLeakTracker
    mov RAX, QWORD[rel __global_std_memory_gFreeCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gFreeCount], RAX
    add QWORD[rel __global_std_memory_gFreeCount], RBX
; 设置变量gFreeCount
    mov QWORD[rbp-56], 0
; 设置变量i




    for_10: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_gLeakCount]
; right operand
    cmp R12, RCX
    jnb for_10_end
    for_10_body:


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
    jne end_if_79
    if_79:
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
    end_if_79:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_10_continue:


    jmp for_10; for循环
    for_10_end: ; for循环结束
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
    jne end_if_80
    if_80:
    jmp func_end_std_memory_trackAllocAll
    end_if_80:
    call std_memory_initAllLeakTracker
    mov RAX, QWORD[rel __global_std_memory_gAllAllocCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gAllAllocCount], RAX
    add QWORD[rel __global_std_memory_gAllAllocCount], RBX
; 设置变量gAllAllocCount
    mov RAX, QWORD[rel __global_std_memory_gAllLeakCount]
; left operand
    cmp RAX, 4096
    jnb else_if_81
    if_81:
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
    jmp end_if_81
    else_if_81:
    mov QWORD[rel __global_std_memory_gAllLeakOverflow], 1
; 设置变量gAllLeakOverflow
    end_if_81:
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
    jne end_if_82
    if_82:
    jmp func_end_std_memory_trackFreeAll
    end_if_82:
    call std_memory_initAllLeakTracker
    mov RAX, QWORD[rel __global_std_memory_gAllFreeCount]
    mov RBX, 1
    mov QWORD[rel __global_std_memory_gAllFreeCount], RAX
    add QWORD[rel __global_std_memory_gAllFreeCount], RBX
; 设置变量gAllFreeCount
    mov QWORD[rbp-56], 0
; 设置变量i




    for_11: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_gAllLeakCount]
; right operand
    cmp R12, RCX
    jnb for_11_end
    for_11_body:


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
    jne end_if_83
    if_83:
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
    end_if_83:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_11_continue:


    jmp for_11; for循环
    for_11_end: ; for循环结束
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
    jne end_if_84
    if_84:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    end_if_84:
    mov RAX, QWORD[rel __global_std_memory_gAllLeaks]
; left operand
    cmp RAX, 0
    jne end_if_85
    if_85:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    end_if_85:
    mov QWORD[rbp-56], 0
; 设置变量i




    for_12: ; for循环开始
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global_std_memory_gAllLeakCount]
; right operand
    cmp R12, RCX
    jnb for_12_end
    for_12_body:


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
    jne end_if_86
    if_86:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_memory_isTrackedAll
    end_if_86:
    mov RAX, QWORD[rbp-56]
    mov RBX, 1
    mov QWORD[rbp-56], RAX
    add QWORD[rbp-56], RBX
; 设置变量i
    for_12_continue:


    jmp for_12; for循环
    for_12_end: ; for循环结束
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
    jge end_if_87
    if_87:
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-128], RAX
; 设置变量minLen
    end_if_87:
    mov QWORD[rbp-136], 0
; 设置变量i




    for_13: ; for循环开始
    mov RAX, QWORD[rbp-136]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-128]
; right operand
    cmp R12, RCX
    jge for_13_end
    for_13_body:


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
    jge end_if_88
    if_88:
    mov RAX, -1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_88:
    mov RAX, QWORD[rbp-152]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-168]
; right operand
    cmp R12, RCX
    jle end_if_89
    if_89:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_89:
    mov RAX, QWORD[rbp-136]
    mov RBX, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RBX
; 设置变量i
    for_13_continue:


    jmp for_13; for循环
    for_13_end: ; for循环结束
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-120]
; right operand
    cmp R12, RCX
    jge end_if_90
    if_90:
    mov RAX, -1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_90:
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-120]
; right operand
    cmp R12, RCX
    jle end_if_91
    if_91:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_compare
    end_if_91:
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
    jne end_if_92
    if_92:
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
    end_if_92:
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




    for_14: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_14_end
    for_14_body:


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
    for_14_continue:


    jmp for_14; for循环
    for_14_end: ; for循环结束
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
    jne end_if_93
    if_93:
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
    end_if_93:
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




    for_15: ; for循环开始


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
    jl end_if_94
    if_94:
    jmp for_15_end
    end_if_94:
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
    for_15_continue:


    jmp for_15; for循环
    for_15_end: ; for循环结束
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




    for_16: ; for循环开始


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
    jl end_if_95
    if_95:




    for_17: ; for循环开始
    mov RAX, QWORD[rbp-168]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-128]
; right operand
    cmp R12, RCX
    jge for_17_end
    for_17_body:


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
    for_17_continue:


    jmp for_17; for循环
    for_17_end: ; for循环结束
    jmp for_16_end
    end_if_95:




    for_18: ; for循环开始
    mov RAX, QWORD[rbp-168]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-216]
; right operand
    cmp R12, RCX
    jge for_18_end
    for_18_body:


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
    for_18_continue:


    jmp for_18; for循环
    for_18_end: ; for循环结束
    mov QWORD[rbp-224], 0
; 设置变量j




    for_19: ; for循环开始
    mov RAX, QWORD[rbp-224]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-136]
; right operand
    cmp R12, RCX
    jge for_19_end
    for_19_body:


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
    for_19_continue:


    jmp for_19; for循环
    for_19_end: ; for循环结束
    mov RCX, QWORD[rbp-216]
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-168], RCX
    add QWORD[rbp-168], RAX
; 设置变量scan
    for_16_continue:


    jmp for_16; for循环
    for_16_end: ; for循环结束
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
    jne end_if_96
    if_96:
    mov RAX, 0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseUint
    end_if_96:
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




    for_20: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_20_end
    for_20_body:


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
    jb else_if_97
    and_mid_8:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 57
    jnbe else_if_97
    if_97:
    movzx RAX, BYTE[rbp-113]
    mov RBX, 48
    mov QWORD[rbp-121], RAX
    sub QWORD[rbp-121], RBX
; 设置变量d
    jmp end_if_97
    else_if_97:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 97
    jb else_if_98
    and_mid_9:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 122
    jnbe else_if_98
    if_98:
    movzx RAX, BYTE[rbp-113]
    mov RBX, 97
    sub RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-121], RAX
    add QWORD[rbp-121], RBX
; 设置变量d
    jmp end_if_98
    else_if_98:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 65
    jb else_if_99
    and_mid_10:
    movzx RAX, BYTE[rbp-113]
; left operand
    cmp RAX, 90
    jnbe else_if_99
    if_99:
    movzx RAX, BYTE[rbp-113]
    mov RBX, 65
    sub RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-121], RAX
    add QWORD[rbp-121], RBX
; 设置变量d
    jmp end_if_99
    else_if_99:
    mov RAX, 0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseUint
    end_if_99:
    end_if_98:
    end_if_97:
    mov RAX, QWORD[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jl end_if_100
    if_100:
    mov RAX, 0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseUint
    end_if_100:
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
    for_20_continue:


    jmp for_20; for循环
    for_20_end: ; for循环结束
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
    jne end_if_101
    if_101:
    mov RAX, 0x0
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_101:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 1
    jne end_if_102
    if_102:
    mov RAX, 0x3ff0000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_102:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 2
    jne end_if_103
    if_103:
    mov RAX, 0x4000000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_103:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 3
    jne end_if_104
    if_104:
    mov RAX, 0x4008000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_104:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 4
    jne end_if_105
    if_105:
    mov RAX, 0x4010000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_105:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 5
    jne end_if_106
    if_106:
    mov RAX, 0x4014000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_106:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 6
    jne end_if_107
    if_107:
    mov RAX, 0x4018000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_107:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 7
    jne end_if_108
    if_108:
    mov RAX, 0x401c000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_108:
    mov RAX, QWORD[rbp-48]
; left operand
    cmp RAX, 8
    jne end_if_109
    if_109:
    mov RAX, 0x4020000000000000
; return值存入RAX
    jmp func_end_std_strings_digitToF64
    end_if_109:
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
    jne end_if_110
    if_110:
    mov RAX, 0x0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_110:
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
    jne else_if_111
    if_111:
    mov RAX, QWORD[rbp-96]
    mov RBX, 1
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量i
    jmp end_if_111
    else_if_111:
    mov RAX, QWORD[rbp-88]
    mov RBX, QWORD[rbp-96]
    add RAX, RBX
    movzx RAX, BYTE [RAX]
; left operand
    cmp RAX, 45
    jne end_if_112
    if_112:
    mov DWORD[rbp-104], 0; 64bit low
    mov DWORD[rbp-100], 3220176896; 64bit high
; 设置变量sign
    mov RAX, QWORD[rbp-96]
    mov RBX, 1
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量i
    end_if_112:
    end_if_111:
    mov DWORD[rbp-112], 0; 64bit low
    mov DWORD[rbp-108], 0; 64bit high
; 设置变量intPart
    mov BYTE[rbp-113], 0
; 设置变量sawDigit




    for_21: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_21_end
    for_and_mid_1:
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
    jz for_21_end
    for_21_body:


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
    for_21_continue:


    jmp for_21; for循环
    for_21_end: ; for循环结束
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
    jge end_if_113
    and_mid_11:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 46
    jne end_if_113
    if_113:
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i




    for_22: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_22_end
    for_and_mid_2:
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
    jz for_22_end
    for_22_body:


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
    for_22_continue:


    jmp for_22; for循环
    for_22_end: ; for循环结束
    end_if_113:
    movzx RCX, BYTE[rbp-113]
    cmp RCX, 0
    sete cl
    movzx RCX, cl
    mov RAX, RCX
; condition
    test RAX, RAX
    jz end_if_114
    if_114:
    mov RAX, 0x0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_114:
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
    jge end_if_115
    and_mid_12:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 101
    je if_115
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 69
    je if_115
    jne end_if_115
    if_115:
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
    jge else_if_116
    and_mid_13:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 43
    jne else_if_116
    if_116:
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    jmp end_if_116
    else_if_116:
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge end_if_117
    and_mid_14:
    mov RCX, QWORD[rbp-88]
    mov RAX, QWORD[rbp-96]
    add RCX, RAX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 45
    jne end_if_117
    if_117:
    mov QWORD[rbp-145], -1
; 设置变量expSign
    mov RCX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RCX
    add QWORD[rbp-96], RAX
; 设置变量i
    end_if_117:
    end_if_116:
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge if_118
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
    jnz if_118
    jz end_if_118
    if_118:
    mov RAX, 0x0
; return值存入RAX
    mov RDX, 0
; return值存入RDX
    jmp func_end_std_strings_parseFloat
    end_if_118:




    for_23: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_23_end
    for_and_mid_3:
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
    jz for_23_end
    for_23_body:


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
    for_23_continue:


    jmp for_23; for循环
    for_23_end: ; for循环结束
    end_if_115:
    mov DWORD[rbp-161], 0; 64bit low
    mov DWORD[rbp-157], 1072693248; 64bit high
; 设置变量pow10
    mov QWORD[rbp-169], 0
; 设置变量k




    for_24: ; for循环开始
    mov RAX, QWORD[rbp-169]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-153]
; right operand
    cmp R12, RCX
    jge for_24_end
    for_and_mid_4:
    mov RAX, QWORD[rbp-169]
; left operand
    cmp RAX, 308
    jge for_24_end
    for_24_body:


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
    for_24_continue:


    jmp for_24; for循环
    for_24_end: ; for循环结束
    mov RAX, QWORD[rbp-145]
; left operand
    cmp RAX, 0
    jge end_if_119
    if_119:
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
    end_if_119:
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
    jl else_if_120
    and_mid_15:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 57
    jg else_if_120
    if_120:
    mov RAX, QWORD[rbp-72]
    mov RBX, 48
    mov QWORD[rbp-64], RAX
    sub QWORD[rbp-64], RBX
; 设置变量d
    jmp end_if_120
    else_if_120:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 97
    jl else_if_121
    and_mid_16:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 102
    jg else_if_121
    if_121:
    mov RBX, QWORD[rbp-72]
    mov RAX, 97
    sub RBX, RAX
    mov RAX, 10
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量d
    jmp end_if_121
    else_if_121:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 65
    jl else_if_122
    and_mid_17:
    mov RAX, QWORD[rbp-72]
; left operand
    cmp RAX, 70
    jg else_if_122
    if_122:
    mov RBX, QWORD[rbp-72]
    mov RAX, 65
    sub RBX, RAX
    mov RAX, 10
    mov QWORD[rbp-64], RBX
    add QWORD[rbp-64], RAX
; 设置变量d
    jmp end_if_122
    else_if_122:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_isIntDigit
    end_if_122:
    end_if_121:
    end_if_120:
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
    jne end_if_123
    if_123:
    mov RAX, 1
; return值存入RAX
    jmp func_end_std_strings_eq
    end_if_123:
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




    for_25: ; for循环开始
    mov RAX, QWORD[rbp-104]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_25_end
    for_25_body:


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
    for_25_continue:


    jmp for_25; for循环
    for_25_end: ; for循环结束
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
    jge else_if_124
    if_124:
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
    jmp end_if_124
    else_if_124:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_toU64
    mov QWORD[rbp-65], RAX
; 设置变量num
    end_if_124:
    mov QWORD[rbp-73], 1
; 设置变量digits
    mov RAX, QWORD[rbp-65]
    mov QWORD[rbp-81], RAX
; 设置变量tmp




    for_26: ; for循环开始
    mov RAX, QWORD[rbp-81]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-56]
; right operand
    cmp R12, RCX
    jl for_26_end
    for_26_body:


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
    for_26_continue:


    jmp for_26; for循环
    for_26_end: ; for循环结束
    mov RAX, QWORD[rbp-73]
    mov QWORD[rbp-89], RAX
; 设置变量total
    movzx RAX, BYTE[rbp-57]
; condition
    test RAX, RAX
    jz end_if_125
    if_125:
    mov RAX, QWORD[rbp-89]
    mov RBX, 1
    mov QWORD[rbp-89], RAX
    add QWORD[rbp-89], RBX
; 设置变量total
    end_if_125:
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
    jne else_if_126
    if_126:
    mov RAX, QWORD[rbp-105]
    mov QWORD[rbp-121], RAX
; 设置变量_p14
    mov RAX, 48
    mov RBX, QWORD[rbp-121]
    mov BYTE [RBX], al
; expression statement
    jmp end_if_126
    else_if_126:
    mov QWORD[rbp-129], 0
; 设置变量i




    for_27: ; for循环开始
    mov RAX, QWORD[rbp-113]
; left operand
    cmp RAX, 0
    jle for_27_end
    for_27_body:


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
    jge else_if_127
    if_127:
    mov RAX, QWORD[rbp-137]
    mov RBX, 48
    mov QWORD[rbp-145], RAX
    add QWORD[rbp-145], RBX
; 设置变量ch
    jmp end_if_127
    else_if_127:
    mov RAX, QWORD[rbp-137]
; left operand
    cmp RAX, 36
    jge else_if_128
    if_128:
    mov RAX, QWORD[rbp-137]
    mov RBX, 97
    add RAX, RBX
    mov RBX, 10
    mov QWORD[rbp-145], RAX
    sub QWORD[rbp-145], RBX
; 设置变量ch
    jmp end_if_128
    else_if_128:
    mov RAX, QWORD[rbp-137]
    mov RBX, 65
    add RAX, RBX
    mov RBX, 36
    mov QWORD[rbp-145], RAX
    sub QWORD[rbp-145], RBX
; 设置变量ch
    end_if_128:
    end_if_127:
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
    for_27_continue:


    jmp for_27; for循环
    for_27_end: ; for循环结束
    end_if_126:
    movzx RAX, BYTE[rbp-57]
; condition
    test RAX, RAX
    jz end_if_129
    if_129:
    mov RAX, QWORD[rbp-105]
    mov QWORD[rbp-161], RAX
; 设置变量_p16
    mov RAX, 45
    mov RBX, QWORD[rbp-161]
    mov BYTE [RBX], al
; expression statement
    end_if_129:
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
    jne end_if_130
    if_130:
    mov RAX, 0
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    end_if_130:
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jle end_if_131
    if_131:
    call std_strings_notFound
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    end_if_131:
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




    for_28: ; for循环开始
    mov RAX, QWORD[rbp-136]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-144]
; right operand
    cmp R12, RCX
    jg for_28_end
    for_28_body:


    mov BYTE[rbp-145], 1
; 设置变量found
    mov QWORD[rbp-153], 0
; 设置变量j




    for_29: ; for循环开始
    mov RAX, QWORD[rbp-153]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-112]
; right operand
    cmp R12, RCX
    jge for_29_end
    for_29_body:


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
    je end_if_132
    if_132:
    mov BYTE[rbp-145], 0
; 设置变量found
    jmp for_29_end
    end_if_132:
    mov RAX, QWORD[rbp-153]
    mov RBX, 1
    mov QWORD[rbp-153], RAX
    add QWORD[rbp-153], RBX
; 设置变量j
    for_29_continue:


    jmp for_29; for循环
    for_29_end: ; for循环结束
    movzx RAX, BYTE[rbp-145]
; condition
    test RAX, RAX
    jz end_if_133
    if_133:
    mov RAX, QWORD[rbp-136]
; return值存入RAX
    jmp func_end_std_strings_indexFrom
    end_if_133:
    mov RAX, QWORD[rbp-136]
    mov RBX, 1
    mov QWORD[rbp-136], RAX
    add QWORD[rbp-136], RBX
; 设置变量i
    for_28_continue:


    jmp for_28; for循环
    for_28_end: ; for循环结束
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
    je if_134
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+8]
; left operand
    cmp RAX, 0
    je if_134
    jne end_if_134
    if_134:
    jmp func_end_std_debug_writeStderr
    end_if_134:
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
    mov QWORD [rsp+0], str_4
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
    mov QWORD [rsp+0], str_5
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


section .text.std_console_print progbits alloc exec nowrite align=16
global std_console_print
; ==============================
; Function: std_console_print
std_console_print:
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
    jmp func_end_std_console_print
    func_end_std_console_print:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text.std_console_println progbits alloc exec nowrite align=16
global std_console_println
; ==============================
; Function: std_console_println
std_console_println:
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
    call std_console_print
    mov DWORD[rbp-68], EAX
; 设置变量n
    mov EAX, DWORD[rbp-68]
    mov RBX, RAX
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_5
    mov QWORD [rsp+0+8], 1
    mov QWORD [rsp+0+16], 1
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_console_print
    mov DWORD[rbp-68], EBX
    add DWORD[rbp-68], EAX
; 设置变量n
    mov EAX, DWORD[rbp-68]
; return值存入RAX
    jmp func_end_std_console_println
    func_end_std_console_println:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable
_home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 88; 分配局部变量空间(88字节, 含对齐)
    mov QWORD [rbp-56], R10; 保存返回槽地址
    movzx RAX, BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwReady]
; condition
    test RAX, RAX
    jz end_if_135
    if_135:
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList+16]
    mov QWORD [rbp-80+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable
    end_if_135:
    mov RDI, 720
    call std_memory_malloc
    mov R12, RAX; list buffer
    mov QWORD [R12+0], str_6
    mov QWORD [R12+8], 5
    mov QWORD [R12+16], 5
    mov QWORD [R12+24], str_7
    mov QWORD [R12+32], 5
    mov QWORD [R12+40], 5
    mov QWORD [R12+48], str_8
    mov QWORD [R12+56], 4
    mov QWORD [R12+64], 4
    mov QWORD [R12+72], str_9
    mov QWORD [R12+80], 5
    mov QWORD [R12+88], 5
    mov QWORD [R12+96], str_10
    mov QWORD [R12+104], 8
    mov QWORD [R12+112], 8
    mov QWORD [R12+120], str_11
    mov QWORD [R12+128], 7
    mov QWORD [R12+136], 7
    mov QWORD [R12+144], str_12
    mov QWORD [R12+152], 5
    mov QWORD [R12+160], 5
    mov QWORD [R12+168], str_13
    mov QWORD [R12+176], 4
    mov QWORD [R12+184], 4
    mov QWORD [R12+192], str_14
    mov QWORD [R12+200], 4
    mov QWORD [R12+208], 4
    mov QWORD [R12+216], str_15
    mov QWORD [R12+224], 6
    mov QWORD [R12+232], 6
    mov QWORD [R12+240], str_16
    mov QWORD [R12+248], 11
    mov QWORD [R12+256], 11
    mov QWORD [R12+264], str_17
    mov QWORD [R12+272], 5
    mov QWORD [R12+280], 5
    mov QWORD [R12+288], str_18
    mov QWORD [R12+296], 7
    mov QWORD [R12+304], 7
    mov QWORD [R12+312], str_19
    mov QWORD [R12+320], 2
    mov QWORD [R12+328], 2
    mov QWORD [R12+336], str_20
    mov QWORD [R12+344], 3
    mov QWORD [R12+352], 3
    mov QWORD [R12+360], str_21
    mov QWORD [R12+368], 2
    mov QWORD [R12+376], 2
    mov QWORD [R12+384], str_22
    mov QWORD [R12+392], 6
    mov QWORD [R12+400], 6
    mov QWORD [R12+408], str_23
    mov QWORD [R12+416], 9
    mov QWORD [R12+424], 9
    mov QWORD [R12+432], str_24
    mov QWORD [R12+440], 3
    mov QWORD [R12+448], 3
    mov QWORD [R12+456], str_25
    mov QWORD [R12+464], 3
    mov QWORD [R12+472], 3
    mov QWORD [R12+480], str_26
    mov QWORD [R12+488], 5
    mov QWORD [R12+496], 5
    mov QWORD [R12+504], str_27
    mov QWORD [R12+512], 3
    mov QWORD [R12+520], 3
    mov QWORD [R12+528], str_28
    mov QWORD [R12+536], 6
    mov QWORD [R12+544], 6
    mov QWORD [R12+552], str_29
    mov QWORD [R12+560], 6
    mov QWORD [R12+568], 6
    mov QWORD [R12+576], str_30
    mov QWORD [R12+584], 6
    mov QWORD [R12+592], 6
    mov QWORD [R12+600], str_31
    mov QWORD [R12+608], 4
    mov QWORD [R12+616], 4
    mov QWORD [R12+624], str_32
    mov QWORD [R12+632], 3
    mov QWORD [R12+640], 3
    mov QWORD [R12+648], str_33
    mov QWORD [R12+656], 4
    mov QWORD [R12+664], 4
    mov QWORD [R12+672], str_34
    mov QWORD [R12+680], 3
    mov QWORD [R12+688], 3
    mov QWORD [R12+696], str_35
    mov QWORD [R12+704], 5
    mov QWORD [R12+712], 5
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList], R12
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList+8], 30
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList+16], 30
; 设置变量gKwList
    mov BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwReady], 1
; 设置变量gKwReady
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList]
    mov QWORD [rbp-80+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList+8]
    mov QWORD [rbp-80+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gKwList+16]
    mov QWORD [rbp-80+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable
_home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 104; 分配局部变量空间(104字节, 含对齐)
    mov QWORD [rbp-72], R10; 保存返回槽地址
    movzx RAX, BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimReady]
; condition
    test RAX, RAX
    jz end_if_136
    if_136:
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+16]
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable
    end_if_136:
    mov RDI, 1392
    call std_memory_malloc
    mov R12, RAX; list buffer
    mov QWORD [R12+0], str_36
    mov QWORD [R12+8], 1
    mov QWORD [R12+16], 1
    mov QWORD [R12+24], str_5
    mov QWORD [R12+32], 1
    mov QWORD [R12+40], 1
    mov QWORD [R12+48], str_37
    mov QWORD [R12+56], 1
    mov QWORD [R12+64], 1
    mov QWORD [R12+72], str_38
    mov QWORD [R12+80], 1
    mov QWORD [R12+88], 1
    mov QWORD [R12+96], str_39
    mov QWORD [R12+104], 1
    mov QWORD [R12+112], 1
    mov QWORD [R12+120], str_40
    mov QWORD [R12+128], 2
    mov QWORD [R12+136], 2
    mov QWORD [R12+144], str_41
    mov QWORD [R12+152], 1
    mov QWORD [R12+160], 1
    mov QWORD [R12+168], str_42
    mov QWORD [R12+176], 1
    mov QWORD [R12+184], 1
    mov QWORD [R12+192], str_43
    mov QWORD [R12+200], 2
    mov QWORD [R12+208], 2
    mov QWORD [R12+216], str_44
    mov QWORD [R12+224], 1
    mov QWORD [R12+232], 1
    mov QWORD [R12+240], str_45
    mov QWORD [R12+248], 2
    mov QWORD [R12+256], 2
    mov QWORD [R12+264], str_46
    mov QWORD [R12+272], 2
    mov QWORD [R12+280], 2
    mov QWORD [R12+288], str_47
    mov QWORD [R12+296], 1
    mov QWORD [R12+304], 1
    mov QWORD [R12+312], str_48
    mov QWORD [R12+320], 1
    mov QWORD [R12+328], 1
    mov QWORD [R12+336], str_49
    mov QWORD [R12+344], 1
    mov QWORD [R12+352], 1
    mov QWORD [R12+360], str_50
    mov QWORD [R12+368], 1
    mov QWORD [R12+376], 1
    mov QWORD [R12+384], str_51
    mov QWORD [R12+392], 2
    mov QWORD [R12+400], 2
    mov QWORD [R12+408], str_52
    mov QWORD [R12+416], 1
    mov QWORD [R12+424], 1
    mov QWORD [R12+432], str_53
    mov QWORD [R12+440], 2
    mov QWORD [R12+448], 2
    mov QWORD [R12+456], str_54
    mov QWORD [R12+464], 2
    mov QWORD [R12+472], 2
    mov QWORD [R12+480], str_55
    mov QWORD [R12+488], 1
    mov QWORD [R12+496], 1
    mov QWORD [R12+504], str_56
    mov QWORD [R12+512], 1
    mov QWORD [R12+520], 1
    mov QWORD [R12+528], str_57
    mov QWORD [R12+536], 2
    mov QWORD [R12+544], 2
    mov QWORD [R12+552], str_58
    mov QWORD [R12+560], 2
    mov QWORD [R12+568], 2
    mov QWORD [R12+576], str_59
    mov QWORD [R12+584], 2
    mov QWORD [R12+592], 2
    mov QWORD [R12+600], str_60
    mov QWORD [R12+608], 1
    mov QWORD [R12+616], 1
    mov QWORD [R12+624], str_61
    mov QWORD [R12+632], 3
    mov QWORD [R12+640], 3
    mov QWORD [R12+648], str_62
    mov QWORD [R12+656], 1
    mov QWORD [R12+664], 1
    mov QWORD [R12+672], str_63
    mov QWORD [R12+680], 2
    mov QWORD [R12+688], 2
    mov QWORD [R12+696], str_64
    mov QWORD [R12+704], 2
    mov QWORD [R12+712], 2
    mov QWORD [R12+720], str_65
    mov QWORD [R12+728], 2
    mov QWORD [R12+736], 2
    mov QWORD [R12+744], str_66
    mov QWORD [R12+752], 1
    mov QWORD [R12+760], 1
    mov QWORD [R12+768], str_67
    mov QWORD [R12+776], 2
    mov QWORD [R12+784], 2
    mov QWORD [R12+792], str_68
    mov QWORD [R12+800], 1
    mov QWORD [R12+808], 1
    mov QWORD [R12+816], str_69
    mov QWORD [R12+824], 1
    mov QWORD [R12+832], 1
    mov QWORD [R12+840], str_70
    mov QWORD [R12+848], 2
    mov QWORD [R12+856], 2
    mov QWORD [R12+864], str_71
    mov QWORD [R12+872], 3
    mov QWORD [R12+880], 3
    mov QWORD [R12+888], str_72
    mov QWORD [R12+896], 2
    mov QWORD [R12+904], 2
    mov QWORD [R12+912], str_73
    mov QWORD [R12+920], 1
    mov QWORD [R12+928], 1
    mov QWORD [R12+936], str_74
    mov QWORD [R12+944], 2
    mov QWORD [R12+952], 2
    mov QWORD [R12+960], str_75
    mov QWORD [R12+968], 1
    mov QWORD [R12+976], 1
    mov QWORD [R12+984], str_76
    mov QWORD [R12+992], 2
    mov QWORD [R12+1000], 2
    mov QWORD [R12+1008], str_77
    mov QWORD [R12+1016], 2
    mov QWORD [R12+1024], 2
    mov QWORD [R12+1032], str_78
    mov QWORD [R12+1040], 3
    mov QWORD [R12+1048], 3
    mov QWORD [R12+1056], str_79
    mov QWORD [R12+1064], 1
    mov QWORD [R12+1072], 1
    mov QWORD [R12+1080], str_80
    mov QWORD [R12+1088], 1
    mov QWORD [R12+1096], 1
    mov QWORD [R12+1104], str_81
    mov QWORD [R12+1112], 1
    mov QWORD [R12+1120], 1
    mov QWORD [R12+1128], str_82
    mov QWORD [R12+1136], 1
    mov QWORD [R12+1144], 1
    mov QWORD [R12+1152], str_83
    mov QWORD [R12+1160], 1
    mov QWORD [R12+1168], 1
    mov QWORD [R12+1176], str_84
    mov QWORD [R12+1184], 1
    mov QWORD [R12+1192], 1
    mov QWORD [R12+1200], str_85
    mov QWORD [R12+1208], 2
    mov QWORD [R12+1216], 2
    mov QWORD [R12+1224], str_86
    mov QWORD [R12+1232], 1
    mov QWORD [R12+1240], 1
    mov QWORD [R12+1248], str_87
    mov QWORD [R12+1256], 1
    mov QWORD [R12+1264], 1
    mov QWORD [R12+1272], str_88
    mov QWORD [R12+1280], 1
    mov QWORD [R12+1288], 1
    mov QWORD [R12+1296], str_89
    mov QWORD [R12+1304], 2
    mov QWORD [R12+1312], 2
    mov QWORD [R12+1320], str_90
    mov QWORD [R12+1328], 2
    mov QWORD [R12+1336], 2
    mov QWORD [R12+1344], str_91
    mov QWORD [R12+1352], 1
    mov QWORD [R12+1360], 1
    mov QWORD [R12+1368], str_92
    mov QWORD [R12+1376], 1
    mov QWORD [R12+1384], 1
    mov QWORD [rbp-64], R12
    mov QWORD [rbp-64+8], 58
    mov QWORD [rbp-64+16], 58
; 设置变量ds
    mov RAX, QWORD [rbp-64]
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+16], RAX
; 设置变量gDelimList
    mov BYTE[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimReady], 1
; 设置变量gDelimReady
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_gDelimList+16]
    mov QWORD [rbp-96+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword
_home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable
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




    for_30: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jg for_30_end
    for_30_body:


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
    jge idx_norm_ok_2553020a4690
    add RAX, QWORD [rbp-88+8]
    idx_norm_ok_2553020a4690:
    test RAX, RAX
    js idx_oob_2553020ea870
    cmp QWORD [rbp-88+8], RAX
    jg idx_ok_2553020ea870
    idx_oob_2553020ea870:
    push RAX
    call _panic_index_oob
    idx_ok_2553020ea870:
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
    jne end_if_137
    if_137:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword
    end_if_137:
    mov RAX, QWORD[rbp-120]
; left operand
    cmp RAX, 0
    jge else_if_138
    if_138:
    mov RBX, QWORD[rbp-112]
    mov RAX, 1
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量lo
    jmp end_if_138
    else_if_138:
    mov RBX, QWORD[rbp-112]
    mov RAX, 1
    mov QWORD[rbp-104], RBX
    sub QWORD[rbp-104], RAX
; 设置变量hi
    end_if_138:
    for_30_continue:


    jmp for_30; for循环
    for_30_end: ; for循环结束
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
_home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable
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




    for_31: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge for_31_end
    for_31_body:


    sub rsp, 48; register args buffer
    mov RAX, QWORD[rbp-96]
    test RAX, RAX
    jge idx_norm_ok_255302377770
    add RAX, QWORD [rbp-88+8]
    idx_norm_ok_255302377770:
    test RAX, RAX
    js idx_oob_255302377b30
    cmp QWORD [rbp-88+8], RAX
    jg idx_ok_255302377b30
    idx_oob_255302377b30:
    push RAX
    call _panic_index_oob
    idx_ok_255302377b30:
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
    jz end_if_139
    if_139:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
    end_if_139:
    mov RBX, QWORD[rbp-96]
    mov RAX, 1
    mov QWORD[rbp-96], RBX
    add QWORD[rbp-96], RAX
; 设置变量i
    for_31_continue:


    jmp for_31; for循环
    for_31_end: ; for循环结束
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer
_home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer:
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
    jg end_if_140
    if_140:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_93
    mov QWORD [rsp+0+8], 13
    mov QWORD [rsp+0+16], 13
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_140:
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull
_home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull:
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty
_home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty:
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
_home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull
; condition
    test RAX, RAX
    jz end_if_141
    if_141:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    end_if_141:
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+32]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_255302411680
    add RAX, QWORD [RBX+8]
    idx_norm_ok_255302411680:
    test RAX, RAX
    js idxw_oob_255302411d10
    cmp QWORD [RBX+8], RAX
    jg idxw_ok_255302411d10
    idxw_oob_255302411d10:
    push RAX
    call _panic_index_oob
    idxw_ok_255302411d10:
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
    jne end_if_142
    if_142:
    mov RCX, QWORD[rbp+-48]
    mov BYTE[RCX+40], 1
; 设置变量self.f
    end_if_142:
    mov RAX, 1
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read
_home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty
; condition
    test RAX, RAX
    jz end_if_143
    if_143:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read
    end_if_143:
    mov RCX, QWORD[rbp+-48]
    mov RAX, QWORD [RCX+24]
    mov RBX, QWORD[rbp+-48]
    test RAX, RAX
    jge idx_norm_ok_25530244ac30
    add RAX, QWORD [RBX+8]
    idx_norm_ok_25530244ac30:
    test RAX, RAX
    js idx_oob_25530244ad20
    cmp QWORD [RBX+8], RAX
    jg idx_ok_25530244ad20
    idx_oob_25530244ad20:
    push RAX
    call _panic_index_oob
    idx_ok_25530244ad20:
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
    jge idx_norm_ok_25530244b680
    add RAX, QWORD [RBX+8]
    idx_norm_ok_25530244b680:
    test RAX, RAX
    js idxw_oob_25530244bb30
    cmp QWORD [RBX+8], RAX
    jg idxw_ok_25530244bb30
    idxw_oob_25530244bb30:
    push RAX
    call _panic_index_oob
    idxw_ok_25530244bb30:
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer
_home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_PREFETCH_CAP]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
_home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase:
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
    jl end_if_144
    if_144:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    end_if_144:
    mov RAX, QWORD[rbp-72]
    test RAX, RAX
    jge idx_norm_ok_2553023be4b0
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_2553023be4b0:
    test RAX, RAX
    js idx_oob_2553023be5a0
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_2553023be5a0
    idx_oob_2553023be5a0:
    push RAX
    call _panic_index_oob
    idx_ok_2553023be5a0:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 48
    je end_if_145
    if_145:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    end_if_145:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    add RAX, RBX
    test RAX, RAX
    jge idx_norm_ok_2553023bec30
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_2553023bec30:
    test RAX, RAX
    js idx_oob_2553023bee10
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_2553023bee10
    idx_oob_2553023bee10:
    push RAX
    call _panic_index_oob
    idx_ok_2553023bee10:
    mov RBX, QWORD [rbp-64]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-73], al
; 设置变量c
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 120
    je if_146
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 88
    je if_146
    jne end_if_146
    if_146:
    mov RAX, 16
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    end_if_146:
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 98
    je if_147
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 66
    je if_147
    jne end_if_147
    if_147:
    mov RAX, 2
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    end_if_147:
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 111
    je if_148
    movzx RAX, BYTE[rbp-73]
; left operand
    cmp RAX, 79
    je if_148
    jne end_if_148
    if_148:
    mov RAX, 8
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    end_if_148:
    mov RAX, 0
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch:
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




    for_32: ; for循环开始
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_32_end
    for_32_body:


    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_255302404f00
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_255302404f00:
    test RAX, RAX
    js idx_oob_255302404ff0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_255302404ff0
    idx_oob_255302404ff0:
    push RAX
    call _panic_index_oob
    idx_ok_255302404ff0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-81], al
; 设置变量c
    movzx RAX, BYTE[rbp-81]
; left operand
    cmp RAX, 32
    je if_149
    movzx RAX, BYTE[rbp-81]
; left operand
    cmp RAX, 9
    je if_149
    jne else_if_149
    if_149:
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
    jmp end_if_149
    else_if_149:
    jmp for_32_end
    end_if_149:
    for_32_continue:


    jmp for_32; for循环
    for_32_end: ; for循环结束
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jl end_if_150
    if_150:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NONE]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-89]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    end_if_150:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_25530240d1d0
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_25530240d1d0:
    test RAX, RAX
    js idx_oob_25530240d2c0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_25530240d2c0
    idx_oob_25530240d2c0:
    push RAX
    call _panic_index_oob
    idx_ok_25530240d2c0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne end_if_151
    if_151:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_DELIMITER]
    mov QWORD [RBX+0], RAX
    mov RBX, QWORD [RSP]
    mov QWORD [RBX+24], str_5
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-97]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    end_if_151:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_2553024132c0
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_2553024132c0:
    test RAX, RAX
    js idx_oob_2553024133b0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_2553024133b0
    idx_oob_2553024133b0:
    push RAX
    call _panic_index_oob
    idx_ok_2553024133b0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 13
    jne end_if_152
    if_152:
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
    jge end_if_153
    and_mid_18:
    mov RAX, QWORD[rbp-105]
    test RAX, RAX
    jge idx_norm_ok_255302420000
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_255302420000:
    test RAX, RAX
    js idx_oob_2553024200f0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_2553024200f0
    idx_oob_2553024200f0:
    push RAX
    call _panic_index_oob
    idx_ok_2553024200f0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne end_if_153
    if_153:
    mov RBX, QWORD[rbp-105]
    mov RAX, 1
    mov QWORD[rbp-105], RBX
    add QWORD[rbp-105], RAX
; 设置变量endPos
    end_if_153:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_DELIMITER]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-113]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    end_if_152:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter
    mov QWORD[rbp-121], RAX
; 设置变量delimiterStart
    mov RAX, QWORD[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD [RBX+72]
; right operand
    cmp R12, RCX
    jne end_if_154
    if_154:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    end_if_154:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_25530244cd20
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_25530244cd20:
    test RAX, RAX
    js idx_oob_25530244ce10
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_25530244ce10
    idx_oob_25530244ce10:
    push RAX
    call _panic_index_oob
    idx_ok_25530244ce10:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 48
    jl end_if_155
    and_mid_19:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    test RAX, RAX
    jge idx_norm_ok_25530244d3b0
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_25530244d3b0:
    test RAX, RAX
    js idx_oob_25530244d4a0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_25530244d4a0
    idx_oob_25530244d4a0:
    push RAX
    call _panic_index_oob
    idx_ok_25530244d4a0:
    mov RBX, QWORD [rbp-72]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 57
    jg end_if_155
    if_155:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    end_if_155:
    mov RBX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NAME]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword
; condition
    test RAX, RAX
    jz end_if_156
    if_156:
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_KEYWORD]
    mov QWORD[rbp-129], RAX
; 设置变量ttype
    end_if_156:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-161]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch:
    add rsp, 216; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    mov QWORD[rbp-112], RAX
; 设置变量base
    mov RAX, QWORD[rbp-88]
    mov QWORD[rbp-120], RAX
; 设置变量start
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    je end_if_157
    if_157:
    mov RAX, QWORD[rbp-88]
    mov RBX, 2
    mov QWORD[rbp-120], RAX
    add QWORD[rbp-120], RBX
; 设置变量start
    end_if_157:
    mov RAX, QWORD[rbp-120]
    mov QWORD[rbp-128], RAX
; 设置变量e
    mov RAX, QWORD[rbp-112]
    mov QWORD[rbp-136], RAX
; 设置变量digitBase
    mov RAX, QWORD[rbp-136]
; left operand
    cmp RAX, 0
    jne end_if_158
    if_158:
    mov QWORD[rbp-136], 10
; 设置变量digitBase
    end_if_158:




    for_33: ; for循环开始
    mov RAX, QWORD[rbp-128]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_33_end
    for_33_body:


    mov RAX, QWORD[rbp-128]
    test RAX, RAX
    jge idx_norm_ok_255302463860
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_255302463860:
    test RAX, RAX
    js idx_oob_255302463950
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_255302463950
    idx_oob_255302463950:
    push RAX
    call _panic_index_oob
    idx_ok_255302463950:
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
    jnz if_159
    movzx RAX, BYTE[rbp-137]
; left operand
    cmp RAX, 95
    je if_159
    jne else_if_159
    if_159:
    mov BYTE[rbp-138], 1
; 设置变量okc
    jmp end_if_159
    else_if_159:
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    jne end_if_160
    if_160:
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
    jge idx_norm_ok_25530246d770
    add RBX, QWORD [rbp-72+8]
    idx_norm_ok_25530246d770:
    test RBX, RBX
    js idx_oob_25530246d950
    cmp QWORD [rbp-72+8], RBX
    jg idx_ok_25530246d950
    idx_oob_25530246d950:
    push RBX
    call _panic_index_oob
    idx_ok_25530246d950:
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
    jge idx_norm_ok_2553024740f0
    add RCX, QWORD [rbp-72+8]
    idx_norm_ok_2553024740f0:
    test RCX, RCX
    js idx_oob_2553024742d0
    cmp QWORD [rbp-72+8], RCX
    jg idx_ok_2553024742d0
    idx_oob_2553024742d0:
    push RCX
    call _panic_index_oob
    idx_ok_2553024742d0:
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
    end_if_160:
    end_if_159:
    movzx RAX, BYTE[rbp-138]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_161
    if_161:
    jmp for_33_end
    end_if_161:
    mov RAX, QWORD[rbp-128]
    mov RBX, 1
    mov QWORD[rbp-128], RAX
    add QWORD[rbp-128], RBX
; 设置变量e
    for_33_continue:


    jmp for_33; for循环
    for_33_end: ; for循环结束
    mov RAX, QWORD[rbp-128]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge end_if_162
    if_162:
    mov RAX, QWORD[rbp-128]
    test RAX, RAX
    jge idx_norm_ok_2553024750e0
    add RAX, QWORD [rbp-72+8]
    idx_norm_ok_2553024750e0:
    test RAX, RAX
    js idx_oob_2553024751d0
    cmp QWORD [rbp-72+8], RAX
    jg idx_ok_2553024751d0
    idx_oob_2553024751d0:
    push RAX
    call _panic_index_oob
    idx_ok_2553024751d0:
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
    jnz if_163
    sub rsp, 16; register args buffer
    movzx RAX, BYTE[rbp-139]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_strings_isDigit
; ||-chain leaf
    test RAX, RAX
    jnz if_163
    movzx RAX, BYTE[rbp-139]
; left operand
    cmp RAX, 95
    je if_163
    movzx RAX, BYTE[rbp-139]
; left operand
    cmp RAX, 46
    je if_163
    jne end_if_163
    if_163:
    end_if_163:
    end_if_162:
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
    mov QWORD [rsp+24], str_94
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
    je end_if_164
    and_mid_20:
    mov RDI, QWORD [rbp-163]
    mov RSI, QWORD [rbp-163+8]
    mov RDX, QWORD [rbp-163+16]
    call __string_len
    mov RAX, RAX; len/cap 结果
; left operand
    cmp RAX, 0
    jne end_if_164
    if_164:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NAME]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-171]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber
    end_if_164:
    mov DWORD[rbp-179], 0; 64bit low
    mov DWORD[rbp-175], 0; 64bit high
; 设置变量num
    mov BYTE[rbp-180], 0
; 设置变量ok
    mov RAX, QWORD[rbp-112]
; left operand
    cmp RAX, 0
    je else_if_165
    if_165:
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
    jz end_if_166
    if_166:
    mov RAX, QWORD[rbp-188]
    cvtsi2sd XMM0, RAX; int -> f64
    movq RAX, XMM0
    mov QWORD[rbp-179], RAX
; 设置变量num
    end_if_166:
    jmp end_if_165
    else_if_165:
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
    end_if_165:
    movzx RAX, BYTE[rbp-180]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_167
    if_167:
    end_if_167:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NUMBER]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-228]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber:
    add rsp, 280; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString:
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




    for_34: ; for循环开始
    mov RAX, QWORD[rbp-120]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jge for_34_end
    for_34_body:


    mov RAX, QWORD[rbp-120]
    test RAX, RAX
    jge idx_norm_ok_2553024e63c0
    add RAX, QWORD [rbp-80+8]
    idx_norm_ok_2553024e63c0:
    test RAX, RAX
    js idx_oob_2553024e64b0
    cmp QWORD [rbp-80+8], RAX
    jg idx_ok_2553024e64b0
    idx_oob_2553024e64b0:
    push RAX
    call _panic_index_oob
    idx_ok_2553024e64b0:
    mov RBX, QWORD [rbp-80]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    mov BYTE[rbp-121], al
; 设置变量c
    movzx RAX, BYTE[rbp-121]
; left operand
    cmp RAX, 10
    jne end_if_168
    if_168:
    movzx RAX, BYTE[rbp-56]
; left operand
    cmp RAX, 96
    je end_if_169
    if_169:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_95
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    end_if_169:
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
    jmp for_34_continue
    end_if_168:
    movzx RAX, BYTE[rbp-121]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    movzx RCX, BYTE[rbp-56]
; right operand
    cmp R12, RCX
    jne end_if_170
    if_170:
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_STRING]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-129]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString
    end_if_170:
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
    for_34_continue:


    jmp for_34; for循环
    for_34_end: ; for循环结束
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_95
    mov QWORD [rsp+0+8], 15
    mov QWORD [rsp+0+16], 15
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter:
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




    for_35: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jg for_35_end
    for_and_mid_5:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
; condition
    test RAX, RAX
    jz for_35_end
    for_35_body:


    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量j
    for_35_continue:


    jmp for_35; for循环
    for_35_end: ; for循环结束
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
    jg end_if_171
    if_171:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+72]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量j
    end_if_171:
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
    mov QWORD [rsp+32], str_64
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
    mov QWORD [rsp+32], str_63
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
    mov QWORD [rsp+32], str_41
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
    mov QWORD [rsp+32], str_47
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
    mov QWORD [rsp+32], str_86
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp-48]
    mov QWORD [rsp+0], RBX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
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
    mov RAX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_DELIMITER]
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    mov RAX, QWORD[rbp-120]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
    jmp switch_end_switch_2
    switch_end_switch_2:
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter:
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




    for_36: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-80]
; right operand
    cmp R12, RCX
    jge for_36_end
    for_36_body:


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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
; condition
    test RAX, RAX
    jz end_if_172
    if_172:
    mov RAX, QWORD[rbp-88]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter
    end_if_172:
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量i
    for_36_continue:


    jmp for_36; for循环
    for_36_end: ; for循环结束
    mov RAX, QWORD[rbp-80]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment:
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




    for_37: ; for循环开始
    mov RAX, QWORD[rbp-112]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge for_37_end
    for_37_body:


    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_64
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
    jz else_if_173
    if_173:
    mov RAX, QWORD[rbp-112]
    test RAX, RAX
    jge idx_norm_ok_2553025bee10
    add RAX, QWORD [rbp-96+8]
    idx_norm_ok_2553025bee10:
    test RAX, RAX
    js idx_oob_2553025bef00
    cmp QWORD [rbp-96+8], RAX
    jg idx_ok_2553025bef00
    idx_oob_2553025bef00:
    push RAX
    call _panic_index_oob
    idx_ok_2553025bef00:
    mov RBX, QWORD [rbp-96]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne end_if_174
    if_174:
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD[rbp-112]
    mov QWORD[RBX+72], RAX
; 设置变量self.pfPos
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
    end_if_174:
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
    jmp end_if_173
    else_if_173:
    mov RAX, QWORD[rbp-112]
    test RAX, RAX
    jge idx_norm_ok_2553025bfe00
    add RAX, QWORD [rbp-96+8]
    idx_norm_ok_2553025bfe00:
    test RAX, RAX
    js idx_oob_2553025c2000
    cmp QWORD [rbp-96+8], RAX
    jg idx_ok_2553025c2000
    idx_oob_2553025c2000:
    push RAX
    call _panic_index_oob
    idx_ok_2553025c2000:
    mov RBX, QWORD [rbp-96]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
; left operand
    cmp RAX, 10
    jne else_if_175
    if_175:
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
    jmp end_if_175
    else_if_175:
    mov RAX, QWORD[rbp-112]
    mov RCX, 1
    add RAX, RCX
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-104]
; right operand
    cmp R12, RCX
    jge else_if_176
    and_mid_22:
    mov RBX, QWORD[rbp-112]
    test RBX, RBX
    jge idx_norm_ok_2553025c34a0
    add RBX, QWORD [rbp-96+8]
    idx_norm_ok_2553025c34a0:
    test RBX, RBX
    js idx_oob_2553025c3590
    cmp QWORD [rbp-96+8], RBX
    jg idx_ok_2553025c3590
    idx_oob_2553025c3590:
    push RBX
    call _panic_index_oob
    idx_ok_2553025c3590:
    mov RCX, QWORD [rbp-96]
    imul RBX, 1
    add RCX, RBX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 42
    jne else_if_176
    and_mid_21:
    mov RBX, QWORD[rbp-112]
    mov RCX, 1
    add RBX, RCX
    test RBX, RBX
    jge idx_norm_ok_2553025c3c20
    add RBX, QWORD [rbp-96+8]
    idx_norm_ok_2553025c3c20:
    test RBX, RBX
    js idx_oob_2553025c3e00
    cmp QWORD [rbp-96+8], RBX
    jg idx_ok_2553025c3e00
    idx_oob_2553025c3e00:
    push RBX
    call _panic_index_oob
    idx_ok_2553025c3e00:
    mov RCX, QWORD [rbp-96]
    imul RBX, 1
    add RCX, RBX
    movzx RAX, BYTE [RCX]
; left operand
    cmp RAX, 47
    jne else_if_176
    if_176:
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
    jmp end_if_176
    else_if_176:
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
    end_if_176:
    end_if_175:
    end_if_173:
    for_37_continue:


    jmp for_37; for循环
    for_37_end: ; for循环结束
    sub rsp, 48; register args buffer
    mov RAX, QWORD [rbp-72]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-72+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-72+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov QWORD [rsp+24], str_64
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
    jz end_if_177
    if_177:
    mov RBX, QWORD[rbp+-48]
    mov RCX, QWORD[rbp-104]
    mov QWORD[RBX+72], RCX
; 设置变量self.pfPos
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
    end_if_177:
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_96
    mov QWORD [rsp+0+8], 16
    mov QWORD [rsp+0+16], 16
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_builtin_panic
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next
_home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next:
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty
; condition
    test RAX, RAX
    jz end_if_178
    if_178:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    end_if_178:
    sub rsp, 16; register args buffer
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+96]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
_home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string:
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
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NONE]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_0
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_STRING]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_1
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_KEYWORD]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_2
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_DELIMITER]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_3
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NUMBER]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_4
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_lexer_copy_NAME]
; case value
    mov R12, RAX; 保存switch目标到callee-save
    cmp RAX, RCX
    mov RAX, R12; 恢复switch目标
    je case_switch_3_5
    jmp case_switch_3_6
    case_switch_3_0:
    mov QWORD QWORD[rbp-80], str_97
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_1:
    mov QWORD QWORD[rbp-80], str_98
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_2:
    mov QWORD QWORD[rbp-80], str_99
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_3:
    mov QWORD QWORD[rbp-80], str_100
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_4:
    mov QWORD QWORD[rbp-80], str_101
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_5:
    mov QWORD QWORD[rbp-80], str_102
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    case_switch_3_6:
    mov QWORD QWORD[rbp-80], str_97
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    jmp switch_end_switch_3
    switch_end_switch_3:
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string
_home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string:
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
    push str_81
    push 1
    sub rsp, 16; register args buffer
    mov RDX, QWORD[rbp-56]
    mov QWORD [rsp+0], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-112]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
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
    push str_83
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
    call _home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string:
    add rsp, 120; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible
_home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible:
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
    jne end_if_179
    if_179:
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible
    end_if_179:
    mov QWORD[rbp-80], 0
; 设置变量replacements
    mov QWORD[rbp-88], 0
; 设置变量i




    for_38: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R12, RCX
    jge for_38_end
    for_38_body:


    mov RAX, QWORD[rbp-88]
    test RAX, RAX
    jge idx_norm_ok_2553025fae10
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_2553025fae10:
    test RAX, RAX
    js idx_oob_2553025faf00
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_2553025faf00
    idx_oob_2553025faf00:
    push RAX
    call _panic_index_oob
    idx_ok_2553025faf00:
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
    je if_180
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 13
    je if_180
    mov RAX, QWORD[rbp-96]
; left operand
    cmp RAX, 9
    je if_180
    jne end_if_180
    if_180:
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量replacements
    end_if_180:
    mov RAX, QWORD[rbp-88]
    mov RBX, 1
    mov QWORD[rbp-88], RAX
    add QWORD[rbp-88], RBX
; 设置变量i
    for_38_continue:


    jmp for_38; for循环
    for_38_end: ; for循环结束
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




    for_39: ; for循环开始
    mov RAX, QWORD[rbp-88]
; left operand
    mov R13, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-72]
; right operand
    cmp R13, RCX
    jge for_39_end
    for_39_body:


    mov RAX, QWORD[rbp-88]
    test RAX, RAX
    jge idx_norm_ok_255302602c30
    add RAX, QWORD [rbp-64+8]
    idx_norm_ok_255302602c30:
    test RAX, RAX
    js idx_oob_255302602d20
    cmp QWORD [rbp-64+8], RAX
    jg idx_ok_255302602d20
    idx_oob_255302602d20:
    push RAX
    call _panic_index_oob
    idx_ok_255302602d20:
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
    jge idx_norm_ok_2553026031d0
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_2553026031d0:
    test RAX, RAX
    js idxw_oob_2553026034a0
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_2553026034a0
    idxw_oob_2553026034a0:
    push RAX
    call _panic_index_oob
    idxw_ok_2553026034a0:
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
    jge idx_norm_ok_255302603b30
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_255302603b30:
    test RAX, RAX
    js idxw_oob_255302603e00
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_255302603e00
    idxw_oob_255302603e00:
    push RAX
    call _panic_index_oob
    idxw_ok_255302603e00:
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
    jge idx_norm_ok_255302606780
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_255302606780:
    test RAX, RAX
    js idxw_oob_255302606a50
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_255302606a50
    idxw_oob_255302606a50:
    push RAX
    call _panic_index_oob
    idxw_ok_255302606a50:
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
    jge idx_norm_ok_2553026070e0
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_2553026070e0:
    test RAX, RAX
    js idxw_oob_2553026073b0
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_2553026073b0
    idxw_oob_2553026073b0:
    push RAX
    call _panic_index_oob
    idxw_ok_2553026073b0:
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
    jge idx_norm_ok_255302607c20
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_255302607c20:
    test RAX, RAX
    js idxw_oob_255302608000
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_255302608000
    idxw_oob_255302608000:
    push RAX
    call _panic_index_oob
    idxw_ok_255302608000:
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
    jge idx_norm_ok_255302608690
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_255302608690:
    test RAX, RAX
    js idxw_oob_255302608960
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_255302608960
    idxw_oob_255302608960:
    push RAX
    call _panic_index_oob
    idxw_ok_255302608960:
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
    jge idx_norm_ok_2553026090e0
    add RAX, QWORD [rbp-128+8]
    idx_norm_ok_2553026090e0:
    test RAX, RAX
    js idxw_oob_2553026093b0
    cmp QWORD [rbp-128+8], RAX
    jg idxw_ok_2553026093b0
    idxw_oob_2553026093b0:
    push RAX
    call _panic_index_oob
    idxw_ok_2553026093b0:
    mov R9, QWORD [rbp-128]
    imul RAX, 1
    add R9, RAX
    mov R10, QWORD[rbp-88]
    test R10, R10
    jge idx_norm_ok_255302609680
    add R10, QWORD [rbp-64+8]
    idx_norm_ok_255302609680:
    test R10, R10
    js idx_oob_255302609770
    cmp QWORD [rbp-64+8], R10
    jg idx_ok_255302609770
    idx_oob_255302609770:
    push R10
    call _panic_index_oob
    idx_ok_255302609770:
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
    for_39_continue:


    jmp for_39; for循环
    for_39_end: ; for循环结束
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible
    func_end__home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible:
    add rsp, 184; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_testutil_arg1 progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_testutil_arg1
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_testutil_arg1
_home_gx_Desktop_tiny_selfhost_testutil_arg1:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 168; 分配局部变量空间(168字节, 含对齐)
    mov QWORD [rbp-136], R10; 保存返回槽地址
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 65536
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-48], RAX
; 设置变量argbuf
    sub rsp, 32; register args buffer
    sub rsp, 32; register args buffer
    mov QWORD [rsp+0], str_103
    mov QWORD [rsp+0+8], 18
    mov QWORD [rsp+0+16], 18
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_toCstring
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
    mov DWORD[rbp-52], EAX
; 设置变量fd
    mov QWORD[rbp-60], 0
; 设置变量total
    mov EAX, DWORD[rbp-52]
; left operand
    cmp RAX, 0
    jl end_if_181
    if_181:
    sub rsp, 32; register args buffer
    mov EAX, DWORD[rbp-52]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+8], RAX
; 参数1
    mov QWORD [rsp+16], 65536
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_read
    mov DWORD[rbp-64], EAX
; 设置变量n
    mov EAX, DWORD[rbp-64]
; left operand
    cmp RAX, 0
    jle end_if_182
    if_182:
    mov EAX, DWORD[rbp-64]
    movsxd RAX, EAX; sign-extend i32
    mov QWORD[rbp-60], RAX
; 设置变量total
    end_if_182:
    sub rsp, 16; register args buffer
    mov EAX, DWORD[rbp-52]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_close
    end_if_181:
    mov QWORD[rbp-72], 0
; 设置变量i




    for_40: ; for循环开始
    mov RAX, QWORD[rbp-72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-60]
; right operand
    cmp R12, RCX
    jnb for_40_end
    for_40_body:


    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-72]
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量p1
    mov RAX, QWORD[rbp-80]
    movzx RAX, BYTE [RAX]
; left operand
    cmp RAX, 0
    jne end_if_183
    if_183:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量i
    jmp for_40_end
    end_if_183:
    mov RAX, QWORD[rbp-72]
    mov RBX, 1
    mov QWORD[rbp-72], RAX
    add QWORD[rbp-72], RBX
; 设置变量i
    for_40_continue:


    jmp for_40; for循环
    for_40_end: ; for循环结束
    mov RAX, QWORD[rbp-72]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-60]
; right operand
    cmp R12, RCX
    jb end_if_184
    if_184:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_testutil_arg1
    end_if_184:
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-88], RAX
; 设置变量argStart
    mov RAX, QWORD[rbp-72]
    mov QWORD[rbp-96], RAX
; 设置变量argEnd




    for_41: ; for循环开始
    mov RAX, QWORD[rbp-96]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-60]
; right operand
    cmp R12, RCX
    jnb for_41_end
    for_41_body:


    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-96]
    mov QWORD[rbp-104], RAX
    add QWORD[rbp-104], RBX
; 设置变量p2
    mov RAX, QWORD[rbp-104]
    movzx RAX, BYTE [RAX]
; left operand
    cmp RAX, 0
    jne end_if_185
    if_185:
    jmp for_41_end
    end_if_185:
    mov RAX, QWORD[rbp-96]
    mov RBX, 1
    mov QWORD[rbp-96], RAX
    add QWORD[rbp-96], RBX
; 设置变量argEnd
    for_41_continue:


    jmp for_41; for循环
    for_41_end: ; for循环结束
    sub rsp, 32; register args buffer
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-48]
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+0], RAX
    add QWORD [rsp+0], RBX
; 参数0
    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+8], RAX
    sub QWORD [rsp+8], RBX
; 参数1
    mov RAX, QWORD[rbp-96]
    mov RBX, QWORD[rbp-88]
    mov QWORD [rsp+16], RAX
    sub QWORD [rsp+16], RBX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-160]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_clone
    mov RAX, QWORD [RBP-160]
    mov QWORD [rbp-128+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [rbp-128+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [rbp-128+16], RAX
; 设置变量path
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-48]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RAX, QWORD [rbp-128]
    mov QWORD [rbp-160+0], RAX
    mov RAX, QWORD [rbp-128+8]
    mov QWORD [rbp-160+8], RAX
    mov RAX, QWORD [rbp-128+16]
    mov QWORD [rbp-160+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-136]; 恢复返回槽地址
    mov RAX, QWORD [rbp-160]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-152]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_testutil_arg1
    func_end__home_gx_Desktop_tiny_selfhost_testutil_arg1:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile
_home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile:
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
; 设置变量cpath
    sub rsp, 48; register args buffer
    mov QWORD [rsp+0], 2
; 参数0
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+8], RAX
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
    mov QWORD[rbp-80], RAX
; 设置变量rawfd
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-72]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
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
    add RSP, 8; drop new obj
    mov QWORD [rbp-88], RBX
; 设置变量r
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, 0x43e0000000000000
; right operand
    cmp R12, RCX
    jbe end_if_186
    if_186:
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD QWORD[RBX], 0
    mov QWORD [RBX+8], 0
    mov QWORD [RBX+16], 0
; 设置变量r.Src
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+24], 0
; 设置变量r.Ok
    mov RAX, QWORD[rbp-88]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile
    end_if_186:
    mov RAX, QWORD[rbp-80]
    mov DWORD[rbp-92], EAX
; 设置变量srcfd
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 65536
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-100], RAX
; 设置变量buf
    mov QWORD[rbp-108], 0
; 设置变量pos




    for_42: ; for循环开始
    mov RAX, QWORD[rbp-108]
; left operand
    cmp RAX, 65536
    jnb for_42_end
    for_42_body:


    sub rsp, 32; register args buffer
    mov EAX, DWORD[rbp-92]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-100]
    mov RBX, QWORD[rbp-108]
    mov QWORD [rsp+8], RAX
    add QWORD [rsp+8], RBX
; 参数1
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+16], 65536
    sub QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_read
    mov DWORD[rbp-112], EAX
; 设置变量n
    mov EAX, DWORD[rbp-112]
; left operand
    cmp RAX, 0
    jg end_if_187
    if_187:
    jmp for_42_end
    end_if_187:
    mov RBX, QWORD[rbp-108]
    mov RBX, RBX
    mov EAX, DWORD[rbp-112]
    mov QWORD[rbp-108], RBX
    add QWORD[rbp-108], RAX
; 设置变量pos
    for_42_continue:


    jmp for_42; for循环
    for_42_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov EAX, DWORD[rbp-92]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_close
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-120], RAX
; 设置变量dst
    mov RAX, QWORD[rbp-108]
; left operand
    cmp RAX, 0
    jbe end_if_188
    if_188:
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-100]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memcpy
    end_if_188:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-100]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-160]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [RBX+16], RAX
; 设置变量r.Src
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+24], 1
; 设置变量r.Ok
    mov RAX, QWORD[rbp-88]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile
    func_end__home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile:
    add rsp, 168; 清理局部变量 + 对齐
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


section .text._home_gx_Desktop_tiny_selfhost_errors_newReporter progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_newReporter
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_newReporter
_home_gx_Desktop_tiny_selfhost_errors_newReporter:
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
    mov QWORD [rbp-64], RBX
; 设置变量r
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-48]
    mov QWORD[RBX], RAX
; 设置变量r.Lang
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-56]
    mov QWORD[RBX+8], RAX
; 设置变量r.Catalog
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD QWORD[RBX+24], 0
    mov QWORD [RBX+24+8], 0
    mov QWORD [RBX+24+16], 0; 空容器
; 设置变量r.Diags
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+48], 0
; 设置变量r.HasError
    mov RBX, QWORD [RBP-64]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+49], 0
; 设置变量r.HasPanic
    mov RAX, QWORD[rbp-64]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_newReporter
    func_end__home_gx_Desktop_tiny_selfhost_errors_newReporter:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_langName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_langName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_langName
_home_gx_Desktop_tiny_selfhost_errors_langName:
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
    jne end_if_189
    if_189:
    mov QWORD QWORD[rbp-80], str_104
    mov QWORD [rbp-80+8], 2
    mov QWORD [rbp-80+16], 2
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_langName
    end_if_189:
    mov QWORD QWORD[rbp-80], str_105
    mov QWORD [rbp-80+8], 2
    mov QWORD [rbp-80+16], 2
; return值存入返回槽
    mov R10, QWORD [rbp-56]; 恢复返回槽地址
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-72]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-64]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_langName
    func_end__home_gx_Desktop_tiny_selfhost_errors_langName:
    add rsp, 88; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_levelName progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_levelName
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_levelName
_home_gx_Desktop_tiny_selfhost_errors_levelName:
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
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov RAX, QWORD[rbp-56]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_ZH]
; right operand
    cmp R12, RCX
    jne end_if_190
    if_190:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_ERROR]
; right operand
    cmp R12, RCX
    jne end_if_191
    if_191:
    mov QWORD QWORD[rbp-96], str_106
    mov QWORD [rbp-96+8], 6
    mov QWORD [rbp-96+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_191:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_WARNING]
; right operand
    cmp R12, RCX
    jne end_if_192
    if_192:
    mov QWORD QWORD[rbp-96], str_107
    mov QWORD [rbp-96+8], 6
    mov QWORD [rbp-96+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_192:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_NOTE]
; right operand
    cmp R12, RCX
    jne end_if_193
    if_193:
    mov QWORD QWORD[rbp-96], str_108
    mov QWORD [rbp-96+8], 6
    mov QWORD [rbp-96+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_193:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_PANIC]
; right operand
    cmp R12, RCX
    jne end_if_194
    if_194:
    mov QWORD QWORD[rbp-96], str_109
    mov QWORD [rbp-96+8], 6
    mov QWORD [rbp-96+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_194:
    mov QWORD QWORD[rbp-96], str_110
    mov QWORD [rbp-96+8], 6
    mov QWORD [rbp-96+16], 6
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_190:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_ERROR]
; right operand
    cmp R12, RCX
    jne end_if_195
    if_195:
    mov QWORD QWORD[rbp-96], str_111
    mov QWORD [rbp-96+8], 5
    mov QWORD [rbp-96+16], 5
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_195:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_WARNING]
; right operand
    cmp R12, RCX
    jne end_if_196
    if_196:
    mov QWORD QWORD[rbp-96], str_112
    mov QWORD [rbp-96+8], 7
    mov QWORD [rbp-96+16], 7
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_196:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_NOTE]
; right operand
    cmp R12, RCX
    jne end_if_197
    if_197:
    mov QWORD QWORD[rbp-96], str_113
    mov QWORD [rbp-96+8], 4
    mov QWORD [rbp-96+16], 4
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_197:
    mov RAX, QWORD[rbp-48]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rel __global__home_gx_Desktop_tiny_selfhost_errors_PANIC]
; right operand
    cmp R12, RCX
    jne end_if_198
    if_198:
    mov QWORD QWORD[rbp-96], str_114
    mov QWORD [rbp-96+8], 5
    mov QWORD [rbp-96+16], 5
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    end_if_198:
    mov QWORD QWORD[rbp-96], str_115
    mov QWORD [rbp-96+8], 4
    mov QWORD [rbp-96+16], 4
; return值存入返回槽
    mov R10, QWORD [rbp-72]; 恢复返回槽地址
    mov RAX, QWORD [rbp-96]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-88]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-80]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_levelName
    func_end__home_gx_Desktop_tiny_selfhost_errors_levelName:
    add rsp, 104; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_readFile progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_readFile
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_readFile
_home_gx_Desktop_tiny_selfhost_errors_readFile:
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
    add RSP, 8; drop new obj
    mov QWORD [rbp-72], RBX
; 设置变量r
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD QWORD[RBX], 0
    mov QWORD [RBX+8], 0
    mov QWORD [RBX+16], 0
; 设置变量r.Text
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+24], 0
; 设置变量r.Ok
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
    mov QWORD[rbp-80], RAX
; 设置变量cpath
    sub rsp, 48; register args buffer
    mov QWORD [rsp+0], 2
; 参数0
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+8], RAX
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
    mov QWORD[rbp-88], RAX
; 设置变量rawfd
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-80]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RAX, QWORD[rbp-88]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, 0x43e0000000000000
; right operand
    cmp R12, RCX
    jbe end_if_199
    if_199:
    mov RAX, QWORD[rbp-72]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_readFile
    end_if_199:
    mov RAX, QWORD[rbp-88]
    mov DWORD[rbp-92], EAX
; 设置变量fd
    sub rsp, 16; register args buffer
    mov QWORD [rsp+0], 65536
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-100], RAX
; 设置变量buf
    mov QWORD[rbp-108], 0
; 设置变量pos




    for_43: ; for循环开始
    mov RAX, QWORD[rbp-108]
; left operand
    cmp RAX, 65536
    jnb for_43_end
    for_43_body:


    sub rsp, 32; register args buffer
    mov EAX, DWORD[rbp-92]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-100]
    mov RBX, QWORD[rbp-108]
    mov QWORD [rsp+8], RAX
    add QWORD [rsp+8], RBX
; 参数1
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+16], 65536
    sub QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_syscall_read
    mov DWORD[rbp-112], EAX
; 设置变量n
    mov EAX, DWORD[rbp-112]
; left operand
    cmp RAX, 0
    jg end_if_200
    if_200:
    jmp for_43_end
    end_if_200:
    mov RBX, QWORD[rbp-108]
    mov RBX, RBX
    mov EAX, DWORD[rbp-112]
    mov QWORD[rbp-108], RBX
    add QWORD[rbp-108], RAX
; 设置变量pos
    for_43_continue:


    jmp for_43; for循环
    for_43_end: ; for循环结束
    sub rsp, 16; register args buffer
    mov EAX, DWORD[rbp-92]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_syscall_close
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_malloc
    mov QWORD[rbp-120], RAX
; 设置变量dst
    mov RAX, QWORD[rbp-108]
; left operand
    cmp RAX, 0
    jbe end_if_201
    if_201:
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-100]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    call std_memory_memcpy
    end_if_201:
    sub rsp, 16; register args buffer
    mov RAX, QWORD[rbp-100]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    call std_memory_free
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    sub rsp, 32; register args buffer
    mov RAX, QWORD[rbp-120]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RAX, QWORD[rbp-108]
    mov QWORD [rsp+16], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    mov RDX, QWORD [rsp+16]; 装载参数2
    add rsp, 32; 释放寄存器参数 buffer
    lea R10, [rbp-160]; 大值返回槽地址
    call std_strings_view
    mov RAX, QWORD [RBP-160]
    mov QWORD [RBX+0], RAX
    mov RAX, QWORD [RBP-160+8]
    mov QWORD [RBX+8], RAX
    mov RAX, QWORD [RBP-160+16]
    mov QWORD [RBX+16], RAX
; 设置变量r.Text
    mov RBX, QWORD [RBP-72]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+24], 1
; 设置变量r.Ok
    mov RAX, QWORD[rbp-72]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_readFile
    func_end__home_gx_Desktop_tiny_selfhost_errors_readFile:
    add rsp, 168; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_loadCatalog progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_loadCatalog
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_loadCatalog
_home_gx_Desktop_tiny_selfhost_errors_loadCatalog:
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
    mov QWORD [rbp-72], RCX; 保存参数1到栈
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
    mov QWORD [rbp-80], RBX
; 设置变量cat
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD[rbp-72]
    mov QWORD[RBX], RAX
; 设置变量cat.Lang
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov QWORD QWORD[RBX+24], 0
    mov QWORD [RBX+24+8], 0
    mov QWORD [RBX+24+16], 0
; 设置变量cat.Text
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+48], 0
; 设置变量cat.Ok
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
    call _home_gx_Desktop_tiny_selfhost_errors_readFile
    mov QWORD[rbp-88], RAX
; 设置变量ft
    mov RBX, QWORD [RBP-88]
    test RBX, RBX
    je _panic_nil_deref
    movzx RAX, BYTE [RBX+24]
    cmp RAX, 0
    sete al
    movzx RAX, al
; condition
    test RAX, RAX
    jz end_if_202
    if_202:
    mov RAX, QWORD[rbp-80]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_loadCatalog
    end_if_202:
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov RCX, QWORD [RBP-88]
    test RCX, RCX
    je _panic_nil_deref
    mov RDX, RCX; copySlots base
    mov RAX, QWORD [RDX]
    mov QWORD [RBX+24+0], RAX
    mov RAX, QWORD [RDX+8]
    mov QWORD [RBX+24+8], RAX
    mov RAX, QWORD [RDX+16]
    mov QWORD [RBX+24+16], RAX
; 设置变量cat.Text
    mov RBX, QWORD [RBP-80]
    test RBX, RBX
    je _panic_nil_deref
    mov BYTE[RBX+48], 1
; 设置变量cat.Ok
    mov RAX, QWORD[rbp-80]
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_loadCatalog
    func_end__home_gx_Desktop_tiny_selfhost_errors_loadCatalog:
    add rsp, 136; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_loadLocale progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_loadLocale
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_loadLocale
_home_gx_Desktop_tiny_selfhost_errors_loadLocale:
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
    mov QWORD [rbp-72], RCX; 保存参数1到栈
    mov RAX, QWORD [rbp-64]
    mov QWORD [rbp-96+0], RAX
    mov RAX, QWORD [rbp-64+8]
    mov QWORD [rbp-96+8], RAX
    mov RAX, QWORD [rbp-64+16]
    mov QWORD [rbp-96+16], RAX
; 设置变量p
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
    jle end_if_203
    if_203:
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
    mov RBX, 1
    sub RAX, RBX
    test RAX, RAX
    jge idx_norm_ok_2553022132c0
    add RAX, QWORD [rbp-96+8]
    idx_norm_ok_2553022132c0:
    test RAX, RAX
    js idx_oob_2553022134a0
    cmp QWORD [rbp-96+8], RAX
    jg idx_ok_2553022134a0
    idx_oob_2553022134a0:
    push RAX
    call _panic_index_oob
    idx_ok_2553022134a0:
    mov RBX, QWORD [rbp-96]
    imul RAX, 1
    add RBX, RAX
    movzx RAX, BYTE [RBX]
    movzx RAX, al; zero-extend u8
    movzx RAX, al; zero-extend u8
    mov BYTE[rbp-97], al
; 设置变量last
    movzx RAX, BYTE[rbp-97]
; left operand
    cmp RAX, 47
    je end_if_204
    if_204:
    mov RAX, QWORD [rbp-96]
    push RAX
    mov RAX, QWORD [rbp-96+8]
    push RAX
    push str_62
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
    mov QWORD [rbp-96], RAX
    mov QWORD [rbp-96+8], R9
    mov QWORD [rbp-96+16], R12
; 设置变量p
    end_if_204:
    end_if_203:
    mov RBX, QWORD [rbp-96]
    push RBX
    mov RBX, QWORD [rbp-96+8]
    push RBX
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp-72]
    mov QWORD [rsp+0], RCX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_langName
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    push str_116
    push 9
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
    mov QWORD [rbp-96], RAX
    mov QWORD [rbp-96+8], R9
    mov QWORD [rbp-96+16], R12
; 设置变量p
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-96]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-96+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-96+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RCX, QWORD[rbp-72]
    mov QWORD [rsp+24], RCX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    add rsp, 32; 释放寄存器参数 buffer
    call _home_gx_Desktop_tiny_selfhost_errors_loadCatalog
; return值存入RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_loadLocale
    func_end__home_gx_Desktop_tiny_selfhost_errors_loadLocale:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_formatPos progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_formatPos
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_formatPos
_home_gx_Desktop_tiny_selfhost_errors_formatPos:
    push rbp
    mov rbp, rsp
    push RBX; 保存RBX
    push R12; 保存R12
    push R13; 保存R13
    push R14; 保存R14
    push R15; 保存R15
    sub rsp, 152; 分配局部变量空间(152字节, 含对齐)
    mov QWORD [rbp-120], R10; 保存返回槽地址
    mov QWORD [rbp-64], RDI; 保存参数0槽0到栈
    mov QWORD [rbp-56], RSI; 保存参数0槽1到栈
    mov QWORD [rbp-48], RDX; 保存参数0槽2到栈
    mov QWORD [rbp-72], RCX; 保存参数1到栈
    mov QWORD [rbp-80], R8; 保存参数2到栈
    mov QWORD [rbp-104], 0
    mov QWORD [rbp-104+8], 0
    mov QWORD [rbp-104+16], 0
; 设置变量p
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
    jle end_if_205
    if_205:
    mov RAX, QWORD [rbp-64]
    push RAX
    mov RAX, QWORD [rbp-64+8]
    push RAX
    push str_66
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
    mov QWORD [rbp-104], RAX
    mov QWORD [rbp-104+8], R9
    mov QWORD [rbp-104+16], R12
; 设置变量p
    end_if_205:
    mov RCX, QWORD [rbp-104]
    push RCX
    mov RCX, QWORD [rbp-104+8]
    push RCX
    sub rsp, 16; register args buffer
    mov RDX, QWORD[rbp-72]
    mov QWORD [rsp+0], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call std_strings_itoa
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    push str_66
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    sub rsp, 16; register args buffer
    mov RDX, QWORD[rbp-80]
    mov QWORD [rsp+0], RDX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call std_strings_itoa
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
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
; 设置变量p
    mov RAX, QWORD [rbp-104]
    mov QWORD [rbp-144+0], RAX
    mov RAX, QWORD [rbp-104+8]
    mov QWORD [rbp-144+8], RAX
    mov RAX, QWORD [rbp-104+16]
    mov QWORD [rbp-144+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-120]; 恢复返回槽地址
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-136]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_formatPos
    func_end__home_gx_Desktop_tiny_selfhost_errors_formatPos:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_render progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_render
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_render
_home_gx_Desktop_tiny_selfhost_errors_render:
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
    mov QWORD [rbp-56], RSI; 保存参数1到栈
    mov QWORD [rbp-80], 0
    mov QWORD [rbp-80+8], 0
    mov QWORD [rbp-80+16], 0
; 设置变量out
    sub rsp, 48; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+48]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [RBX+48+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [RBX+48+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+72]
    mov QWORD [rsp+24], RAX
; 参数1
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+80]
    mov QWORD [rsp+32], RAX
; 参数2
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    mov RCX, QWORD [rsp+24]; 装载参数1
    mov R8, QWORD [rsp+32]; 装载参数2
    add rsp, 48; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_formatPos
    mov RAX, QWORD [RBP-144]
    mov QWORD [rbp-104+0], RAX
    mov RAX, QWORD [RBP-144+8]
    mov QWORD [rbp-104+8], RAX
    mov RAX, QWORD [RBP-144+16]
    mov QWORD [rbp-104+16], RAX
; 设置变量p
    sub rsp, 32; register args buffer
    mov RAX, QWORD [rbp-104]
    mov QWORD [rsp+0+0], RAX
    mov RAX, QWORD [rbp-104+8]
    mov QWORD [rsp+0+8], RAX
    mov RAX, QWORD [rbp-104+16]
    mov QWORD [rsp+0+16], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数0
    mov RDX, QWORD [rsp+16]; 装载参数0
    add rsp, 32; 释放寄存器参数 buffer
    call std_strings_len
; left operand
    cmp RAX, 0
    jle end_if_206
    if_206:
    mov RAX, QWORD [rbp-104]
    push RAX
    mov RAX, QWORD [rbp-104+8]
    push RAX
    push str_38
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
    mov QWORD [rbp-80], RAX
    mov QWORD [rbp-80+8], R9
    mov QWORD [rbp-80+16], R12
; 设置变量out
    end_if_206:
    mov RAX, QWORD [rbp-80]
    push RAX
    mov RAX, QWORD [rbp-80+8]
    push RAX
    sub rsp, 16; register args buffer
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD[rbp-56]
    mov QWORD [rsp+8], RBX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_levelName
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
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
; 设置变量out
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
    jle end_if_207
    if_207:
    mov RCX, QWORD [rbp-80]
    push RCX
    mov RCX, QWORD [rbp-80+8]
    push RCX
    push str_81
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    mov RCX, QWORD [RBP-48]
    test RCX, RCX
    je _panic_nil_deref
    mov RBX, QWORD [RCX+24]
    push RBX
    mov RBX, QWORD [RCX+24+8]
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    push str_83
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
    mov QWORD [rbp-80], RAX
    mov QWORD [rbp-80+8], R9
    mov QWORD [rbp-80+16], R12
; 设置变量out
    end_if_207:
    mov RBX, QWORD [rbp-80]
    push RBX
    mov RBX, QWORD [rbp-80+8]
    push RBX
    push str_117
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    mov RBX, QWORD [RBP-48]
    test RBX, RBX
    je _panic_nil_deref
    mov RAX, QWORD [RBX+96]
    push RAX
    mov RAX, QWORD [RBX+96+8]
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
; 设置变量out
    mov RCX, QWORD [rbp-80]
    push RCX
    mov RCX, QWORD [rbp-80+8]
    push RCX
    push str_118
    push 9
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
    sub rsp, 16; register args buffer
    mov RCX, QWORD [RBP-48]
    test RCX, RCX
    je _panic_nil_deref
    mov RAX, QWORD [RCX+88]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RDI, QWORD [rsp+0]; 装载参数0
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-144]; 大值返回槽地址
    call std_strings_itoa
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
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
    mov QWORD [RBP-144], RAX
    mov QWORD [RBP-144+8], R9
    mov QWORD [RBP-144+16], R12
    push QWORD [RBP-144]
    push QWORD [RBP-144+8]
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
    mov QWORD [rbp-80], RAX
    mov QWORD [rbp-80+8], R9
    mov QWORD [rbp-80+16], R12
; 设置变量out
    mov RAX, QWORD [rbp-80]
    mov QWORD [rbp-144+0], RAX
    mov RAX, QWORD [rbp-80+8]
    mov QWORD [rbp-144+8], RAX
    mov RAX, QWORD [rbp-80+16]
    mov QWORD [rbp-144+16], RAX
; return值存入返回槽
    mov R10, QWORD [rbp-120]; 恢复返回槽地址
    mov RAX, QWORD [rbp-144]
    mov QWORD [R10], RAX
    mov RAX, QWORD [rbp-136]
    mov QWORD [R10+8], RAX
    mov RAX, QWORD [rbp-128]
    mov QWORD [R10+16], RAX
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_render
    func_end__home_gx_Desktop_tiny_selfhost_errors_render:
    add rsp, 152; 清理局部变量 + 对齐
    pop R15; 恢复R15
    pop R14; 恢复R14
    pop R13; 恢复R13
    pop R12; 恢复R12
    pop RBX; 恢复RBX
    leave; 恢复栈帧
    ret

; ======函数完毕=======


section .text._home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll progbits alloc exec nowrite align=16
global _home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll
; ==============================
; Function: _home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll
_home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll:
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
    mov QWORD [rbp-72], 0
    mov QWORD [rbp-72+8], 0
    mov QWORD [rbp-72+16], 0
; 设置变量out
    mov QWORD[rbp-80], 0
; 设置变量i
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX+24+8]
    mov QWORD[rbp-88], RAX
; 设置变量n




    for_44: ; for循环开始
    mov RAX, QWORD[rbp-80]
; left operand
    mov R12, RAX; 保存左操作数到callee-save
    mov RCX, QWORD[rbp-88]
; right operand
    cmp R12, RCX
    jge for_44_end
    for_44_body:


    mov RAX, QWORD[rbp-80]
; left operand
    cmp RAX, 0
    jle end_if_208
    if_208:
    mov RAX, QWORD [rbp-72]
    push RAX
    mov RAX, QWORD [rbp-72+8]
    push RAX
    push str_5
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
    mov QWORD [rbp-72], RAX
    mov QWORD [rbp-72+8], R9
    mov QWORD [rbp-72+16], R12
; 设置变量out
    end_if_208:
    mov RAX, QWORD [rbp-72]
    push RAX
    mov RAX, QWORD [rbp-72+8]
    push RAX
    sub rsp, 16; register args buffer
    mov RCX, QWORD[rbp-80]
    mov RBX, QWORD[rbp+-48]
    test RCX, RCX
    jge idx_norm_ok_2553023b32c0
    add RCX, QWORD [RBX+24+8]
    idx_norm_ok_2553023b32c0:
    test RCX, RCX
    js idx_oob_2553023b33b0
    cmp QWORD [RBX+24+8], RCX
    jg idx_ok_2553023b33b0
    idx_oob_2553023b33b0:
    push RCX
    call _panic_index_oob
    idx_ok_2553023b33b0:
    mov RDX, QWORD[rbp+-48]
    mov RBX, QWORD [RDX+24]
    imul RCX, 8
    add RBX, RCX
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+0], RAX
; 参数0
    mov RBX, QWORD[rbp+-48]
    mov RAX, QWORD [RBX]
    mov QWORD [rsp+8], RAX
; 参数1
    mov RDI, QWORD [rsp+0]; 装载参数0
    mov RSI, QWORD [rsp+8]; 装载参数1
    add rsp, 16; 释放寄存器参数 buffer
    lea R10, [rbp-128]; 大值返回槽地址
    call _home_gx_Desktop_tiny_selfhost_errors_render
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
    mov QWORD [rbp-72], RAX
    mov QWORD [rbp-72+8], R9
    mov QWORD [rbp-72+16], R12
; 设置变量out
    mov RAX, QWORD[rbp-80]
    mov RBX, 1
    mov QWORD[rbp-80], RAX
    add QWORD[rbp-80], RBX
; 设置变量i
    for_44_continue:


    jmp for_44; for循环
    for_44_end: ; for循环结束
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
    jmp func_end__home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll
    func_end__home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll:
    add rsp, 136; 清理局部变量 + 对齐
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
    str_84 db `^`, 0
    str_84_len equ $ - str_84
    str_2 db `LEXER_SELFTEST|READ_FAIL|`, 0
    str_2_len equ $ - str_2
    str_50 db `*`, 0
    str_50_len equ $ - str_50
    str_51 db `*=`, 0
    str_51_len equ $ - str_51
    str_70 db `<<`, 0
    str_70_len equ $ - str_70
    str_118 db ` (offset `, 0
    str_118_len equ $ - str_118
    str_4 db `panic: `, 0
    str_4_len equ $ - str_4
    str_24 db `let`, 0
    str_24_len equ $ - str_24
    str_52 db `+`, 0
    str_52_len equ $ - str_52
    str_109 db `致命`, 0
    str_109_len equ $ - str_109
    str_62 db `/`, 0
    str_62_len equ $ - str_62
    str_74 db `==`, 0
    str_74_len equ $ - str_74
    str_78 db `>>=`, 0
    str_78_len equ $ - str_78
    str_25 db `nil`, 0
    str_25_len equ $ - str_25
    str_79 db `?`, 0
    str_79_len equ $ - str_79
    str_64 db `//`, 0
    str_64_len equ $ - str_64
    str_113 db `note`, 0
    str_113_len equ $ - str_113
    str_116 db `.messages`, 0
    str_116_len equ $ - str_116
    str_16 db `fallthrough`, 0
    str_16_len equ $ - str_16
    str_37 db `\r`, 0
    str_37_len equ $ - str_37
    str_66 db `:`, 0
    str_66_len equ $ - str_66
    str_72 db `<=`, 0
    str_72_len equ $ - str_72
    str_110 db `诊断`, 0
    str_110_len equ $ - str_110
    str_12 db `defer`, 0
    str_12_len equ $ - str_12
    str_38 db ` `, 0
    str_38_len equ $ - str_38
    str_40 db `!=`, 0
    str_40_len equ $ - str_40
    str_98 db `STRING`, 0
    str_98_len equ $ - str_98
    str_102 db `NAME`, 0
    str_102_len equ $ - str_102
    str_1 db `LEXER_SELFTEST|USAGE: 需要一个源文件参数，例如 ./main selfhost/lexer/testdata/sample.cute`, 0
    str_1_len equ $ - str_1
    str_30 db `switch`, 0
    str_30_len equ $ - str_30
    str_49 db `)`, 0
    str_49_len equ $ - str_49
    str_94 db `_`, 0
    str_94_len equ $ - str_94
    str_3 db `selfhost/errors/locales`, 0
    str_3_len equ $ - str_3
    str_89 db `|=`, 0
    str_89_len equ $ - str_89
    str_20 db `for`, 0
    str_20_len equ $ - str_20
    str_61 db `...`, 0
    str_61_len equ $ - str_61
    str_67 db `:=`, 0
    str_67_len equ $ - str_67
    str_103 db `/proc/self/cmdline`, 0
    str_103_len equ $ - str_103
    str_107 db `警告`, 0
    str_107_len equ $ - str_107
    str_108 db `提示`, 0
    str_108_len equ $ - str_108
    str_117 db `: `, 0
    str_117_len equ $ - str_117
    str_32 db `try`, 0
    str_32_len equ $ - str_32
    str_43 db `%=`, 0
    str_43_len equ $ - str_43
    str_86 db `\``, 0
    str_86_len equ $ - str_86
    str_8 db `case`, 0
    str_8_len equ $ - str_8
    str_11 db `default`, 0
    str_11_len equ $ - str_11
    str_35 db `while`, 0
    str_35_len equ $ - str_35
    str_65 db `/=`, 0
    str_65_len equ $ - str_65
    str_33 db `type`, 0
    str_33_len equ $ - str_33
    str_53 db `++`, 0
    str_53_len equ $ - str_53
    str_88 db `|`, 0
    str_88_len equ $ - str_88
    str_95 db `unclosed string`, 0
    str_95_len equ $ - str_95
    str_99 db `KEYWORD`, 0
    str_99_len equ $ - str_99
    str_75 db `>`, 0
    str_75_len equ $ - str_75
    str_15 db `except`, 0
    str_15_len equ $ - str_15
    str_48 db `(`, 0
    str_48_len equ $ - str_48
    str_27 db `ret`, 0
    str_27_len equ $ - str_27
    str_10 db `continue`, 0
    str_10_len equ $ - str_10
    str_13 db `else`, 0
    str_13_len equ $ - str_13
    str_29 db `struct`, 0
    str_29_len equ $ - str_29
    str_34 db `var`, 0
    str_34_len equ $ - str_34
    str_91 db `}`, 0
    str_91_len equ $ - str_91
    str_44 db `&`, 0
    str_44_len equ $ - str_44
    str_80 db `@`, 0
    str_80_len equ $ - str_80
    str_85 db `^=`, 0
    str_85_len equ $ - str_85
    str_87 db `{`, 0
    str_87_len equ $ - str_87
    str_104 db `zh`, 0
    str_104_len equ $ - str_104
    str_96 db `unclosed comment`, 0
    str_96_len equ $ - str_96
    str_97 db `NONE`, 0
    str_97_len equ $ - str_97
    str_111 db `error`, 0
    str_111_len equ $ - str_111
    str_101 db `NUMBER`, 0
    str_101_len equ $ - str_101
    str_23 db `interface`, 0
    str_23_len equ $ - str_23
    str_42 db `%`, 0
    str_42_len equ $ - str_42
    str_58 db `-=`, 0
    str_58_len equ $ - str_58
    str_60 db `.`, 0
    str_60_len equ $ - str_60
    str_63 db `/*`, 0
    str_63_len equ $ - str_63
    str_81 db `[`, 0
    str_81_len equ $ - str_81
    str_100 db `DELIMITER`, 0
    str_100_len equ $ - str_100
    str_17 db `false`, 0
    str_17_len equ $ - str_17
    str_19 db `fn`, 0
    str_19_len equ $ - str_19
    str_55 db `,`, 0
    str_55_len equ $ - str_55
    str_68 db `;`, 0
    str_68_len equ $ - str_68
    str_115 db `diag`, 0
    str_115_len equ $ - str_115
    str_5 db `\n`, 0
    str_5_len equ $ - str_5
    str_18 db `finally`, 0
    str_18_len equ $ - str_18
    str_41 db `\"`, 0
    str_41_len equ $ - str_41
    str_73 db `=`, 0
    str_73_len equ $ - str_73
    str_93 db `size must > 0`, 0
    str_93_len equ $ - str_93
    str_114 db `panic`, 0
    str_114_len equ $ - str_114
    str_6 db `break`, 0
    str_6_len equ $ - str_6
    str_77 db `>>`, 0
    str_77_len equ $ - str_77
    str_26 db `range`, 0
    str_26_len equ $ - str_26
    str_56 db `-`, 0
    str_56_len equ $ - str_56
    str_69 db `<`, 0
    str_69_len equ $ - str_69
    str_82 db `\\`, 0
    str_82_len equ $ - str_82
    str_105 db `en`, 0
    str_105_len equ $ - str_105
    str_14 db `enum`, 0
    str_14_len equ $ - str_14
    str_92 db `~`, 0
    str_92_len equ $ - str_92
    str_112 db `warning`, 0
    str_112_len equ $ - str_112
    str_28 db `return`, 0
    str_28_len equ $ - str_28
    str_47 db `'`, 0
    str_47_len equ $ - str_47
    str_22 db `import`, 0
    str_22_len equ $ - str_22
    str_36 db `\t`, 0
    str_36_len equ $ - str_36
    str_54 db `+=`, 0
    str_54_len equ $ - str_54
    str_21 db `if`, 0
    str_21_len equ $ - str_21
    str_59 db `->`, 0
    str_59_len equ $ - str_59
    str_71 db `<<=`, 0
    str_71_len equ $ - str_71
    str_90 db `||`, 0
    str_90_len equ $ - str_90
    str_7 db `build`, 0
    str_7_len equ $ - str_7
    str_39 db `!`, 0
    str_39_len equ $ - str_39
    str_45 db `&&`, 0
    str_45_len equ $ - str_45
    str_46 db `&=`, 0
    str_46_len equ $ - str_46
    str_76 db `>=`, 0
    str_76_len equ $ - str_76
    str_83 db `]`, 0
    str_83_len equ $ - str_83
    str_106 db `错误`, 0
    str_106_len equ $ - str_106
    str_9 db `const`, 0
    str_9_len equ $ - str_9
    str_31 db `true`, 0
    str_31_len equ $ - str_31
    str_57 db `--`, 0
    str_57_len equ $ - str_57
section .data._dbg_syms progbits alloc
align 8
_dbg_syms:
    dq main
    dq _dbg_sym_0
    dq std_memory_initFreeHeads
    dq _dbg_sym_1
    dq std_memory_blkSizeOfTiny
    dq _dbg_sym_2
    dq std_memory_blkSizeOfSmall
    dq _dbg_sym_3
    dq std_memory_blkSizeOfMiddle
    dq _dbg_sym_4
    dq std_memory_blkSizeOf
    dq _dbg_sym_5
    dq std_memory_slotOfTiny
    dq _dbg_sym_6
    dq std_memory_slotOfSmall
    dq _dbg_sym_7
    dq std_memory_slotOfMiddle
    dq _dbg_sym_8
    dq std_memory_slotOf
    dq _dbg_sym_9
    dq std_memory_headOf
    dq _dbg_sym_10
    dq std_memory_setHead
    dq _dbg_sym_11
    dq std_memory_freeListClassOf
    dq _dbg_sym_12
    dq std_memory_insertFreeList
    dq _dbg_sym_13
    dq std_memory_removeFreeList
    dq _dbg_sym_14
    dq std_memory_commit
    dq _dbg_sym_15
    dq std_memory_coalesce
    dq _dbg_sym_16
    dq std_memory_malloc
    dq _dbg_sym_17
    dq std_memory_freeAt
    dq _dbg_sym_18
    dq std_memory_free
    dq _dbg_sym_19
    dq std_memory_memcpy
    dq _dbg_sym_20
    dq std_memory_hdrSizeRaw
    dq _dbg_sym_21
    dq std_memory_hdrSetSizeRaw
    dq _dbg_sym_22
    dq std_memory_hdrSetFooter
    dq _dbg_sym_23
    dq std_memory_rcLoad
    dq _dbg_sym_24
    dq std_memory_rcStore
    dq _dbg_sym_25
    dq std_memory_flagLoad
    dq _dbg_sym_26
    dq std_memory_freeNext
    dq _dbg_sym_27
    dq std_memory_freeSetNext
    dq _dbg_sym_28
    dq std_memory_freePrev
    dq _dbg_sym_29
    dq std_memory_freeSetPrev
    dq _dbg_sym_30
    dq std_memory_freeRC
    dq _dbg_sym_31
    dq std_memory_rcDec
    dq _dbg_sym_32
    dq std_memory_initLeakTracker
    dq _dbg_sym_33
    dq std_memory_initAllLeakTracker
    dq _dbg_sym_34
    dq std_memory_leakLoad
    dq _dbg_sym_35
    dq std_memory_leakStore
    dq _dbg_sym_36
    dq std_memory_leakSizeLoad
    dq _dbg_sym_37
    dq std_memory_leakSizeStore
    dq _dbg_sym_38
    dq std_memory_trackFree
    dq _dbg_sym_39
    dq std_memory_trackAllocAll
    dq _dbg_sym_40
    dq std_memory_trackFreeAll
    dq _dbg_sym_41
    dq std_memory_isTrackedAll
    dq _dbg_sym_42
    dq std_strings_compare
    dq _dbg_sym_43
    dq std_strings_itoa
    dq _dbg_sym_44
    dq std_strings_clone
    dq _dbg_sym_45
    dq std_strings_replaceAll
    dq _dbg_sym_46
    dq std_strings_parseUint
    dq _dbg_sym_47
    dq std_strings_digitToF64
    dq _dbg_sym_48
    dq std_strings_parseFloat
    dq _dbg_sym_49
    dq std_strings_isDigitByte
    dq _dbg_sym_50
    dq std_strings_isDigit
    dq _dbg_sym_51
    dq std_strings_isAlpha
    dq _dbg_sym_52
    dq std_strings_isIntDigit
    dq _dbg_sym_53
    dq std_strings_len
    dq _dbg_sym_54
    dq std_strings_cap
    dq _dbg_sym_55
    dq std_strings_eq
    dq _dbg_sym_56
    dq std_strings_toCstring
    dq _dbg_sym_57
    dq std_strings_toU64
    dq _dbg_sym_58
    dq std_strings_toString
    dq _dbg_sym_59
    dq std_strings_notFound
    dq _dbg_sym_60
    dq std_strings_view
    dq _dbg_sym_61
    dq std_strings_indexFrom
    dq _dbg_sym_62
    dq std_debug_writeStderr
    dq _dbg_sym_63
    dq std_debug_printStack
    dq _dbg_sym_64
    dq std_debug_panic
    dq _dbg_sym_65
    dq std_builtin_panic
    dq _dbg_sym_66
    dq std_console_print
    dq _dbg_sym_67
    dq std_console_println
    dq _dbg_sym_68
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_kwTable
    dq _dbg_sym_69
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_delimTable
    dq _dbg_sym_70
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_isKeyword
    dq _dbg_sym_71
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_isDelimiter
    dq _dbg_sym_72
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_newRingBuffer
    dq _dbg_sym_73
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isFull
    dq _dbg_sym_74
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_isEmpty
    dq _dbg_sym_75
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_write
    dq _dbg_sym_76
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_RingBuffer_read
    dq _dbg_sym_77
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_newLexer
    dq _dbg_sym_78
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_numberBase
    dq _dbg_sym_79
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_prefetch
    dq _dbg_sym_80
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleNumber
    dq _dbg_sym_81
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleString
    dq _dbg_sym_82
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleDelimiter
    dq _dbg_sym_83
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_findDelimiter
    dq _dbg_sym_84
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_handleComment
    dq _dbg_sym_85
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Lexer_next
    dq _dbg_sym_86
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_TokenType_string
    dq _dbg_sym_87
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_Token_string
    dq _dbg_sym_88
    dq _home_gx_Desktop_tiny_selfhost_lexer_copy_renderVisible
    dq _dbg_sym_89
    dq _home_gx_Desktop_tiny_selfhost_testutil_arg1
    dq _dbg_sym_90
    dq _home_gx_Desktop_tiny_selfhost_testutil_loadSourceFile
    dq _dbg_sym_91
    dq std_syscall_syscall
    dq _dbg_sym_92
    dq std_syscall_syscall64
    dq _dbg_sym_93
    dq std_syscall_exit
    dq _dbg_sym_94
    dq std_syscall_brk
    dq _dbg_sym_95
    dq std_syscall_write
    dq _dbg_sym_96
    dq std_syscall_read
    dq _dbg_sym_97
    dq std_syscall_open
    dq _dbg_sym_98
    dq std_syscall_close
    dq _dbg_sym_99
    dq _home_gx_Desktop_tiny_selfhost_errors_newReporter
    dq _dbg_sym_100
    dq _home_gx_Desktop_tiny_selfhost_errors_langName
    dq _dbg_sym_101
    dq _home_gx_Desktop_tiny_selfhost_errors_levelName
    dq _dbg_sym_102
    dq _home_gx_Desktop_tiny_selfhost_errors_readFile
    dq _dbg_sym_103
    dq _home_gx_Desktop_tiny_selfhost_errors_loadCatalog
    dq _dbg_sym_104
    dq _home_gx_Desktop_tiny_selfhost_errors_loadLocale
    dq _dbg_sym_105
    dq _home_gx_Desktop_tiny_selfhost_errors_formatPos
    dq _dbg_sym_106
    dq _home_gx_Desktop_tiny_selfhost_errors_render
    dq _dbg_sym_107
    dq _home_gx_Desktop_tiny_selfhost_errors_Reporter_formatAll
    dq _dbg_sym_108
    dq 0
_dbg_sym_0 db `main`, 0
_dbg_sym_1 db `/home/gx/Desktop/______/tiny/pkg/memory.initFreeHeads`, 0
_dbg_sym_2 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOfTiny`, 0
_dbg_sym_3 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOfSmall`, 0
_dbg_sym_4 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOfMiddle`, 0
_dbg_sym_5 db `/home/gx/Desktop/______/tiny/pkg/memory.blkSizeOf`, 0
_dbg_sym_6 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOfTiny`, 0
_dbg_sym_7 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOfSmall`, 0
_dbg_sym_8 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOfMiddle`, 0
_dbg_sym_9 db `/home/gx/Desktop/______/tiny/pkg/memory.slotOf`, 0
_dbg_sym_10 db `/home/gx/Desktop/______/tiny/pkg/memory.headOf`, 0
_dbg_sym_11 db `/home/gx/Desktop/______/tiny/pkg/memory.setHead`, 0
_dbg_sym_12 db `/home/gx/Desktop/______/tiny/pkg/memory.freeListClassOf`, 0
_dbg_sym_13 db `/home/gx/Desktop/______/tiny/pkg/memory.insertFreeList`, 0
_dbg_sym_14 db `/home/gx/Desktop/______/tiny/pkg/memory.removeFreeList`, 0
_dbg_sym_15 db `/home/gx/Desktop/______/tiny/pkg/memory.commit`, 0
_dbg_sym_16 db `/home/gx/Desktop/______/tiny/pkg/memory.coalesce`, 0
_dbg_sym_17 db `/home/gx/Desktop/______/tiny/pkg/memory.malloc`, 0
_dbg_sym_18 db `/home/gx/Desktop/______/tiny/pkg/memory.freeAt`, 0
_dbg_sym_19 db `/home/gx/Desktop/______/tiny/pkg/memory.free`, 0
_dbg_sym_20 db `/home/gx/Desktop/______/tiny/pkg/memory.memcpy`, 0
_dbg_sym_21 db `/home/gx/Desktop/______/tiny/pkg/memory.hdrSizeRaw`, 0
_dbg_sym_22 db `/home/gx/Desktop/______/tiny/pkg/memory.hdrSetSizeRaw`, 0
_dbg_sym_23 db `/home/gx/Desktop/______/tiny/pkg/memory.hdrSetFooter`, 0
_dbg_sym_24 db `/home/gx/Desktop/______/tiny/pkg/memory.rcLoad`, 0
_dbg_sym_25 db `/home/gx/Desktop/______/tiny/pkg/memory.rcStore`, 0
_dbg_sym_26 db `/home/gx/Desktop/______/tiny/pkg/memory.flagLoad`, 0
_dbg_sym_27 db `/home/gx/Desktop/______/tiny/pkg/memory.freeNext`, 0
_dbg_sym_28 db `/home/gx/Desktop/______/tiny/pkg/memory.freeSetNext`, 0
_dbg_sym_29 db `/home/gx/Desktop/______/tiny/pkg/memory.freePrev`, 0
_dbg_sym_30 db `/home/gx/Desktop/______/tiny/pkg/memory.freeSetPrev`, 0
_dbg_sym_31 db `/home/gx/Desktop/______/tiny/pkg/memory.freeRC`, 0
_dbg_sym_32 db `/home/gx/Desktop/______/tiny/pkg/memory.rcDec`, 0
_dbg_sym_33 db `/home/gx/Desktop/______/tiny/pkg/memory.initLeakTracker`, 0
_dbg_sym_34 db `/home/gx/Desktop/______/tiny/pkg/memory.initAllLeakTracker`, 0
_dbg_sym_35 db `/home/gx/Desktop/______/tiny/pkg/memory.leakLoad`, 0
_dbg_sym_36 db `/home/gx/Desktop/______/tiny/pkg/memory.leakStore`, 0
_dbg_sym_37 db `/home/gx/Desktop/______/tiny/pkg/memory.leakSizeLoad`, 0
_dbg_sym_38 db `/home/gx/Desktop/______/tiny/pkg/memory.leakSizeStore`, 0
_dbg_sym_39 db `/home/gx/Desktop/______/tiny/pkg/memory.trackFree`, 0
_dbg_sym_40 db `/home/gx/Desktop/______/tiny/pkg/memory.trackAllocAll`, 0
_dbg_sym_41 db `/home/gx/Desktop/______/tiny/pkg/memory.trackFreeAll`, 0
_dbg_sym_42 db `/home/gx/Desktop/______/tiny/pkg/memory.isTrackedAll`, 0
_dbg_sym_43 db `/home/gx/Desktop/______/tiny/pkg/strings.compare`, 0
_dbg_sym_44 db `/home/gx/Desktop/______/tiny/pkg/strings.itoa`, 0
_dbg_sym_45 db `/home/gx/Desktop/______/tiny/pkg/strings.clone`, 0
_dbg_sym_46 db `/home/gx/Desktop/______/tiny/pkg/strings.replaceAll`, 0
_dbg_sym_47 db `/home/gx/Desktop/______/tiny/pkg/strings.parseUint`, 0
_dbg_sym_48 db `/home/gx/Desktop/______/tiny/pkg/strings.digitToF64`, 0
_dbg_sym_49 db `/home/gx/Desktop/______/tiny/pkg/strings.parseFloat`, 0
_dbg_sym_50 db `/home/gx/Desktop/______/tiny/pkg/strings.isDigitByte`, 0
_dbg_sym_51 db `/home/gx/Desktop/______/tiny/pkg/strings.isDigit`, 0
_dbg_sym_52 db `/home/gx/Desktop/______/tiny/pkg/strings.isAlpha`, 0
_dbg_sym_53 db `/home/gx/Desktop/______/tiny/pkg/strings.isIntDigit`, 0
_dbg_sym_54 db `/home/gx/Desktop/______/tiny/pkg/strings.len`, 0
_dbg_sym_55 db `/home/gx/Desktop/______/tiny/pkg/strings.cap`, 0
_dbg_sym_56 db `/home/gx/Desktop/______/tiny/pkg/strings.eq`, 0
_dbg_sym_57 db `/home/gx/Desktop/______/tiny/pkg/strings.toCstring`, 0
_dbg_sym_58 db `/home/gx/Desktop/______/tiny/pkg/strings.toU64`, 0
_dbg_sym_59 db `/home/gx/Desktop/______/tiny/pkg/strings.toString`, 0
_dbg_sym_60 db `/home/gx/Desktop/______/tiny/pkg/strings.notFound`, 0
_dbg_sym_61 db `/home/gx/Desktop/______/tiny/pkg/strings.view`, 0
_dbg_sym_62 db `/home/gx/Desktop/______/tiny/pkg/strings.indexFrom`, 0
_dbg_sym_63 db `/home/gx/Desktop/______/tiny/pkg/debug.writeStderr`, 0
_dbg_sym_64 db `/home/gx/Desktop/______/tiny/pkg/debug.printStack`, 0
_dbg_sym_65 db `/home/gx/Desktop/______/tiny/pkg/debug.panic`, 0
_dbg_sym_66 db `/home/gx/Desktop/______/tiny/pkg/builtin.panic`, 0
_dbg_sym_67 db `/home/gx/Desktop/______/tiny/pkg/console.print`, 0
_dbg_sym_68 db `/home/gx/Desktop/______/tiny/pkg/console.println`, 0
_dbg_sym_69 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.kwTable`, 0
_dbg_sym_70 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.delimTable`, 0
_dbg_sym_71 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.isKeyword`, 0
_dbg_sym_72 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.isDelimiter`, 0
_dbg_sym_73 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.newRingBuffer`, 0
_dbg_sym_74 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.RingBuffer.isFull`, 0
_dbg_sym_75 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.RingBuffer.isEmpty`, 0
_dbg_sym_76 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.RingBuffer.write`, 0
_dbg_sym_77 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.RingBuffer.read`, 0
_dbg_sym_78 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.newLexer`, 0
_dbg_sym_79 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.numberBase`, 0
_dbg_sym_80 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.prefetch`, 0
_dbg_sym_81 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.handleNumber`, 0
_dbg_sym_82 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.handleString`, 0
_dbg_sym_83 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.handleDelimiter`, 0
_dbg_sym_84 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.findDelimiter`, 0
_dbg_sym_85 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.handleComment`, 0
_dbg_sym_86 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Lexer.next`, 0
_dbg_sym_87 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.TokenType.string`, 0
_dbg_sym_88 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.Token.string`, 0
_dbg_sym_89 db `/home/gx/Desktop/______/tiny/selfhost/lexer_copy.renderVisible`, 0
_dbg_sym_90 db `/home/gx/Desktop/______/tiny/selfhost/testutil.arg1`, 0
_dbg_sym_91 db `/home/gx/Desktop/______/tiny/selfhost/testutil.loadSourceFile`, 0
_dbg_sym_92 db `/home/gx/Desktop/______/tiny/pkg/syscall.syscall`, 0
_dbg_sym_93 db `/home/gx/Desktop/______/tiny/pkg/syscall.syscall64`, 0
_dbg_sym_94 db `/home/gx/Desktop/______/tiny/pkg/syscall.exit`, 0
_dbg_sym_95 db `/home/gx/Desktop/______/tiny/pkg/syscall.brk`, 0
_dbg_sym_96 db `/home/gx/Desktop/______/tiny/pkg/syscall.write`, 0
_dbg_sym_97 db `/home/gx/Desktop/______/tiny/pkg/syscall.read`, 0
_dbg_sym_98 db `/home/gx/Desktop/______/tiny/pkg/syscall.open`, 0
_dbg_sym_99 db `/home/gx/Desktop/______/tiny/pkg/syscall.close`, 0
_dbg_sym_100 db `/home/gx/Desktop/______/tiny/selfhost/errors.newReporter`, 0
_dbg_sym_101 db `/home/gx/Desktop/______/tiny/selfhost/errors.langName`, 0
_dbg_sym_102 db `/home/gx/Desktop/______/tiny/selfhost/errors.levelName`, 0
_dbg_sym_103 db `/home/gx/Desktop/______/tiny/selfhost/errors.readFile`, 0
_dbg_sym_104 db `/home/gx/Desktop/______/tiny/selfhost/errors.loadCatalog`, 0
_dbg_sym_105 db `/home/gx/Desktop/______/tiny/selfhost/errors.loadLocale`, 0
_dbg_sym_106 db `/home/gx/Desktop/______/tiny/selfhost/errors.formatPos`, 0
_dbg_sym_107 db `/home/gx/Desktop/______/tiny/selfhost/errors.render`, 0
_dbg_sym_108 db `/home/gx/Desktop/______/tiny/selfhost/errors.Reporter.formatAll`, 0
