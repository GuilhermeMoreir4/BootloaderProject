.code16
.globl _start
.section .text
_start:
    # Zera os segmentos de dados.
    xorw %ax, %ax
    movw %ax, %ds
    movw %ax, %es

    # Aponta DS pro segmento da memória de vídeo.
    movw $0xB800, %ax
    movw %ax, %ds

    # Lê o primeiro byte da memória de vídeo.
    movw $0, %si
    movb (%si), %al

    # Imprime o byte como dois dígitos hexadecimais.
    movb %al, %bl
    shrb $4, %al
    call print_hex_digit
    movb %bl, %al
    andb $0x0F, %al
    call print_hex_digit

    # Trava aqui pra você ver o resultado.
    cli
    hlt

print_hex_digit:
    # Recebe um valor de 0 a 15 em AL e imprime o caractere correspondente.
    cmpb $10, %al
    jb 1f
    addb $('A' - 10), %al
    jmp 2f
1:
    addb $'0', %al
2:
    movb $0x0E, %ah
    movb $0, %bh
    int $0x10
    ret
