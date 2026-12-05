%include "asm_io.inc"
segment .data
    msg1 db "The sum of the array is: ", 0
segment .bss
    array   resd 100    ; space for 100 integers (4 bytes each)
segment .text
    global asm_main
asm_main:
    pusha

    ; fill the array with 1 to 100
    mov ebx, 0              ; ebx = index (0 to 99)
    mov eax, 1              ; eax = number to store
fill_loop:
    mov [array + ebx*4], eax ; array[ebx] = eax
    inc eax                 ; next number
    inc ebx                 ; next slot
    cmp ebx, 100            ; filled all 100?
    jl fill_loop

    ; add up the array
    mov ebx, 0              ; back to the start
    mov edx, 0              ; edx = running total
sum_loop:
    add edx, [array + ebx*4] ; total += array[ebx]
    inc ebx
    cmp ebx, 100
    jl sum_loop

    ; print the result
    mov eax, msg1           ; note that this is a pointer
    call print_string
    mov eax, edx            ; note that this is a value
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret