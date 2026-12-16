#
# zad1.py Jan Suchanek
#

print("Podaj dwie liczby")
x, y = input().split()
x = int(x)
y = int(y)

copy_x = x
copy_y = y
x = abs(x)
y = abs(y)

while y > 0:
    temp = x % y
    x = y
    y = temp

print(f"NWD({copy_x}, {copy_y}) = {x}")
