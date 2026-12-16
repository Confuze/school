/*
 * 2.c Jan Suchanek
 */

#include <stdio.h>
#include <limits.h>

// beyond this n, unsigned long long overflows
#define MAX_N 67

unsigned long long coefficient(unsigned n, unsigned k);

int main() {
  unsigned n, k;
  printf("Wprowadź naturalne n: ");
  scanf("%u", &n);
  if (n > MAX_N) {
    printf("n jest za duże (lub ujemne)\n");
    return 1;
  }
  printf("Wprowadź naturalne k: ");
  scanf("%u", &k);

  printf("Współczynnik Newtona to: %llu\n", coefficient(n, k));
}

unsigned long long coefficient(unsigned n, unsigned k) {
  if (k > n) return 0;
  if (k > n - k) k = n - k;

  unsigned long long row[MAX_N + 1] = {1};
  for (unsigned i = 1; i <= n; i++)
    for (unsigned j = (i < k ? i : k); j >= 1; j--)
      row[j] += row[j - 1];

  return row[k];
}
