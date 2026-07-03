#include <stdio.h>
#include <stdlib.h>

/*
r0  r1  r2
|---|---|       
0   1   2   3   4   5   6    indeksy
1   1   2   3   5   8   13   wartości
    |---|---|
    r0  r1  r2

Przesunięcie ramki w prawo:

r0 = r1
r1 = r2
r2 = r1 + r0
*/

int fibo1(int n) {
    int r0 = 1;
    int r1 = 1;
    int r2 = 2;
    
    if (n==0) return r0;
    if (n==1) return r1;
    if (n==2) return r2;
    
    for (int i = 1; i <= n-2; i++){
        r0 = r1;
        r1 = r2;
        r2 = r1 + r0;
    }
    
    return r2;
}

/*
- dokonaj analizy wywołania fibo1(4)

  fibo1(4) = 5
  r0 = 1
  r1 = 1
  r2 = 2
  
  4 == 0 false
  4 == 1 false
  4 == 2 false

  i 
  i = 1
  1 <= 2  r0 = 1
          r1 = 2
          r2 = 2 + 1 = 3    i = 2
          
  2 <= 2  r0 = 2
          r1 = 3
          r2 = 3 + 2 = 5    i = 3
          
  3 <= 2  false 
  
  return r2 = 5
*/

/*
- narysuj graf obliczeń dla fibo1(4)

f(0)  f(1)    f(2)
         \   /  |
          f(3)  |
             \  |
              f(4)
*/

/*
r0  r1
|---|
0   1   2   3   4   5   6    indeksy
1   1   2   3   5   8   13   wartości
|   |---|
pom r0  r1

Przesunięcie ramki w prawo:

pom = r0
r0 = r1
r1 = pom + r0
*/

int fibo2(int n) {
    int r0 = 1;
    int r1 = 1;
    
    if (n==0) return r0;
    if (n==1) return r1;

    
    for (int i = 1; i <= n-1; i++){
        int pom = r0;
        r0 = r1;
        r1 = pom + r0;
    }
    
    return r1;
}
/*
- dokonaj analizy wywołania fibo2(4)

  fibo2(4) = 5
  r0 = 1
  r1 = 1
  
  4 == 0 false
  4 == 1 false

  i 
  i = 1
  1 <= 3  pom = 1
          r0 = 1
          r1 = 1 + 1 = 2    i = 2
          
  2 <= 3  pom = 1
          r0 = 2
          r1 = 1 + 2 = 3    i = 3
          
  3 <= 3  pom = 2
          r0 = 3
          r1 = 2 + 3 = 5    i = 4
          
  4 <= 3  false 
  
  return r1 = 5
  
- narysuj graf obliczeń dla fibo2(4).
f(0)     f(1)
    \   /  |
     f(2)  |
     |  \  |
     |   f(3)
     |  /
     f(4)
*/

/*
0   1   2   3   4   5   6    indeksy
1   1   2   3   5   8   13   wartosci

f(0) = 1
f(1) = 1
f(n) = f(n - 1) + f(n - 2)
*/

int fibo3(int n) {
   if (n == 0) return 1;
   if (n == 1) return 1;
   return fibo3(n-2) + fibo3(n-1);  
}

/*
* fibo1(4) = 5
  return fibo2(3) + fibo7(2) = 3 + fibo7(2) = 3 + 2 = 5
* fibo2(3) = 3
  return fibo3(2) + fibo6(1) = 2 + fibo6(1) = 2 + 1 = 3
* fibo3(2) = 2
  return fibo4(1) + fibo5(0) = 1 + fibo5(0) = 1 + 1 = 2
* fibo4(1) = 1
  return 1
* fibo5(0) = 1
  return 1
* fibo6(1) = 1
  return 1
* fibo7(2) = 2
  return fibo8(1) + fibo9(0) = 1 + fibo9(0) = 1 + 1 = 2
* fibo8(1) = 1
  retunr 1
* fibo9(0) = 1
  retunr 1
*/

/*
- narysuj graf wywołań dla fibo3(4).

                _f1(4)_
               /       \
          f2(3)         f7(2)
         / \           / \
     f3(2)  f6(1)  f8(1)  f9(0)
    / \
f4(1)  f5(0)
*/

int main() {
    printf("fibo.c\n\n");
    
    int n = 5;
    
    printf("fibo1(%u) = %u\n", n, fibo1(n));
    printf("fibo2(%u) = %u\n", n, fibo2(n));
    printf("fibo3(%u) = %u\n", n, fibo3(n));
  
    return 0;
}