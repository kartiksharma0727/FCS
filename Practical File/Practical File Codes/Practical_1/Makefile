CC = gcc
CFLAGS = -Wall -Wextra
OBJECTS = main.o add.o sub.o mul.o

.PHONY: all clean
all: test.exe

test.exe: $(OBJECTS)
	$(CC) $(CFLAGS) -o $@ $(OBJECTS)

main.o: main.c calc.h
	$(CC) $(CFLAGS) -c main.c

add.o: add.c calc.h
	$(CC) $(CFLAGS) -c add.c

sub.o: sub.c calc.h
	$(CC) $(CFLAGS) -c sub.c

mul.o: mul.c calc.h
	$(CC) $(CFLAGS) -c mul.c

clean:
	rm -f $(OBJECTS) test.exe
