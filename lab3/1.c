/*
 * 1.c Jan Suchanek
 */

#include <stdbool.h>
#include <stdio.h>
#include <limits.h>

// with higher numbers, stack gets filled and program crashes
#define MAX_N 1000000

void compute_sieve(bool s[], int n);
int count_primes(bool s[], int n);
int primenumbers(int n);

int main() {
  long long n;
  printf("Podaj liczbę naturalną n: ");
  int correct = scanf("%lld", &n);
  if (correct != 1) {
    printf("Błąd: podana wartość nie jest liczbą całkowitą.\n");
    return 1;
  } else if (n < 0) {
    printf("Błąd: podana liczba jest ujemna.\n");
    return 1;
  } else if (n > MAX_N) {
    printf("Błąd: podana liczba jest za duża.\n");
    return 1;
  }
  printf("Liczba liczb pierwszych nie większych niż %d: %d\n", (int) n, primenumbers((int) n));
}

void compute_sieve(bool s[], int n) {
  int i,j;
  for (i = 2; i <= n; i++) s[i] = true;
  for (i = 2; i <= n; i++) {
    if (s[i]) {
      for(j=i*i; j <= n; j +=i) {
        s[j] = false;
      }
    }
  }
}

int count_primes(bool s[], int n) {
  int i, c = 0;
  for(i = 2; i <= (int) n; i++) {
    if (s[i]) c++;
  }
  return c;
}

int primenumbers(int n) {
  bool sieve[n+1];
  compute_sieve(sieve, n);
  return count_primes(sieve, n);
}
