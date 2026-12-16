#include "totient.h"

unsigned totient(unsigned n) {
  unsigned result = n;
  for (unsigned p = 2; p <= n / p; p += (p==2) ? 1 : 2) {
    if (n % p == 0) {
      result = result / p * (p - 1); // = result * (1 - 1/p)
      while (n % p == 0) {
        n /= p;
      }
    }
  }

  if (n > 1) result = result / n * (n - 1);

  return result;
}
