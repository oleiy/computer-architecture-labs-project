[bits 64]

;        rsp -> [ret]  ; ret - adres powrotu do asmloader

a        equ 4294967295
b        equ 1

         mov eax, a    ; eax = a
         mov ecx, b    ; ecx = b

;        add r/m64, r64  ; r/m64 = r/m64 + r64
         add rax, rcx    ; rax = rax + rcx = a + b

         push rax      ; rax -> stack (wynik 8-bajtowy)

;        rsp -> [rax][ret]

         call getaddr  ; push on the stack the run-time address of format and jump to getaddr
format:
         db "suma = %llu", 0xA, 0
getaddr:

;        rsp -> [format][rax][ret]

         call [rbx+3*8]  ; printf(format, rax);
         add rsp, 2*8    ; rsp = rsp + 16

;        rsp -> [ret]

         push 0          ; esp -> [00 00 00 00 00 00 00 00][ret]
         call [rbx+0*8]  ; exit(0);

; asmloader API
;
; RSP wskazuje na prawidlowy stos
; argumenty funkcji wrzucamy na stos
; RBX zawiera pointer na tablice API
;
; call [rbx + NR_FUNKCJI*8] ; wywolanie funkcji API (wskaŸniki 64-bitowe)
;
; NR_FUNKCJI:
;
; 0 - exit
; 1 - putchar
; 2 - getchar
; 3 - printf
; 4 - scanf
;
; To co funkcja zwróci jest w RAX.
; Po wywolaniu funkcji sciagamy argumenty ze stosu.
;
; https://gynvael.coldwind.pl/?id=387

%ifdef COMMENT

rbx    -> [ ][ ][ ][ ][ ][ ][ ][ ] -> exit
rbx+8  -> [ ][ ][ ][ ][ ][ ][ ][ ] -> putchar
rbx+16 -> [ ][ ][ ][ ][ ][ ][ ][ ] -> getchar
rbx+24 -> [ ][ ][ ][ ][ ][ ][ ][ ] -> printf
rbx+32 -> [ ][ ][ ][ ][ ][ ][ ][ ] -> scanf

%endif