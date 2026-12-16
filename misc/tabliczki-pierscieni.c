#include <stdio.h>

void printTable(int n);

int main() {
  printTable(5);
  putchar('\n');
  printTable(6);
}

void printTable(int n) {
  for (int i = -1; i < n; i++) {
    for (int j = -1; j < n; j++) {
      if (i == -1) {
        if (j == -1) putchar ('_');
        else printf("%d", j);
      } else if (j == -1) {
        printf("%d", i);
      } else {
        printf("%d", (i * j) % n);
      }
      if (j != n - 1) putchar(' ');
    }
    putchar('\n');
  }
}
