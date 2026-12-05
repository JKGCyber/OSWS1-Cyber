%include "asm_io.inc"
segment .data
    msg1 db "The sum of the range is: ", 0
    msg2 db "Enter start (1-100): ", 0              ; NEW
    msg3 db "Enter end (1-100): ", 0                ; NEW
    err  db "Error: invalid range", 0               ; NEW
segment .bss
    array   resd 100    ; space for 100 integers
    first   resd 1      ; NEW: start of range
    last    resd 1      ; NEW: end of range
segment .text
    global asm_main
asm_main:
    pusha

    ; fill the array with 1 to 100 (same as 2.2)
    mov ebx, 0
    mov eax, 1
fill_loop:
    mov [array + ebx*4], eax
    inc eax
    inc ebx
    cmp ebx, 100
    jl fill_loop

    ; NEW: ask for the range
    mov eax, msg2
    call print_string
    call read_int
    mov [first], eax
    mov eax, msg3
    call print_string
    call read_int
    mov [last], eax

    ; NEW: check the range is valid
    mov eax, [first]
    cmp eax, 1          ; start below 1?
    jl error
    mov ebx, [last]
    cmp ebx, 100        ; end above 100?
    jg error
    cmp eax, ebx        ; start bigger than end?
    jg error

    ; CHANGED: sum only from first to last
    mov ebx, [first]
    dec ebx             ; number 1 is in slot 0, so slot = number - 1
    mov ecx, [last]     ; stop when ebx reaches last
    mov edx, 0          ; running total
sum_loop:
    add edx, [array + ebx*4]
    inc ebx
    cmp ebx, ecx
    jl sum_loop

    mov eax, msg1
    call print_string
    mov eax, edx
    call print_int
    call print_nl
    jmp done

error:                  ; NEW
    mov eax, err
    call print_string
    call print_nl
done:
    popa
    mov eax, 0
    ret