#
# zad2.py Jan Suchanek
#

import math


def is_prime(x):
    if x < 2:
        return False
    if x % 2 == 0:
        return x == 2
    limit = math.isqrt(x)
    for i in range(3, limit + 1, 2):
        if x % i == 0:
            return False
    return True


print("Podaj liczbę do sprawdzenia")
x = int(input())

if is_prime(x):
    print(f"Liczba {x} jest pierwsza")
else:
    print(f"Liczba {x} nie jest pierwsza")
