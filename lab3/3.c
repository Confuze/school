/*
 * 3.c Jan Suchanek
 */

#include <stdio.h>

int nthPrime(int x);

int main() {
  int n;
  printf("Podaj liczbę naturalną n >= 1: ");
  scanf("%d", &n);
  if (n < 1) {
    printf("n jest za małe\n");
    return 1;
  }
  printf("%d-ta liczba pierwsza to: %d\n", n, nthPrime(n));
}

int nthPrime(int n) {
  int primes[n];
  int count = 0;

  int i = 2;
  while (count < n) {
    int divided = 0;
    for (int j = 0; j < count && divided == 0 && primes[j] <= i / primes[j]; j++) {
      if (i % primes[j] == 0) divided = 1;
    }

    if (divided == 0) {
      primes[count] = i;
      count++;
    }

    i++; // could make it faster by starting from i = 3 and incrementing by 2
  }

  return primes[count - 1];
}
