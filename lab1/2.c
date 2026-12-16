/*
 * 2.c Jan Suchanek
 */

#include <stdio.h>
#include <math.h>

int main() {
  float a, b, c;
  printf("podaj współczynniki a, b, c\n");
  scanf("%f %f %f", &a, &b, &c);
  
  float delta = b * b - 4 * a * c;

  if (a == 0) {
    if (b == 0) {
      if (c == 0) {
        printf("nieskończenie wiele rozwiązań\n");
      } else {
        printf("brak rozwiązań\n");
      }
    } else {
      printf("x = %f", -c / b);
    }
  } else if (delta >= 0) {
    float d = sqrt(delta);
    float x1 = (-b - d)/(2*a);
    float x2 = (-b + d)/(2*a);
    if (delta == 0) {
      printf("x = %f\n", x1);
    } else {
      printf("x = %f\nlub\nx = %f\n", x1, x2);
    }
  } else {
    printf("brak rozwiązań\n");
  }
}
