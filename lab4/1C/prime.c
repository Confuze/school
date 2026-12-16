#include "primes.h"

unsigned prime(unsigned x);

unsigned prime(unsigned n) {
  unsigned primes[n];
  unsigned count = 0;

  unsigned i = 2;
  while (count < n) {
    int divided = 0;
    for (unsigned j = 0; j < count && divided == 0 && primes[j] <= i / primes[j]; j++) {
      if (i % primes[j] == 0) divided = 1;
    }

    if (divided == 0) {
      primes[count] = i;
      count++;
    }

    i++;
  }

  return primes[count - 1];
}
