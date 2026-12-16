/*
 * 3.c Jan Suchanek
 */

#include <stdio.h>

int main() {
  int n, p;
  long long reverseN = 0;
  printf("Wpisz liczbę całkowitą\n");
  scanf("%d", &n);
  printf("Wpisz podstawę \n");
  scanf("%d", &p);

  int copyN = n;

  if (p < 2) {
    printf("Podstawa musi być min. 2");
    return 1;
  }

  // negative n intentionally fails here
  while (n > 0) {
    reverseN = reverseN * p + (n % p);
    n = n / p;
  }

  if (copyN == reverseN) {
    printf("Liczba %d o podstawie %d jest palindromem\n", copyN, p);
  } else {
    printf("Liczba %d o podstawie %d nie jest palindromem\n", copyN, p);
  }
}
