         [bits 32]

;        esp -> [ret]  ; ret - adres powrotu do asmloader

;        f(x) = log2(x)

x        equ __?float64?__(1024.5)

;        fyl2x  ; st1 = st1*log2(st0) and pop

;        1. Umiesc dane w pamieci procesu

         call getaddr  ; push on the stack the run-time address of addr_x and jump to getaddr

addr_1   dq 1.0  ; [ ][ ][ ][ ][ ][ ][ ][ ]  ; define quad word
addr_x   dq x    ; [ ][ ][ ][ ][ ][ ][ ][ ]  ; addr_x = addr_1 + 8

getaddr:

;        esp -> [addr_1][ret]

;        2. Zaladuj dane z pamieci na stos FPU

         finit  ; fpu init

;        st = []  ; fpu stack

         mov ebp, [esp]  ; ebp = *(int*)esp = addr_1

         fld qword [ebp]    ; *(double*)(ebp+0) = *(double*)addr_1 = 1 -> st = [1.0]     ; fpu load floating-point
         fld qword [ebp+8]  ; *(double*)(ebp+8) = *(double*)addr_x = x -> st = [x, 1.0]  ;

;        st = [st0, st1] = [x, 1.0]

;        3. Wykonaj obliczenia przy pomocy FPU

         fyl2x  ; st1 = st1*log2(st0) and pop

;        st = [st0] = [1.0*log2(st0)]

;        Robimy miejsce na wartosc typu double

         sub esp, 4  ; esp = esp - 4
         
;        esp -> [ ][ ][ret]  ; addr_1 nie jest juz potrzebny

;        4. Zapisz dane ze stosu FPU do pamieci

         fstp qword [esp]  ; *(double*)esp <- st = log2(x)  ; fpu store floating-point value and pop

;        st = []

;        esp -> [fl][fh][ret]

         call getaddr2  ; push on the stack the run-time address of format and jump to getaddr2
format:
         db "f(x) = %f", 0xA, 0
getaddr2:

;        esp -> [format][fl][fh][ret]

         call [ebx+3*4]  ; printf(format, f);
         add esp, 3*4    ; esp = esp + 12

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
