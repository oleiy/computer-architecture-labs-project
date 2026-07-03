#include <stdio.h>

int main() {

    const unsigned int a = 4294967295;
    const unsigned int b = 1;

    unsigned long long suma = (unsigned long long)a + b;

    printf("a = %u\n", a);
    printf("b = %u\n", b);
    printf("\nsuma = %llu\n", suma);

    return 0;
}