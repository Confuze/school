#
# zad3.py Jan Suchanek
#

import sys

print("Wpisz liczbę całkowitą")
n = int(input())
print("Wpisz podstawę")
p = int(input())

copy_n = n

if p < 2:
    print("Podstawa musi być min. 2")
    sys.exit(1)

# negative n intentionally fails here
reverse_n = 0
while n > 0:
    reverse_n = reverse_n * p + n % p
    n = n // p

if copy_n == reverse_n:
    print(f"Liczba {copy_n} o podstawie {p} jest palindromem")
else:
    print(f"Liczba {copy_n} o podstawie {p} nie jest palindromem")
