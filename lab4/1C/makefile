CC      = clang
CFLAGS  = -Wall -Wextra
LIBOBJS = is_prime.o prime.o prime_numbers.o

program: main.o libprimes.a
	$(CC) -o $@ main.o -L. -lprimes -lm

libprimes.a: $(LIBOBJS)
	ar rcs $@ $^

%.o: %.c primes.h
	$(CC) $(CFLAGS) -c $< -o $@
