#
# zad3.py Jan Suchanek
#

import sys

print("podaj liczbę do rozłożenia")
x = int(input())

if x < 2:
    if x == 1:
        print("1=1")
    else:
        print("Podaj liczbę >= 1")
    sys.exit()

print(f"{x}=", end="")

first_flag = True  # used to not print a star before the first factor
factor = 2
while factor <= x // factor:
    count = 0
    while x % factor == 0:
        x = x // factor
        count += 1

    if count > 0:
        if not first_flag:
            print("*", end="")
        print(factor, end="")
        if count > 1:
            print(f"^{count}", end="")
        first_flag = False

    if factor == 2:
        factor = 3
    else:
        factor += 2

if x > 1:
    if not first_flag:
        print("*", end="")
    print(x, end="")
print()
