import sys

from totient import Totient

for arg in sys.argv[1:]:
    n = int(arg)
    print(f"totient({n}) = {Totient(n)}")
