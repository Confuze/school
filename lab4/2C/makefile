CC      = clang
CFLAGS  = -Wall -Wextra

program: main.o libtotient.a
	$(CC) -o $@ main.o -L. -lprimes -lm

libtotient.a: totient.o
	ar rcs $@ $^

%.o: %.c totient.h
	$(CC) $(CFLAGS) -c $< -o $@
