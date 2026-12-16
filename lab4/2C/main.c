/*
 * Lab4/2C Jan Suchanek
 */

#include "totient.h"

#include <stdlib.h>
#include <stdio.h>

int main(int argc, char* argv[]) {
  for (int i = 1; i < argc; i++) {
    unsigned arg = strtoul(argv[i], NULL, 10);
    printf("totient(%u) = %u\n", arg, totient(arg));
  }
  
  return 0;
}
