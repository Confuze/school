#
# 3.py Jan Suchanek
#

import sys


def nth_prime(n):
    primes = [0] * n
    count = 0

    i = 2
    while count < n:
        divided = False
        j = 0
        while j < count and not divided and primes[j] * primes[j] <= i:
            if i % primes[j] == 0:
                divided = True
            j += 1

        if not divided:
            primes[count] = i
            count += 1

        i += 1

    return primes[count - 1]


n = int(input("Podaj liczbę naturalną n: "))
if n < 1:
    print("n musi być >= 1")
    sys.exit(1)

print(f"{n}-ta liczba pierwsza to: {nth_prime(n)}")
