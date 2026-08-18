AS = as
LD = ld

all: ola

ola.o: ola.s
	$(AS) --32 ola.s -o ola.o

ola: ola.o
	$(LD) -m elf_i386 ola.o -o ola

run: ola
	./ola

clean:
	rm -f ola.o ola

.PHONY: all run clean
