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

    movw $msg_gdt, %si
    call print_string_rm

    cli
    lgdt gdt_descriptor

    movl %cr0, %eax
    orl $0x01, %eax
    movl %eax, %cr0

    ljmp $0x08, $protected_mode_start


.align 8
gdt_start:

gdt_null:
    .quad 0

gdt_code:
    .word 0xFFFF
    .word 0x0000
    .byte 0x00
    .byte 0x9A
    .byte 0xCF
    .byte 0x00

gdt_data:
    .word 0xFFF
    .word 0x0000
    .byte 0x00
    .byte 0x92
    .byte 0xCF
    .byte 0x00

gdt_end:

gdt_descriptor:
    .word gdt_end - gdt_start - 1
    .long gdt_start


.code32

protected_mode_start:
    movw $0x10, %ax
    movw %ax, %ds
    movw %ax, %es
    movw %ax, %fs
    movw %ax, %gs
    movw %ax, %ss
    movl $0x90000, %esp

    movl $0xB8000, %edi
    addl $(6 * 160), %edi
    movl $msg_pm, %esi
    movb $0x0A, %ah

1:
    lodsb
    orb %al, %al
    jz 2f
    movw %ax, (%edi)
    addl $2, %edi
    jmp 1b

2:
    movl $0x10000, %eax
    call *%eax

    cli
    hlt
    jmp 2b

.code16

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
msg_gdt:
    .asciz "[BOOT] GDT carregada, entrando em Protected Mode...\r\n"
msg_disk_err_s2:
    .asciz "[ERRO] Falha ao carregar kernel!\r\n"

.code32
msg_pm:
    .asciz "[PM32] Protected Mode 32-bit ativo!"

.fill 2048 - (. - _stage2_entry), 1, 0