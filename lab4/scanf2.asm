         [bits 32]

;        esp -> [ret]  ; ret - adres powrotu do asmloader

         call getaddr  ; push on the stack the run-time address of format and jump to getaddr
format:
         db "a = ", 0
getaddr:

;        esp -> [format][ret]

         call [ebx+3*4]  ; printf(format);

;        esp -> [a][ret]  ; zmienna a, adres format nie jest juz potrebny

         push esp  ; esp -> stack = addr_a

;        esp -> [addr_a][a][ret]

         call getaddr2  ; push on the stack the run-time address of format2 and jump to getaddr2
format2:
         db "%d", 0
getaddr2:

;        esp -> [format2][addr_a][a][ret]

         call [ebx+4*4]  ; scanf(format2, addr_a);
         add esp, 2*4      ; esp = esp + 8

;        esp -> [a][ret]

         call getaddr3  ; push on the stack the run-time address of format3 and jump to getaddr3
format3:
         db "b = ", 0
getaddr3:

;        esp -> [format3][a][ret]

         call [ebx+3*4]  ; printf(format3);

;        esp -> [b][a][ret] ; zmienna b, adres format3 nie jest juz potrzebny

         push esp  ; esp -> stack = addr_b

;        esp -> [addr_b][b][a][ret]

         call getaddr4  ; push on the stack the run-time address of format4 and jump to getaddr4
format4:
         db "%d", 0
getaddr4:

;        esp -> [format4][addr_b][b][a][ret]

         call [ebx+4*4]  ; scanf(format4, addr_b);
         add esp, 2*4      ; esp = esp + 8

;        esp -> [b][a][ret]

         mov eax, [esp]    ; eax = b
         add eax, [esp+4]  ; eax = b + a

         push eax  ; eax -> stack

;        esp -> [eax][b][a][ret]

         call getaddr5  ; push on the stack the run-time address of format5 and jump to getaddr5
format5:
         db "a + b = %d", 0xA, 0
getaddr5:

;        esp -> [format5][eax][b][a][ret]

         call [ebx+3*4]  ; printf(format5, eax);
         add esp, 4*4    ; esp = esp + 16

;        esp -> [ret]

         push 0          ; esp -> [00 00 00 00][ret]
         call [ebx+0*4]  ; exit(0);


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