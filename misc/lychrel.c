#include <math.h>
#include <stdio.h>

int main() {
  int n, p;
  int reverseN = 0;
  printf("Wpisz liczbę całkowitą\n");
  scanf("%d", &n);
  printf("Wpisz podstawę \n");
  scanf("%d", &p);

  int copyN = n;

  for (int i = 0; n > 0; i++) {
    printf("r before: %d, powered: %d, rem: %d\n", reverseN, (int) pow(p,i), n % p);
    reverseN = reverseN * p + (n % p);
    n = n / p;
    printf("r after: %d\n", reverseN);
  }

  if (copyN == reverseN) {
    printf("Liczba %d o podstawie %d jest palindromem", copyN, p);
  } else {
    printf("Liczba %d o podstawie %d nie jest palindromem", copyN, p);
  }
}
