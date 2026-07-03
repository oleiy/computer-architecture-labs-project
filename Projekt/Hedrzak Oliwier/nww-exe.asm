[bits 32]

extern _printf
extern _scanf
extern _getchar
extern _exit

global _main

section .data  ; stale tekstowe uzywane przez printf i scanf

format_a      db "a = ",0
format_b      db "b = ",0
format_d      db "%d",0
format_wynik  db "nww(%d,%d) = %d",10,0

section .bss  ; zmienne a i b w pamieci statycznej

addr_a   resd 1  ; reserve double word  ; 4 bajty na liczbe a
addr_b   resd 1  ; reserve double word  ; 4 bajty na liczbe b

section .text

_main:   ; punkt startowy programu

;        esp -> [ret]

;        Odczyt liczby a
read_a:
         push format_a

;        esp -> [format_a][ret]

         call _printf  ; push on the stack the return address and jump to printf
         add esp, 1*4  ; esp = esp + 4

;        esp -> [ret]

         push addr_a  ; addr_a -> stack

;        esp -> [addr_a][ret]

         push format_d

;        esp -> [format_d][addr_a][ret]

         call _scanf   ; push on the stack the return address and jump to scanf
         add esp, 2*4  ; esp = esp + 8

;        esp -> [ret]
;        eax = scanf(format_d, addr_a)

;        Walidacja liczby a

         cmp eax, 1   ; eax - 1 ; OF SF ZF AF PF CF affected
         jne clear_a  ; jump if not equal ; jump if eax != 1 ; jump if ZF = 0

         cmp dword [addr_a], 0  ; *(int*)(addr_a) - 0 ; OF SF ZF AF PF CF affected
         jle bad_a              ; jump if less or equal ; jump if a <= 0 ; jump if SF != OF or ZF = 1

         jmp read_b  ; jump always  ; jezeli a jest poprawne, odczytaj b

clear_a:
         call _getchar  ; push on the stack the return address and jump to getchar

         cmp eax, 10  ; eax - 10 ; OF SF ZF AF PF CF affected
         jne clear_a  ; jump if not equal ; jump if eax != 10 ; jump if ZF = 0

bad_a:
         jmp read_a  ; jump always ; ponowny odczyt a

;        Odczyt liczby b

read_b:
         push format_b

;        esp -> [format_b][ret]

         call _printf  ; push on the stack the return address and jump to printf
         add esp, 1*4  ; esp = esp + 4

;        esp -> [ret]

         push addr_b  ; addr_b -> stack

;        esp -> [addr_b][ret]

         push format_d

;        esp -> [format_d][addr_b][ret]

         call _scanf   ; push on the stack the return address and jump to scanf
         add esp, 2*4  ; esp = esp + 8

;        esp -> [ret]
;        eax = scanf(format_d, addr_b)

;        Walidacja liczby b

         cmp eax, 1   ; eax - 1 ; OF SF ZF AF PF CF affected
         jne clear_b  ; jump if not equal ; jump if eax != 1 ; jump if ZF = 0

         cmp dword [addr_b], 0  ; *(int*)(addr_b) - 0 ; OF SF ZF AF PF CF affected
         jle bad_b              ; jump if less or equal ; jump if b <= 0 ; jump if SF != OF or ZF = 1

         jmp obliczenia  ; jump always ; jezeli b jest poprawne, przejdz do obliczen

clear_b:
         call _getchar  ; push on the stack the return address and jump to getchar

         cmp eax, 10  ; eax - 10 ; OF SF ZF AF PF CF affected
         jne clear_b  ; jump if not equal ; jump if eax != 10 ; jump if ZF = 0

bad_b:
         jmp read_b  ; jump always ; ponowny odczyt b

obliczenia:

; Obliczenie NWD(a,b) algorytmem Euklidesa
; eax = a
; ecx = b
; edx = reszta
; esi = stare b

         mov eax, [addr_a]  ; eax = *(int*)(addr_a) = a
         mov ecx, [addr_b]  ; ecx = *(int*)(addr_b) = b

nwd_loop:
         cmp ecx, 0  ; ecx - 0 ; OF SF ZF AF PF CF affected
         je nwd_end  ; jump if equal ; jump if ecx == 0 ; jump if ZF = 1

         mov esi, ecx  ; esi = ecx ; esi = stare b

         mov edx, 0  ; edx = 0 ; wyzerowanie starszej czesci dzielnej

         div ecx  ; eax = edx:eax / ecx ; iloraz
                  ; edx = edx:eax % ecx ; reszta

         mov eax, esi  ; eax = esi ; a = stare b
         mov ecx, edx  ; ecx = edx ; b = reszta

         jmp nwd_loop  ; jump always ; powrot do petli NWD

nwd_end:

;        eax = NWD(a,b)

         mov esi, eax  ; esi = eax ; esi = NWD(a,b)

; Obliczenie NWW(a,b)
; NWW(a,b) = (a * b) / NWD(a,b)

         mov eax, [addr_a]  ; eax = *(int*)(addr_a) = a
         mov ecx, [addr_b]  ; ecx = *(int*)(addr_b) = b

         mul ecx  ; edx:eax = eax * ecx ; a * b

         div esi  ; eax = edx:eax / esi ; (a*b)/NWD(a,b)
                  ; edx = edx:eax % esi ; reszta

;        eax = NWW(a,b)

;        Wypisanie wyniku

         push eax  ; eax -> stack  ; wynik -> stack

;        esp -> [wynik][ret]

         push dword [addr_b]  ; push *(int*)(addr_b)

;        esp -> [b][wynik][ret]

         push dword [addr_a]  ; push *(int*)(addr_a)

;        esp -> [a][b][wynik][ret]

         push format_wynik

;        esp -> [format_wynik][a][b][wynik][ret]

         call _printf  ; push on the stack the return address and jump to printf
         add esp, 4*4  ; esp = esp + 16

;        esp -> [ret]

         push 0

;        esp -> [0][ret]

         call _exit  ; push on the stack the return address and jump to exit
         
         
%ifdef COMMENT
Kompilacja:

nasm nww-exe.asm -o nww-exe.o -f win32
gcc nww-exe.o -o nww-exe.exe -m32

%endif