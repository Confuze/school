#
# zad2.py Jan Suchanek
#

import math

print("podaj współczynniki a, b, c")
a, b, c = input().split()
a = float(a)
b = float(b)
c = float(c)

delta = b * b - 4 * a * c

if a == 0:
    if b == 0:
        if c == 0:
            print("nieskończenie wiele rozwiązań")
        else:
            print("brak rozwiązań")
    else:
        print(f"x = {-c / b:f}")
elif delta >= 0:
    d = math.sqrt(delta)
    x1 = (-b - d) / (2 * a)
    x2 = (-b + d) / (2 * a)
    if delta == 0:
        print(f"x = {x1:f}")
    else:
        print(f"x = {x1:f}")
        print("lub")
        print(f"x = {x2:f}")
else:
    print("brak rozwiązań")
