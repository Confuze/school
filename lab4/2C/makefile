CC      = clang
CFLAGS  = -Wall -Wextra

program: main.o libprimes.a
	$(CC) -o $@ main.o -L. -lprimes -lm

libprimes.a: totient.o
	ar rcs $@ $^

%.o: %.c totient.h
	$(CC) $(CFLAGS) -c $< -o $@
