#define VGA_BUFFER ((volatile unsigned short*) 0xB8000)
#define VGA_WIDTH 80
#define VGA_HEIGHT 25

#define COLOR(fg, bg) (((bg) << 4) | (fg))
#define ENTRY(c, attr) (((unsigned short)(attr) << 8) | (unsigned char)(c))

void print_at(int row, int col, const char* str, unsigned char attr) {
    int offset = row * VGA_WIDTH + col;
    for (int i = 0; str[i] != '\0'; i++) {
        VGA_BUFFER[offset + i] = ENTRY(str[i], attr);
    }
}

void clear_screen(unsigned char attr) {
    for (int i = 0; i < VGA_WIDTH * VGA_HEIGHT; i++) {
        VGA_BUFFER[i] = ENTRY(' ', attr);
    }
}

void kmain(void) {
    clear_screen(0x07);

    print_at(5, 28, "Bem-vindo ao SeldonOS", COLOR(0x0F, 0x00));
    print_at(7, 25, "Hello from Protected Mode!", COLOR(0x0A, 0x00));
    print_at(9, 26, "Kernel rodando em 0x10000", COLOR(0x07, 0x00));

    while (1) {
        __asm__ __volatile__("hlt");
    }
}
