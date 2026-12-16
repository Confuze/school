def Totient(n):
    result = n
    p = 2
    while p * p <= n:
        if n % p == 0:
            result = result // p * (p - 1)
            while n % p == 0:
                n //= p
        if p == 2:
            p = 3
        else:
            p += 2
    if n > 1:
        result = result // n * (n - 1)
    return result
