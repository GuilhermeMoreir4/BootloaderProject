AS = as
LD = ld

all: real-mode-demo.bin

real-mode-demo.o: real-mode-demo.s
	$(AS) --32 real-mode-demo.s -o real-mode-demo.o

real-mode-demo.bin: real-mode-demo.o real-mode-demo.ld
	$(LD) -m elf_i386 -T real-mode-demo.ld --oformat binary real-mode-demo.o -o real-mode-demo.bin

clean:
	rm -f *.o *.bin

.PHONY: all clean
