#include "primes.h"

#include <stdbool.h>
#include <limits.h>

// with higher numbers, stack gets filled and program crashes
#define MAX_N 1000000

static void compute_sieve(bool s[], unsigned n);
static unsigned count_primes(bool s[], unsigned n);

unsigned prime_numbers(unsigned n) {
  bool sieve[n+1];
  compute_sieve(sieve, n);
  return count_primes(sieve, n);
}

static void compute_sieve(bool s[], unsigned n) {
  unsigned i,j;
  for (i = 2; i <= n; i++) s[i] = true;
  for (i = 2; i <= n / i; i++) {
    if (s[i]) {
      for(j=i*i; j <= n; j +=i) {
        s[j] = false;
      }
    }
  }
}

static unsigned count_primes(bool s[], unsigned n) {
  unsigned i, c = 0;
  for(i = 2; i <= n; i++) {
    if (s[i]) c++;
  }
  return c;
}
