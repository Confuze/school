/*
 * 2.c Jan Suchanek
 */

#include <math.h>
#include <stdio.h>
int isPrime(int x);

int main() {
  int x;
  printf("Podaj liczbę do sprawdzenia\n");
  scanf("%d", &x);
  printf("Liczba %d%s jest pierwsza\n", x, isPrime(x) ? "" : " nie");
}

int isPrime(int x) {
  if (x < 2) {
    return 0;
  }
  if (x % 2 == 0) {
    return x == 2;
  }
  int limit = (int) sqrt(x);
  for (int i = 3; i <= limit; i += 2) {
    if (x % i == 0) return 0;
  }
  return 1;
}
