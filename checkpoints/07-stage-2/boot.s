.code16
.globl _start
.section .text
_start:
    xorw %ax, %ax
    movw %ax, %ds
    movw %ax, %es
    movw %ax, %ss
    movw $0x7C00, %sp
    movb %dl, boot_drive

    movb $0x00, %ah
    movb $0x03, %al
    int $0x10

    movw $msg_boot, %si
    call print_string

    movb $0x02, %ah
    movb $4, %al
    movb $0, %ch
    movb $2, %cl
    movb $0, %dh
    movb boot_drive, %dl
    movw $0x7E00, %bx
    int $0x13
    jc disk_error
    cmpb $4, %al
    jne disk_error

    movw $msg_jump, %si
    call print_string
    ljmp $0x0000, $0x7E00

disk_error:
    movw $msg_disk_err, %si
    call print_string
    jmp halt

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

boot_drive:
    .byte 0
msg_boot:
    .asciz "[BOOT] Stage 1 - Boot sector carregado (0x7C00)\r\n"
msg_jump:
    .asciz "[BOOT] Stage 2 carregado em 0x7E00, saltando...\r\n"
msg_disk_err:
    .asciz "[ERRO] Falha na leitura do disco!\r\n"

.fill 510 - (. - _start), 1, 0
.word 0xAA55
