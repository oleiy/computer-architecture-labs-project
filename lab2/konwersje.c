#include <stdio.h>
#include <stdlib.h>

/*
  jaką maksymalną liczbę binarną można zapisać na liczbie dziesiętnej typu int?

  UINT_MAX = 4294967295
  UBIN_MAX = 1111111111

  jaka jest wartość dziesiętna maksymalnej liczby binarnej zapisanej na liczbie dziesiętnej typu int?
             
             9876543210                      
  UBIN_MAX = 1111111111 + 1 - 1 = 2^10 - 1 = 1024 - 1 = 1023
*/

/*
  11 / 2 = 5 r0 = 1
  5 / 2 = 2  r1 = 1
  2 / 2 = 1  r2 = 0
  1 / 2 = 0  r3 = 1

       3210    
  11 = 1011 = 1*10^0 + 1*10^1 + 0*10^2 + 1*10^3
*/

int dec2bin(int x) {  // na liczbie dziesiętnej
    int sum = 0;
    int pow = 1;
    
    while (x > 0) {
        sum = sum + x%2 * pow;
        
        x = x / 2;
        
        pow = pow * 10;
    }

    return sum;
}

int dec2bin2(int x) {
	int sum = 0;
	int pow = 1;
	
	while (x > 0) {
		sum = sum + x%2 * pow;
		
		x = x / 2;
		
		pow = pow * 8;
	}
	
	return sum;
}

int bin2dec(int x) {
	int sum = 0;
	int pow = 1;
	
	while (x > 0){
		int num = x % 10;
		
		sum = sum + (num * pow);
		
		x = x / 10;
		
		pow = pow * 2;
	}
	return sum;
}

void dec2byte(unsigned int x){
	unsigned char *b = (unsigned char*)&x;
	for (int i = 0; i < 4; i++){
		printf("Bajt %d: adres = %p, wartosc = %02X\n", i, (void*)(b + i), *(b + i));
    }
    printf("\n");
}

int main() {
    printf("konwersje.c\n\n");

	printf("dec2bin:\n");
    printf("%d\n", dec2bin(11));
    
    printf("dec2bin2:\n");
    printf("%d\n", dec2bin2(18));
    
    printf("bin2dec:\n");
    printf("%d\n", bin2dec(10101));
    
	printf("dec2byte(2121):\n");
    dec2byte(2121);

    
    return 0;
}