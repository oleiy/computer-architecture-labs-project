#include <stdio.h>
#include <stdlib.h>
#include <math.h>


 /*
 0  1  2  3
[2][2][1][1] = 2*256^0 + 2*256^1 + 1*256^2 + 1*256^3 = 16843266

 w(x) = 1 + 2x + 3x^2 + 4x^3
 */

 
int polinomial(unsigned char *p, int n) {
    unsigned int sum = 0;
    
    for (int i = 0; i < n; i++) {
        sum += *(p + i) * pow(256, i);    
    }
    
    return sum;
}


int main() {
    printf("number.c\n\n");

    char x[] = {1,2,3,4};
    
    int n = sizeof(x);
    
    printf("number(%p, %d) = %d\n", x, n, polinomial(x, n));
    
    return 0;
}