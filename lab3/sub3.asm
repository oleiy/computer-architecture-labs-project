         [bits 32]

;        esp -> [ret]  ; ret - adres powrotu do asmloader

a        equ 20
b        equ 5

         mov eax, a    ; eax = a

         call getaddr  ; push on the stack the run-time address of addr_b and jump to getaddr
addr_b:
         dd b          ; [ ][ ][ ][ ]
getaddr:

;        esp -> [addr_b][ret]

         pop ebp       ; ebp = addr_b
         sub eax, [ebp] ; eax = eax - *addr_b = a - b

         push eax      ; eax -> stack

;        esp -> [eax][ret]

         call getaddr2 ; push on the stack the run-time address of format and jump to getaddr
format:
         db "a - b = %d", 0xA, 0
getaddr2:

;        esp -> [format][eax][ret]

         call [ebx+3*4] ; printf(format, eax);
         add esp, 2*4   ; esp = esp + 8

;        esp -> [ret]

         push 0
         call [ebx+0*4] ; exit(0);
         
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