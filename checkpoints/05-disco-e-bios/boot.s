.code16
.globl _start
.section .text
_start:
    xorw %ax, %ax
    movw %ax, %ds
    movw %ax, %es
    movw %ax, %ss
    movw $0x7C00, %sp

    movb $0x00, %ah
    movb $0x03, %al
    int $0x10

    movw $msg_hello, %si
    call print_string

halt:
    cli
    hlt
    jmp halt

print_string:
    pusha
1:
    lodsb
    orb %al, %al
    jz 2f
    movb $0x0E, %ah
    movb $0, %bh
    int $0x10
    jmp 1b
2:
    popa
    ret

msg_hello:
    .asciz "Olá do meu primeiro bootloader!"

.fill 510 - (. - _start), 1, 0
.word 0xAA55
