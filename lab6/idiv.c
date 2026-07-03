#include <stdio.h>
#include <stdlib.h>

int main() {
    printf("idiv.c\n\n");

    int a = -2147483648;
    int b = -3;
    
    int iloraz = a/b;
    int reszta = a%b;
    
    printf("a = %d\n", a);
    printf("b = %d\n\n", a);

    printf("iloraz = %d\n", a);
    printf("reszta = %d\n", a);


    return 0;
}