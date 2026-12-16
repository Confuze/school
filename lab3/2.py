#
# 2.py Jan Suchanek
#

import sys


def coefficient(n, k):
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)

    # Python ints never overflow, so no MAX_N needed here
    row = [0] * (k + 1)
    row[0] = 1
    for i in range(1, n + 1):
        # j goes from min(i, k) down to 1 (step -1, stops before 0)
        for j in range(min(i, k), 0, -1):
            row[j] += row[j - 1]

    return row[k]


n = int(input("Wprowadź naturalne n: "))
if n < 0:
    print("n jest ujemne")
    sys.exit(1)
k = int(input("Wprowadź naturalne k: "))

print(f"Współczynnik Newtona to: {coefficient(n, k)}")
