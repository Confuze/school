def PrimeNumbers(n):
    sieve = [True] * (n + 1)
    i = 2
    while i * i <= n:
        if sieve[i]:
            for j in range(i * i, n + 1, i):
                sieve[j] = False
        i += 1


    count = 0
    for k in range(2, n + 1):
        if sieve[k]:
            count += 1
    return count
