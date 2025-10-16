section .data
    result dd 0          ; 存储结果的变量

section .text
    global _start

_start:
    ; 使用几个通用寄存器进行加法运算
    mov eax, 10         ; 将10放入EAX寄存器
    mov ebx, 20         ; 将20放入EBX寄存器
    mov ecx, 30         ; 将30放入ECX寄存器
    mov edx, 40         ; 将40放入EDX寄存器
    
    ; 计算寄存器的总和
    add eax, ebx        ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx        ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx        ; EAX = EAX + EDX = 60 + 40 = 100
    
    ; 将结果存储到内存中
    mov [result], eax   ; 将EAX的值存储到result变量中
    
    ; 程序退出
    mov eax, 1          ; 系统调用号 (sys_exit)
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核