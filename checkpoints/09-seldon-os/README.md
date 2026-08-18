# Checkpoint 09 — Vida no Protected Mode (SeldonOS completo)

Corresponde ao capítulo: [9. Vida no Protected Mode](/posts/bootloader-na-pratica/parte-3/1-seldon-os)

## O que tem aqui

- `boot.s` / `boot.ld` / `stage2.s` / `stage2.ld` — copiados sem alteração do checkpoint 08.
- `kernel.c` — o kernel mínimo em C, montado seguindo a progressão do capítulo: `print_at` (imprime string numa posição/cor da tela), `clear_screen` (limpa a tela antes de tudo), e `kmain` (ponto de entrada, chamado pelo `call *%eax` do Stage 2) chamando os dois.
- `kernel.ld` — linker script simples: `ENTRY(kmain)`, código carregado em `0x10000`.

Esse é o projeto completo: BIOS → Stage 1 → Stage 2 → Protected Mode → kernel em C rodando.

## Como buildar e rodar

```bash
make
make run
```

Requer `as`, `ld`, `gcc` (com suporte a `-m32`) e `qemu-system-i386`.

## ⚠️ Sobre a raiz deste repositório

Os arquivos na **raiz** deste repositório (`boot.s`, `stage2.s`, `kernel.c`, etc., fora de `checkpoints/`) são o "projeto oficial" do autor, e **não são idênticos** ao que está aqui. Esse checkpoint segue fielmente o texto do livro; a raiz do repo divergiu um pouco dele com o tempo. Diferenças conhecidas:

- `stage2.s` da raiz imprime a mensagem de A20 duas vezes (antes e depois da checagem), e o descritor `gdt_data` tem limite `0xFFF` em vez de `0xFFFF` (parece um typo, o `gdt_code` usa `0xFFFF`). O texto do livro (e este checkpoint) não têm essas duas particularidades.
- `kernel.c` da raiz é uma implementação diferente (mesma ideia — driver de texto VGA mínimo —, mas com outros nomes de função: `kernel_main` em vez de `kmain`, `print`/`putc`/`clear`/`set_color` em vez de `print_at`/`clear_screen`, banner diferente).

Nenhuma das duas é "errada" — são só duas versões diferentes do mesmo projeto. Este checkpoint prioriza bater com o que você leu no livro.

## Onde isso te deixa

Esse é o fim da jornada do livro (por enquanto). Se você chegou até aqui, tem um SeldonOS funcional: ele boota, transita de Real Mode pra Protected Mode, e roda um kernel em C que faz I/O de vídeo sozinho. Os próximos passos (interrupções, memória, shell, teclado, disco) ainda não têm checkpoint — são "o SO é uma jornada que continua".
