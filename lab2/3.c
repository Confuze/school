/*
 * 3.c Jan Suchanek
 */

#include <stdio.h>

int main() {
  int x;
  printf("podaj liczbę do rozłożenia\n");
  scanf("%d", &x);

  if (x < 2) {
    if (x == 1) {
        printf("1=1\n");
    } else {
        printf("Podaj liczbę >= 1\n");
    }
    return 0;
  }

  printf("%d=", x);

  int firstFlag = 1; // used to not print a star before the first factor
  
  for (int factor = 2; factor <= x / factor; factor += (factor==2) ? 1 : 2) {
    int count = 0;
    while (x % factor == 0) {
      x /= factor;
      count++;
    }
    if (count > 0) {
      if (!firstFlag) {
        putchar('*');
      }
      printf("%d", factor);
      if (count > 1) {
        printf("^%d", count);
      }
      firstFlag = 0;
    }
  }

  if (x > 1) {
    if (!firstFlag) putchar('*');
    printf("%d", x);
  }
  putchar('\n');
}
