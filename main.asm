%include 'in_out.asm'

SECTION .data
msg_func db "Функция: f(x)=2x+15",0
msg_res db "Результат: ",0

SECTION .text
global _start

_start:
    pop ecx
    pop edx
    sub ecx, 1
    mov esi, 0
    
    mov eax, msg_func
    call sprintLF

next:
    cmp ecx, 0
    jz _end
    pop eax
    call atoi
    
    ; Calculate f(x) = 2x + 15
    mov ebx, 2
    imul ebx      ; eax = 2*x
    add eax, 15   ; eax = 2*x + 15
    
    add esi, eax  ; Add to total sum
    loop next

_end:
    mov eax, msg_res
    call sprint
    mov eax, esi
    call iprintLF
    call quit
