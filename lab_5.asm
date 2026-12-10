; Вариант 4: 4 / 5 * 2 
section .data
    msg db "4/5*2 = 0.0", 10
    len equ $ - msg

section .text
    global _start

_start:
    mov eax, 4
    imul eax, 2          ; 8 (сначала умножаем, чтобы не потерять дробь)
    imul eax, 10         ; 80 (запас на один знак после точки)
    xor edx, edx         ; обнуляем edx перед делением
    mov ebx, 5
    div ebx              ; eax = 16, то есть 1.6 * 10

    xor edx, edx
    mov ebx, 10
    div ebx              ; eax = 1 (целая часть), edx = 6 (дробная)

    add al, '0'          ; число -- символ
    mov [msg + 8], al
    add dl, '0'
    mov [msg + 10], dl

    mov rax, 1           ; системный вызов write
    mov rdi, 1           ; stdout
    mov rsi, msg
    mov rdx, len
    syscall

    mov rax, 60          ; системный вызов exit
    xor rdi, rdi
    syscall
