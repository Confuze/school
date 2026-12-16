/*
 * 1.c Jan Suchanek
 */

#include <stdio.h>
#include <stdlib.h>

int nwd(int x, int y);

int main() {
  int x, y;
  printf("Podaj dwie liczby\n");
  scanf("%d %d", &x, &y);

  int result = nwd(x, y);

  printf("NWD(%d, %d) = %d\n", x, y, result);
}

int nwd(int x, int y) {
  x = abs(x);
  y = abs(y);

  while (y > 0) {
    int temp = x % y;
    x = y;
    y = temp;
  }

  return x;
}
