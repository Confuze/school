#
# zad1.py Jan Suchanek
#

def gcd(x, y):
    x = abs(x)
    y = abs(y)
    while y > 0:
        temp = x % y
        x = y
        y = temp
    return x


print("Podaj dwie liczby")
x, y = input().split()
x = int(x)
y = int(y)

print(f"NWD({x}, {y}) = {gcd(x, y)}")
