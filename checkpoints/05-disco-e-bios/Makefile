AS = as
LD = ld
QEMU = qemu-system-i386

all: boot.bin

boot.o: boot.s
	$(AS) --32 boot.s -o boot.o

boot.bin: boot.o boot.ld
	$(LD) -m elf_i386 -T boot.ld --oformat binary boot.o -o boot.bin

run: boot.bin
	$(QEMU) -drive format=raw,file=boot.bin

clean:
	rm -f *.o *.bin

.PHONY: all run clean
