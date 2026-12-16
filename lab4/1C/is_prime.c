#include "primes.h"
#include <math.h>
#include <stdbool.h>

bool is_prime(unsigned x);

bool is_prime(unsigned x) {
  if (x < 2) {
    return false;
  }
  if (x % 2 == 0) {
    return x == 2;
  }
  unsigned limit = (unsigned) sqrt(x);
  for (unsigned i = 3; i <= limit; i += 2) {
    if (x % i == 0) return false;
  }
  return true;
}
