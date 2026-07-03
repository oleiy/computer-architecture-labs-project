#include <stdio.h>   // funkcje wejscia i wyjscia

/*
Funkcja ta sluzy do walidacji danych wejsciowych:
- odczytuje jedna dodatnia liczbe calkowita
- parametr nazwa okresla, czy wypisujemy "a = ", czy "b = "
*/
int czytaj(char nazwa) {

    int liczba;  // odczytana liczba
    int ok;      // wynik funkcji scanf
    int znak;    // znak usuwany z bufora wejscia

    /*
    while(1) oznacza petle nieskonczona,
    poniewaz nie wiemy ile razy uzytkownik poda bledne dane
    */
    while (1) {

        printf("%c = ", nazwa);  // komunikat do wpisania liczby a lub b

        /*
        Jezeli uzytkownik poda poprawna liczbe, np. 12:
        ok == 1, liczba == 12

        Jezeli poda np. litere:
        ok == 0, poniewaz nie udalo sie odczytac liczby
        */
        ok = scanf("%d", &liczba);

        // Czy scanf poprawnie odczytal liczbe ORAZ czy liczba jest wieksza od 0
        if (ok == 1 && liczba > 0) {
            return liczba;  // wyjscie z petli po podaniu poprawnych danych
        }

        /*
        Czyszczenie bufora po blednym odczycie, np. po wpisaniu liter.
        Bez tego program wpadal w nieskonczona petle.
        Petla usuwa znaki az napotka Enter ('\n').
        */
        while ((znak = getchar()) != '\n' && znak != EOF) {
        }
    }
}

// Funkcja oblicza najwiekszy wspolny dzielnik dwoch liczb
// przy pomocy algorytmu Euklidesa.
int nwd(int a, int b) {

    // Petla dziala dopoki b jest rozne od zera
    while (b != 0) {

        int pom = b;  // zapamietanie aktualnej wartosci b

        b = a % b;    // obliczenie reszty z dzielenia a przez b
        a = pom;      // przesuniecie wartosci b do a
    }

    return a;  // po zakonczeniu petli w a znajduje sie NWD
}

// Funkcja oblicza najmniejsza wspolna wielokrotnosc
// korzystajac ze wzoru: NWW(a,b) = (a * b) / NWD(a,b)
int nww(int a, int b) {
    return (a * b) / nwd(a, b);
}

// Funkcja glowna programu
int main() {

    int a;  // deklaracja zmiennej liczby a
    int b;  // deklaracja zmiennej liczby b

    a = czytaj('a');  // odczytanie wartosci a od uzytkownika
    b = czytaj('b');  // odczytanie wartosci b od uzytkownika

    printf("\n");  // przejscie do nowej linii

    printf("nww(%d,%d) = %d\n", a, b, nww(a, b));  // wypisanie wyniku

    return 0;
}

/*
Przykladowy przebieg programu:

a = 18
b = 24

main:
a = czytaj('a') = 18
b = czytaj('b') = 24

nww(18, 24):
nww = 18 * 24 / nwd(18, 24)

nwd(18, 24):
a = 18, b = 24
pom = 24
b = 18 % 24 = 18
a = 24

a = 24, b = 18
pom = 18
b = 24 % 18 = 6
a = 18

a = 18, b = 6
pom = 6
b = 18 % 6 = 0
a = 6

nwd(18, 24) = 6

nww(18, 24) = 18 * 24 / 6
nww(18, 24) = 432 / 6
nww(18, 24) = 72

Wynik:
nww(18,24) = 72
*/