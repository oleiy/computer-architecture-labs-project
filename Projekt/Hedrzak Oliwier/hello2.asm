         [bits 32]

;        Windows 32-bit program         

extern   _printf
extern   _exit

global   _main

section  .text

_main:

;        esp -> [ret]  ; return address

         push format  ; format -> stack

;        esp -> [format][ret]

         call _printf  ; printf(format);
         add esp, 4    ; esp = esp + 4

;        esp -> [ret]

         push 0      ; esp -> [00 00 00 00][ret]
         call _exit  ; exit(0);
         
format   db "Hello world!", 0xA, 0

%ifdef COMMENT
Kompilacja:

nasm hello2.asm -o hello2.o -f win32
gcc hello2.o -o hello2.exe -m32

%endif
