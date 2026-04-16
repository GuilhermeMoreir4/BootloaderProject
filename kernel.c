#define VGA_WIDTH  80
#define VGA_HEIGHT 25
#define VGA_MEMORY ((unsigned short *)0xB8000)

typedef unsigned char  u8;
typedef unsigned short u16;
typedef unsigned int   u32;

static int row = 0;
static int col = 0;
static u8 color;
static u16 *vga;

static u8 make_color(u8 fg, u8 bg) {
    return fg | (bg << 4);
}

static u16 make_entry(char c, u8 attr) {
    return (u16)c | ((u16)attr << 8);
}

void clear(void) {
    vga = VGA_MEMORY;
    for (int i = 0; i < VGA_WIDTH * VGA_HEIGHT; i++) {
        vga[i] = make_entry(' ', color);
    }
    row = 0;
    col = 0;
}

void putc(char c) {
    if (c == '\n') {
        col = 0;
        row++;
    } else {
        vga[row * VGA_WIDTH + col] = make_entry(c, color);
        col++;
    }
    if (col >= VGA_WIDTH) {
        col = 0;
        row++;
    }
}

void print(const char *s) {
    while (*s) {
        putc(*s++);
    }
}

void set_color(u8 fg, u8 bg) {
    color = make_color(fg, bg);
}

__attribute__((section(".text.kernel_main"))) void kernel_main(void) {
    vga = VGA_MEMORY;
    color = make_color(10, 0);
    clear();

    set_color(14, 1);
    print("  SeldonOS Bootloader v0.1                                                        ");
    print("  TCC - IF Goiano Campus Morrinhos                                               ");

    set_color(10, 0);
    print("\n");
    print("[OK] Kernel carregado com sucesso\n");
    print("[OK] Protected Mode 32-bit ativo\n");
    print("[OK] VGA text mode 80x25\n\n");

    set_color(15, 0);
    print("Boot process:\n");
    set_color(7, 0);
    print("  1. BIOS POST -> carregou MBR (512B) em 0x7C00\n");
    print("  2. Stage 1 carregou Stage 2 do disco\n");
    print("  3. Stage 2 carregou kernel para 0x10000\n");
    print("  4. A20 line habilitada\n");
    print("  5. GDT configurada (flat memory model)\n");
    print("  6. CR0.PE setado -> Protected Mode\n");
    print("  7. Kernel em C assumiu o controle\n\n");

    set_color(13, 0);
    print(">> bootloader.blog\n");

    for (;;) {
        __asm__ __volatile__("hlt");
    }
}