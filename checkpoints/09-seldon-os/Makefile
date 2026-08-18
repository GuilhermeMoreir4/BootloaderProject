AS = as
CC = gcc
LD = ld
QEMU = qemu-system-i386

CFLAGS = -m32 -ffreestanding -fno-pie -nostdlib -nostdinc \
         -fno-builtin -fno-stack-protector -Wall -Wextra -O2

all: os-image.bin

boot.o: boot.s
	$(AS) --32 boot.s -o boot.o

boot.bin: boot.o boot.ld
	$(LD) -m elf_i386 -T boot.ld --oformat binary boot.o -o boot.bin

stage2.o: stage2.s
	$(AS) --32 stage2.s -o stage2.o

stage2.bin: stage2.o stage2.ld
	$(LD) -m elf_i386 -T stage2.ld --oformat binary stage2.o -o stage2.bin

kernel.o: kernel.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o

kernel.bin: kernel.o kernel.ld
	$(LD) -m elf_i386 -T kernel.ld --oformat binary kernel.o -o kernel.bin

os-image.bin: boot.bin stage2.bin kernel.bin
	cat boot.bin stage2.bin kernel.bin > os-image.bin
	truncate -s 1M os-image.bin

run: os-image.bin
	$(QEMU) -drive format=raw,file=os-image.bin

clean:
	rm -f *.o *.bin

.PHONY: all run clean
