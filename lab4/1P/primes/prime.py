def Prime(n):
    primes = []
    i = 2
    while len(primes) < n:
        divided = False
        for p in primes:
            if p * p > i:
                break
            if i % p == 0:
                divided = True
                break
        if not divided:
            primes.append(i)
        i += 1
    return primes[-1]
