/*
 * 1.c Jan Suchanek
 */

#include <stdio.h>
#include <stdlib.h>

int main() {
  int x, y;
  printf("Podaj dwie liczby\n");
  scanf("%d %d", &x, &y);
  int copyX = x, copyY = y;
  x = abs(x);
  y = abs(y);

  while (y > 0) {
    int temp = x % y;
    x = y;
    y = temp;
  }

  printf("NWD(%d, %d) = %d\n", copyX, copyY, x);
}
