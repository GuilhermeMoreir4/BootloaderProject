.code16
.globl _stage2
.section .text
_stage2:
    movw $msg, %si
1:
    lodsb
    orb %al, %al
    jz 2f
    movb $0x0E, %ah
    int $0x10
    jmp 1b
2:
    cli
    hlt

msg:
    .asciz "Stage 2 vivo!"
