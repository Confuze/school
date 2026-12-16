#
# 1.py Jan Suchanek
#

import sys

MAX_N = 1000000


def compute_sieve(s, n):
    for i in range(2, n + 1):
        s[i] = True
    for i in range(2, n + 1):
        if s[i]:
            for j in range(i*i, n + 1, i):
                s[j] = False


def count_primes(s, n):
    c = 0
    for i in range(2, n + 1):
        if s[i]:
            c += 1
    return c


def prime_numbers(n):
    sieve = [False] * (n + 1)
    compute_sieve(sieve, n)
    return count_primes(sieve, n)


try:
    n = int(input("Podaj liczbę naturalną n: "))
except (ValueError, EOFError):
    print("Błąd: podana wartość nie jest liczbą całkowitą.")
    sys.exit(1)

if n < 0:
    print("Błąd: podana liczba jest ujemna.")
    sys.exit(1)
if n > MAX_N:
    print("Błąd: podana liczba jest za duża.")
    sys.exit(1)

print(f"Liczba liczb pierwszych nie większych niż {n}: {prime_numbers(n)}")
