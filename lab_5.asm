section .text
global _start

_start:
    mov  rax, 4        ; числитель
    xor  rdx, rdx      ; обнуляем старшую часть делимого (беззнаковое деление)
    mov  rcx, 5
    div  rcx           ; rax = 4 / 5 = 0, rdx = остаток 4
    mov  rcx, 2
    imul rax, rcx      ; rax = 0 * 2 = 0

    ; выход из программы
    mov  rax, 60
    xor  rdi, rdi
    syscall
