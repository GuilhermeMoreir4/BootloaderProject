AS = as
LD = ld
QEMU = qemu-system-i386

all: os-image.bin

boot.o: boot.s
	$(AS) --32 boot.s -o boot.o

boot.bin: boot.o boot.ld
	$(LD) -m elf_i386 -T boot.ld --oformat binary boot.o -o boot.bin

stage2-placeholder.o: stage2-placeholder.s
	$(AS) --32 stage2-placeholder.s -o stage2-placeholder.o

stage2-placeholder.bin: stage2-placeholder.o stage2-placeholder.ld
	$(LD) -m elf_i386 -T stage2-placeholder.ld --oformat binary stage2-placeholder.o -o stage2-placeholder.bin

os-image.bin: boot.bin stage2-placeholder.bin
	cat boot.bin stage2-placeholder.bin > os-image.bin
	truncate -s 1474560 os-image.bin

run: os-image.bin
	$(QEMU) -drive format=raw,file=os-image.bin

clean:
	rm -f *.o *.bin

.PHONY: all run clean
