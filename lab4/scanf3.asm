         [bits 32]

;        esp -> [ret]  ; ret - adres powrotu do asmloader

         call getaddr  ; push on the stack the run-time address of format and jump to getaddr
format:
         db "a = ", 0
getaddr:

;        esp -> [format][ret]

         call [ebx+3*4]  ; printf(format);
         add esp, 4      ; esp = esp + 4

;        esp -> [ret]

         call getaddr_a  ; push on the stack the run-time address of addr_a
addr_a_ptr:
         dd addr_a       ; adres zmiennej a z sekcji .bss
getaddr_a:

;        esp -> [addr_a_ptr][ret]

         mov ebp, [esp]  ; ebp = addr_a_ptr
         push dword [ebp] ; push addr_a na stos dla scanf

;        esp -> [addr_a][addr_a_ptr][ret]

         call getaddr2  ; push on the stack the run-time address of format2 and jump to getaddr2
format2:
         db "%d", 0
getaddr2:

;        esp -> [format2][addr_a][addr_a_ptr][ret]

         call [ebx+4*4]  ; scanf(format2, addr_a);
         add esp, 3*4      ; esp = esp + 12

;        esp -> [ret]

         call getaddr_a2 ; pobieramy adres a ponownie do wypisania
addr_a_ptr2:
         dd addr_a
getaddr_a2:

;        esp -> [addr_a_ptr2][ret]

         pop ebp         ; ebp = addr_a_ptr2
         push dword [ebp] ; wrzucamy ADRES a na stos
         pop ebp         ; ebp = addr_a
         push dword [ebp] ; wrzucamy WARTOSC a na stos

;        esp -> [a][ret]

         call getaddr3  ; push on the stack the run-time address of format3 and jump to getaddr3
format3:
         db "a = %d", 0xA, 0
getaddr3:

;        esp -> [format3][a][ret]

         call [ebx+3*4]  ; printf(format3, a);
         add esp, 2*4    ; esp = esp + 8

;        esp -> [ret]

         push 0          ; esp -> [00 00 00 00][ret]
         call [ebx+0*4]  ; exit(0);

section .bss
addr_a:  resd 1          ; rezerwacja 4 bajtów na zmienn¹ a

; asmloader API
;
; ESP wskazuje na prawidlowy stos
; argumenty funkcji wrzucamy na stos
; EBX zawiera pointer na tablice API
;
; call [ebx + NR_FUNKCJI*4] ; wywolanie funkcji API
;
; NR_FUNKCJI:
;
; 0 - exit
; 1 - putchar
; 2 - getchar
; 3 - printf
; 4 - scanf
;
; To co funkcja zwróci jest w EAX.
; Po wywolaniu funkcji sciagamy argumenty ze stosu.
;
; https://gynvael.coldwind.pl/?id=387

%ifdef COMMENT

ebx    -> [ ][ ][ ][ ] -> exit
ebx+4  -> [ ][ ][ ][ ] -> putchar
ebx+8  -> [ ][ ][ ][ ] -> getchar
ebx+12 -> [ ][ ][ ][ ] -> printf
ebx+16 -> [ ][ ][ ][ ] -> scanf

%endif