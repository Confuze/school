#include "totient.h"

unsigned totient(unsigned n) {
  unsigned result = n;
  for (unsigned p = 2; p <= n / p; p += (p==2) ? 1 : 2) {
    int count = 0;
    while (n % p == 0) {
      n /= p;
      count++;
    }
    if (count > 0) {
      result = result / p * (p - 1); // = result * (1 - 1/p)
    }
  }

  if (n > 1) result = result / n * (n - 1);

  return result;
}
