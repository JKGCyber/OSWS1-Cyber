%include "asm_io.inc"
segment .data
    msg1 db "Enter your name: ", 0
    msg2 db "How many times (51-99): ", 0
    msg3 db "Welcome ", 0
    err  db "Error: number must be between 51 and 99", 0
segment .bss
    name    resb 50 ; space for the name
    count   resd 1  ; how many times to print
segment .text
    global asm_main
asm_main:
    pusha
    mov eax, msg1         ; ask for the name
    call print_string
    mov ebx, 0            ; ebx = position in name
read_loop:
    call read_char        ; al = character typed
    cmp al, 10            ; was it Enter?
    je read_done
    mov [name + ebx], al  ; store the character
    inc ebx               ; next position
    jmp read_loop
read_done:
    mov byte [name + ebx], 0  ; end the string with 0

    mov eax, msg2         ; ask for the number
    call print_string
    call read_int
    mov [count], eax      ; store it in memory

    cmp eax, 50           ; too small?
    jle error
    cmp eax, 99           ; too big?
    jg error

    mov ecx, [count]      ; ecx = loop counter
print_loop:
    mov eax, msg3         ; note that this is a pointer
    call print_string
    mov eax, name         ; note that this is a pointer
    call print_string
    call print_nl
    dec ecx               ; one less to go
    jnz print_loop        ; repeat until ecx is 0
    jmp done

error:
    mov eax, err
    call print_string
    call print_nl
done:
    popa
    mov eax, 0
    ret