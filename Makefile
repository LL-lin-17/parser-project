CC = gcc
CFLAGS = -Wall -g

main: main.c parser.c
	$(CC) $(CFLAGS) -o main main.c parser.c

libparser.a: parser.o
	ar rcs libparser.a parser.o

parser.o: parser.c parser.h
	$(CC) $(CFLAGS) -c parser.c -o parser.o

libparser.so: parser.o
	$(CC) -fPIC -shared -o libparser.so parser.o

static_test: main.c libparser.a
	$(CC) $(CFLAGS) -o static_test main.c -L. -lparser

dynamic_test: main.c libparser.so
	$(CC) $(CFLAGS) -o dynamic_test main.c -L. -lparser -Wl,-rpath=.

clean:
	rm -f main *.o *.a *.so static_test dynamic_test core tmpfile
