# Отчёт по лабораторной работе №8
## Программирование цикла. Обработка аргументов командной строки.

- ФИО: Юсуф Абдулнасир Абубакар
- Группа: [нкабд-06-25]
- Вариант: 1 (f(x) = 2x + 15)
- Дата: 27.11.2024

## 1. Цель работы
Приобретение навыков написания программ с использованием циклов и обработкой аргументов командной строки.

## 2. Теоретическое введение

### 2.1 Организация стека
Стек — это структура данных, организованная по принципу LIFO («Last In — First Out» или «последним пришёл — первым ушёл»). Стек является частью архитектуры процессора и реализован на аппаратном уровне.

Основные операции со стеком:
- push - добавление элемента в вершину стека
- pop - извлечение элемента из вершины стека

### 2.2 Инструкции организации циклов
Инструкция loop организует безусловные циклы. Она выполняется в два этапа:
1. Из регистра ECX вычитается единица
2. Если ECX ≠ 0, выполняется переход к указанной метке

## 3. Результаты выполнения лабораторной работы

### 3.1 Задание 1: Реализация циклов в NASM

#### 3.1.1 Базовая программа с циклом
Файл: lab8-1.asm

Код:
```asm
%include 'in_out.asm'

SECTION .data
msg1 db 'Введите N: ',0h

SECTION .bss
N: resb 10

SECTION .text
global _start
_start:
    mov eax,msg1
    call sprint
    
    mov ecx, N
    mov edx, 10
    call sread
    
    mov eax,N
    call atoi
    mov [N],eax
    
    mov ecx,[N]
label:
    mov [N],ecx
    mov eax,[N]
    call iprintLF
    loop label
    
    call quit

Результат: Программа корректно выводит числа от N до 1.

3.1.2 Модифицированная версия (проблемная)
Измененный участок цикла:
label:
    sub ecx,1    ; ecx=ecx-1
    mov [N],ecx
    mov eax,[N]
    call iprintLF
    loop label
Проблема: Возник бесконечный цикл из-за некорректного изменения ECX.

3.1.3 Исправленная версия со стеком

Исправленный цикл с использованием операций стека:
label:
    push ecx    ; добавление значения ecx в стек
    sub ecx,1
    mov [N],ecx
    mov eax,[N]
    call iprintLF
    pop ecx    ; извлечение значения ecx из стека
    loop label
Результат: Программа работает корректно, выводя ровно N итераций.

3.2 Задание 2: Обработка аргументов командной строки
3.2.1 Программа вывода аргументов
Файл: lab8-2.asm
Код:
%include 'in_out.asm'

SECTION .text
global _start

_start:
    pop ecx
    pop edx
    sub ecx, 1

next:
    cmp ecx, 0
    jz _end
    pop eax
    call sprintLF
    loop next

_end:
    call quit

Запуск:
./lab8-2 аргумент1 аргумент 2 'аргумент 3'

Результат: Программа успешно обработала и вывела все аргументы командной строки.
3.3 Задание 3: Сумма и произведение аргументов
3.3.1 Программа вычисления произведения

Файл: lab8-3.asm
Код для умножения:

%include 'in_out.asm'

SECTION .data
msg db "Результат: ",0

SECTION .text
global _start

_start:
    pop ecx
    pop edx
    sub ecx,1
    mov esi, 1

next:
    cmp ecx,0
    jz _end
    pop eax
    call atoi
    imul esi,eax
    loop next

_end:
    mov eax, msg
    call sprint
    mov eax, esi
    call iprintLF
    call quit

Запуск:
./lab8-3 12 13 7 10 5

Результат:
 • Входные данные: 12, 13, 7, 10, 5
 • Вычисление: 12 × 13 × 7 × 10 × 5 = 54600
 • Вывод: Результат: 54600

4. Самостоятельная работа
4.1 Постановка задачи
Написать программу, которая находит сумму значений функции f(x) для x = x1, x2, ..., xn, т.е. программа должна выводить значение f(x1) + f(x2) + ... + f(xn).
Выбранная функция: f(x) = 2x + 15 (Вариант 1)
4.2 Реализация программы
Файл: main.asm
Полный код:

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
    
    ; Вычисляем f(x) = 2x + 15
    mov ebx, 2
    imul ebx      ; eax = 2*x
    add eax, 15   ; eax = 2*x + 15
    
    add esi, eax  ; Добавляем к общей сумме
    loop next

_end:
    mov eax, msg_res
    call sprint
    mov eax, esi
    call iprintLF
    call quit

4.3 Тестирование и результаты
Запуск:./main 1 2 3 4
Результат:Функция: f(x)=2x+15
Результат: 80
Проверка вычислений:
 • f(1) = 2×1 + 15 = 17
 • f(2) = 2×2 + 15 = 19
 • f(3) = 2×3 + 15 = 21
 • f(4) = 2×4 + 15 = 23
 • Общая сумма = 17 + 19 + 21 + 23 = 80
Программа работает

5. Выводы
В ходе выполнения лабораторной работы:
 1 Освоено программирование циклов с использованием инструкции loop и понята важность корректного использования регистра ECX.
 2 Изучены операции со стеком (push/pop) для сохранения значений регистров во время выполнения циклов.
 3 Реализована обработка аргументов командной строки и понят принцип передачи аргументов через стек.
 4 Приобретены практические навыки создания программ, выполняющих математические операции над аргументами командной строки.
 5 Успешно выполнена самостоятельная работа путем создания программы, вычисляющей сумму значений функции для заданных аргументов.
Цели работы достигнуты в полном объеме - приобретены навыки написания программ с циклами и обработкой аргументов командной строки.

Приложение: Исходные коды программ
lab8-1.asm (финальная версия)

%include 'in_out.asm'

SECTION .data
msg1 db 'Введите N: ',0h

SECTION .bss
N: resb 10

SECTION .text
global _start
_start:
    mov eax,msg1
    call sprint
    
    mov ecx, N
    mov edx, 10
    call sread
    
    mov eax,N
    call atoi
    mov [N],eax
    
    mov ecx,[N]
label:
    push ecx
    sub ecx,1
    mov [N],ecx
    mov eax,[N]
    call iprintLF
    pop ecx
    loop label
    
    call quit


lab8-2.asm
%include 'in_out.asm'

SECTION .text
global _start

_start:
    pop ecx
    pop edx
    sub ecx, 1

next:
    cmp ecx, 0
    jz _end
    pop eax
    call sprintLF
    loop next

_end:
    call quit

lab8-3.asm (версия с умножением)
%include 'in_out.asm'

SECTION .data
msg db "Результат: ",0

SECTION .text
global _start

_start:
    pop ecx
    pop edx
    sub ecx,1
    mov esi, 1

next:
    cmp ecx,0
    jz _end
    pop eax
    call atoi
    imul esi,eax
    loop next

_end:
    mov eax, msg
    call sprint
    mov eax, esi
    call iprintLF
    call quit

main.asm (самостоятельная работа)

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
    
    mov ebx, 2
    imul ebx
    add eax, 15
    
    add esi, eax
    loop next

_end:
    mov eax, msg_res
    call sprint
    mov eax, esi
    call iprintLF
    call quit
