# OSWS1-Cyber 
Joshua Kalladathazayil 

Worked with - N/a
Within repo contains
    Makefile
    README.md
    Screenshots - image 1-7.png
    src
        asm_io.asm
        asm_io.inc
        driver.c 
        task1.asm
        task1_2.asm
        task2_1.asm
        task2_2.asm
        task2_3.asm

**asm_io.asm and asm.io.inc** - are routines which give print_int, print_string, print_nl, read_int and read_char, which plain assembly does not have.
**driver.c**  - C main calls asm_main 





**task2_2.asm** - fills an array with 100 ints 1-100 and prints the sum 5050

**task2_3.asm** - using the same array from task2_2 but asks for a range from the user, checks it and then prints the sum of the range

**Makefile** - builds every program with one make command

## Task 1

### task 1_1
**task1.asm** - adds two integers stored in memory (15 + 6) and prints 21.
Slide 18 of the Lecture 'Our First Program' implements the code.

segment .data
    integer1 dd  15
    integer2 dd  6
segment .bss
    result      resd 1

In which integer1 & 2 go into the .data segment because they have values at the start
Where result goes in segment .bss because it has no value until the progra, run resd 1 which reserves space for one doubleword

mov     eax, [integer1]
    add     eax, [integer2]
    mov     [result], eax
    call    print_int
    call    print_nl


The brackets mean the value is stored at this label. Where Integer1 goes into eax gets added to integer 2 then then result of the sum gets moved into variable result. Then prints the number in eax then a new line. This is because in x86 two operands can't be used in one instruction, so it can't add directly.

The answer is left in eax as print_int takes no arguements so it always prints eax


#### Running in terminal
cd ~/OSWS1-Cyber/src
nasm -f elf task1.asm -o task1.o
nasm -f elf asm_io.asm -o asm_io.o
gcc -m32 -c driver.c -o driver.o
gcc -m32 driver.o task1.o asm_io.o -o task1
./task1


#### photo ![task 1_1 working](image-1.png)



### task 1_2
**task1_2.asm** - reads two integers from users input and prints "Sum of X and Y is: Z"

segment .data 
    msg1 db "Enter a number: ", 0
    msg2 db "The sum of ", 0
    msg3 db " and ", 0
    msg4 db " is: ", 0

Strings end in 0 because print_string keeps going till it reaches a 0 byte(null terminated)



mov eax, msg1  ; note that this is a pointer!
    call print_string
    call read_int  ; read the first integer
    mov [integer1], eax   ; store it in memory

read_int puts the typed number in eax. It must be saved to memory straight away, because the next mov eax, msg1 overwrites eax


mov eax, msg2  ; note that this is a pointer
    call print_string
    mov eax, [integer1]   ; note that this is a value
    call print_int

print_string needs the address of the text, print_int needs the number itself.

Same prompt for msg1 and 2 so only one prompt string is needed
Each number is saved to memory before anything else happens, where eax is the only way into and out of the asm_io routines
Can get overwritten by every print and read.



#### Terminal running
'''nasm -f elf task1_2.asm -o task1_2.o
nasm -f elf asm_io.asm -o asm_io.o
gcc -m32 -c driver.c -o driver.o
gcc -m32 driver.o task1_2.o asm_io.o -o task1_2
./task1_2 '''

![task 1_2](image.png)


## Task 2

### task 2_1
**task2_1.asm** - asks for users name then a number between 51-99 then print welcome with the name variable and prints it as many times as the number variable

Task requires for users to input name, input number of times to print welcome and to check the users input number of welcome messages is between 51-99 if it isn't then output error message


### task 2_2
![Task 2_2 working](image-2.png)

### task 2_3 
![1,100](image-3.png)
![1,10](image-4.png)
![invalid](image-5.png)


## Makefile
![Clearning Makefile](image-7.png)
![running Makefile](image-6.png)