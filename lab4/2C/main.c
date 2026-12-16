/*
 * Lab4/2C Jan Suchanek
 */

#include "totient.h"

#include <stdlib.h>
#include <stdio.h>

int main(int argc, char* argv[]) {
  for (int i = 1; i < argc; i++) {
    int arg = atoi(argv[i]);
    printf("totient(%d) = %d\n", arg, totient(arg));
  }
  
  return 0;
}
