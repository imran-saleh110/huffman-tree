flags := -Wall -std=c99 -O2 -I.
ldflags :=

.PHONY: all clean

all: huffman

huffman: huffman.o
	@gcc $(flags) $^ -o $@ $(ldflags)

huffman.o: huffman.c huffman.h
	@gcc $(flags) -c $<

clean:
	@rm -f *.o huffman
