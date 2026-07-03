         [bits 32]

;        esp -> [ret]  ; ret - adres powrotu do asmloader

; Odczyt liczby a

read_a   call getaddr_a  ; push on the stack the run-time address of format_a and jump to getaddr_a

format_a:
         db "a = ", 0

getaddr_a:

;        esp -> [format_a][ret]

         call [ebx+3*4]  ; printf(format_a);

;        esp -> [a][ret]  ; zmienna a, adres format_a nie jest juz potrzebny

         push esp  ; esp -> stack = addr_a

;        esp -> [addr_a][a][ret]

         call getaddr_d  ; push on the stack the run-time address of format_d and jump to getaddr_d

format_d:
         db "%d", 0

getaddr_d:

;        esp -> [format_d][addr_a][a][ret]

         call [ebx+4*4]  ; eax = scanf(format_d, addr_a);
         add esp, 2*4    ; esp = esp + 8

;        esp -> [a][ret]

; Walidacja liczby a
; scanf zwraca:  eax = 1  - poprawnie odczytano liczbe
;                eax != 1 - nie odczytano liczby, np. wpisano litere

         cmp eax, 1   ; eax - 1            ; OF SF ZF AF PF CF affected
         jne clear_a  ; jump if not equal  ; jump if eax != 1 ; jump if ZF = 0

         cmp dword [esp], 0  ; *(int*)(esp+0) - 0    ; OF SF ZF AF PF CF affected
         jle bad_a           ; jump if less or equal ; jump if a <= 0 ; jump if SF != OF or ZF = 1

         jmp read_b  ; jump always  ; jezeli a jest poprawne, odczytaj b

; Czyszczenie bufora po wpisaniu niepoprawnych znakow.
; getchar() pobiera znaki az do znaku Enter = 0xA.

clear_a:
         call [ebx+2*4]  ; eax = getchar()

         cmp eax, 0xA  ; eax - 0xA         ; OF SF ZF AF PF CF affected
         jne clear_a   ; jump if not equal ; jump if eax != 0xA ; jump if ZF = 0

bad_a:
         add esp, 1*4  ; esp = esp + 4  ; usuniecie blednego a
         jmp read_a    ; jump always    ; ponowny odczyt a

; Odczyt liczby b

read_b   call getaddr_b  ; push on the stack the run-time address of format_b and jump to getaddr_b

format_b:
         db "b = ", 0

getaddr_b:

;        esp -> [format_b][a][ret]

         call [ebx+3*4]  ; printf(format_b);

;        esp -> [b][a][ret]  ; zmienna b, adres format_b nie jest juz potrzebny

         push esp  ; esp -> stack = addr_b

;        esp -> [addr_b][b][a][ret]

         call getaddr_d2  ; push on the stack the run-time address of format_d2 and jump to getaddr_d2

format_d2:
         db "%d", 0

getaddr_d2:

;        esp -> [format_d2][addr_b][b][a][ret]

         call [ebx+4*4]  ; scanf(format_d2, addr_b);
         add esp, 2*4    ; esp = esp + 8

;        esp -> [b][a][ret]
;        eax = scanf(format_d2, addr_b)

; Walidacja liczby b
; scanf zwraca:  eax = 1  - poprawnie odczytano liczbe
;                eax != 1 - nie odczytano liczby, np. wpisano litere

         cmp eax, 1   ; eax - 1           ; OF SF ZF AF PF CF affected
         jne clear_b  ; jump if not equal ; jump if eax != 1 ; jump if ZF = 0

         cmp dword [esp], 0  ; *(int*)(esp+0) - 0    ; OF SF ZF AF PF CF affected
         jle bad_b           ; jump if less or equal ; jump if b <= 0 ; jump if SF != OF or ZF = 1

         jmp obliczenia  ; jump always ; jezeli b jest poprawne, przejdz do obliczen

clear_b:
         call [ebx+2*4]  ; eax = getchar()

         cmp eax, 0xA  ; eax - 0xA         ; OF SF ZF AF PF CF affected
         jne clear_b   ; jump if not equal ; jump if eax != 0xA ; jump if ZF = 0

bad_b:
         add esp, 1*4  ; esp = esp + 4  ; usuniecie blednego b
         jmp read_b    ; jump always    ; ponowny odczyt b



; Obliczenia
; Na stosie znajduja sie poprawne liczby:
; esp -> [b][a][ret]

obliczenia:

;        esp -> [b][a][ret]

         mov eax, [esp+4]  ; eax = *(int*)(esp+4) = a
         mov ecx, [esp]    ; ecx = *(int*)(esp+0) = b

; Obliczenie NWD(a,b) algorytmem Euklidesa
; eax = a
; ecx = b
; edx = reszta
; esi = stare b

nwd_loop:
         cmp ecx, 0  ; ecx - 0         ; OF SF ZF AF PF CF affected
         je nwd_end  ; jump if equal   ; jump if ecx == 0 ; jump if ZF = 1

         mov esi, ecx  ; esi = ecx  ; esi = stare b

         mov edx, 0  ; edx = 0  ; wyzerowanie starszej czesci dzielnej

         div ecx  ; eax = edx:eax / ecx  ; iloraz
                  ; edx = edx:eax % ecx  ; reszta

         mov eax, esi  ; eax = esi  ; a = stare b
         mov ecx, edx  ; ecx = edx  ; b = reszta

         jmp nwd_loop  ; jump always ; powrot do petli NWD

nwd_end:
;        eax = NWD(a,b)

         mov esi, eax  ; esi = eax  ; esi = NWD(a,b)

         mov eax, [esp+4]  ; eax = *(int*)(esp+4)  ; eax = a
         mov ecx, [esp]    ; ecx = *(int*)(esp)    ; ecx = b

; Obliczenie NWW(a,b)
; NWW(a,b) = (a * b) / NWD(a,b)

         mul ecx  ; edx:eax = eax * ecx  ; a * b

         div esi  ; eax = edx:eax / esi  ; (a*b)/NWD(a,b)
                  ; edx = edx:eax % esi  ; reszta

;        eax = NWW(a,b)

         push eax  ; eax -> stack  ; NWW(a,b) -> stack

;                      +4
;        esp -> [wynik][b][a][ret]

         push dword [esp+4]  ; *(int*)(esp+4) -> stack = b

;                            +12
;        esp -> [b][wynik][b][a][ret]

         push dword [esp+12]  ; *(int*)(esp+12) -> stack = a

;        esp -> [a][b][wynik][b][a][ret]

; Wypisanie wyniku
; printf("nww(%d,%d) = %d", a, b, wynik)

         call getaddr_wynik  ; push on the stack the run-time address of format_wynik and jump to getaddr_wynik

format_wynik:
         db "nww(%d,%d) = %d", 0xA, 0

getaddr_wynik:

;        esp -> [format_wynik][a][b][wynik][b][a][ret]

         call [ebx+3*4]  ; printf(format_wynik, a, b, wynik);
         add esp, 4*4    ; esp = esp + 16

;        esp -> [b][a][ret]

         add esp, 2*4  ; esp = esp + 8

;        esp -> [ret]

         push 0          ; esp -> [0][ret]
         call [ebx+0*4]  ; exit(0);

; Przyklad instancjacji:
;
; a = 18
; b = 24
;
; NWD(18,24)
;
; 18 % 24 = 18
; 24 % 18 = 6
; 18 % 6  = 0
;
; NWD(18,24) = 6
;
; NWW(18,24) = (18 * 24) / 6
; NWW(18,24) = 432 / 6
; NWW(18,24) = 72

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
; To co funkcja zwroci jest w EAX.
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