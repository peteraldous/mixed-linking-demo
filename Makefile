run: mixed
	LD_LIBRARY_PATH=lib/:$$LD_LIBRARY_PATH ./mixed

mixed: mixed.c static.o
	gcc -Llib/ -o mixed mixed.c static.o -lshared

static.o: static.c static.h
	gcc -o static.o static.c -c

.PHONY: original
original: shared.c shared.h
	mkdir -p lib
	gcc -shared -o lib/libshared.so shared.c

.PHONY: alternate
alternate: shared2.c shared.h
	mkdir -p lib
	gcc -shared -o lib/libshared.so shared2.c

.PHONY: clean
clean:
	rm -r mixed static.o lib
