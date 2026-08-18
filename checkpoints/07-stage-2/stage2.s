.code16
.globl _stage2_entry
.section .text
_stage2_entry:
    movw $msg_stage2, %si
    call print_string_rm

    movw $msg_loading, %si
    call print_string_rm

    movw $0x1000, %ax
    movw %ax, %es
    xorw %bx, %bx
    movb $0x02, %ah
    movb $32, %al
    movb $0, %ch
    movb $6, %cl
    movb $0, %dh
    movb $0x80, %dl
    int $0x13
    jc disk_error_s2

    xorw %ax, %ax
    movw %ax, %es

    movw $msg_kernel_loaded, %si
    call print_string_rm

    movw $msg_a20, %si
    call print_string_rm

    inb $0x92, %al
    testb $0x02, %al
    jnz a20_done
    orb $0x02, %al
    andb $0xFE, %al
    outb %al, $0x92
a20_done:
    movw $msg_a20, %si
    call print_string_rm

    # Checkpoint 07 termina aqui: capítulo 7 ainda não chega na transição pra
    # Protected Mode (isso é o checkpoint 08). O `cli`/`hlt` abaixo NÃO está no
    # texto do livro nesse ponto — foi adicionado só pra esse checkpoint parar
    # de forma previsível em vez de cair direto no código de `print_string_rm`
    # que vem a seguir no arquivo.
    cli
    hlt
    jmp .

print_string_rm:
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

disk_error_s2:
    movw $msg_disk_err_s2, %si
    call print_string_rm
    cli
    hlt
    jmp disk_error_s2

msg_stage2:
    .asciz "[BOOT] Stage 2 iniciado (0x7E00)\r\n"
msg_loading:
    .asciz "[BOOT] Carregando kernel para 0x10000...\r\n"
msg_kernel_loaded:
    .asciz "[BOOT] Kernel carregado (32 setores)\r\n"
msg_a20:
    .asciz "[BOOT] A20 line habilitada\r\n"
msg_disk_err_s2:
    .asciz "[ERRO] Falha ao carregar kernel!\r\n"

.fill 2048 - (. - _stage2_entry), 1, 0
