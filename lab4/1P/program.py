import sys

from primes import IsPrime, Prime, PrimeNumbers

if len(sys.argv) != 3:
    print("Użycie: python program <pn|pr|ip> <liczba>", file=sys.stderr)
    sys.exit(1)

command = sys.argv[1]
n = int(sys.argv[2])

if command == "pn":
    print(PrimeNumbers(n))
elif command == "pr":
    print(Prime(n))
elif command == "ip":
    print(IsPrime(n))
else:
    print("Nieznana komenda:", command, file=sys.stderr)
    sys.exit(1)
