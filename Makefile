all: Chyler

Chyler: $(wildcard *.c *.h)
	gcc *.c -O3 -march=x86-64 -funroll-loops -o Chyler
