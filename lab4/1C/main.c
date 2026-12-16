#include "primes.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char* argv[]) {
  if (argc != 3) {
    fprintf(stderr, "Użycie: %s <pn|pr|ip> <liczba>\n", argv[0]);
    return 1;
  }

  // atoi would be signed
  unsigned x = strtoul(argv[2], NULL, 10);
  char* cmd = argv[1];

  if (strcmp(cmd, "pn") == 0) {
    printf("%u\n", prime_numbers(x));
  } else if (strcmp(cmd, "pr") == 0) {
    printf("%u\n", prime(x));
  } else if (strcmp(cmd, "ip") == 0) {
    printf("%s\n", is_prime(x) ? "true" : "false");
  } else printf("nieznana funkcja\n");
  
  return 0;
}
