%include "asm_io.inc"

segment .data
    ask_name    db "Enter Your Name: ", 0
    ask_times   db "How many times (51-99): ", 0
    welcome_msg db "Welcome ", 0
    Bad_num     db "Error: number must be between 51 and 99", 0

segment .bss
    name   resb 50
    count  resd 1

segment .text
    global asm_main
asm_main:
    enter   0,0
    pusha

    ; ---------- 1. ask for the name ----------
    mov     eax, ask_name
    call    print_string
    mov     ebx, 0              ; ebx = position in name

read_name:
    call    read_char           ; al = next character typed
    cmp     al, 10              ; Enter key?
    je      name_done
    mov     [name + ebx], al    ; store the character
    inc     ebx                 ; next slot
    jmp     read_name
name_done:
    mov     byte [name + ebx], 0 ; end the string with 0

    ; ---------- 2. ask for the count ----------
    mov     eax, ask_times
    call    print_string
    call    read_int            ; number lands in eax
    mov     [count], eax

    ; ---------- 3. range check: > 50 and < 100 ----------
    cmp     eax, 50
    jle     error               ; 50 or less
    cmp     eax, 100
    jge     error               ; 100 or more

    ; ---------- 4. print the welcome 'count' times ----------
    mov     ecx, [count]
print_loop:
    mov     eax, welcome_msg
    call    print_string
    mov     eax, name
    call    print_string
    call    print_nl
    dec     ecx
    cmp     ecx, 0
    jg      print_loop
    jmp     finish              ; skip the error message

    ; ---------- 5. error ----------
error:
    mov     eax, Bad_num
    call    print_string
    call    print_nl

finish:
    popa
    mov     eax, 0
    leave
    ret