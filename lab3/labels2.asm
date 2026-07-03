         [bits 32]

;        esp -> [ret]  ; ret - adres powrotu do asmloader

_1f0100   call _1f0107  ; push on the stack the return address _addr2 and jump to _addr4

_1f0105   nop  ; no operation

;        esp -> [ret]

_1f0106   ret  ; return to asmloader

_1f0107   nop  ; no operation

;        esp -> [_1f0105][ret]

_1f0108   ret  ; return to _1f0105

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