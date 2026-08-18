# Checkpoint 05 — O disco e o BIOS

Corresponde ao capítulo: [5. O disco e o BIOS: seu primeiro contrato](/posts/bootloader-na-pratica/parte-2/2-disk-and-bios)

## O que tem aqui

- `boot.s` — o primeiro setor de boot de verdade: zera os segmentos, arma a pilha em `0x7C00`, limpa a tela, imprime uma mensagem via BIOS (`int 0x10`) e trava. Ainda não lê nada do disco — isso começa no próximo capítulo.
  (No texto do livro esse arquivo é chamado de `stage1.s`; aqui ele se chama `boot.s` pra bater com o nome usado no repositório final do projeto — é o mesmo código, só o nome do arquivo muda.)
- `boot.ld` — script de linkedição, posiciona o código em `0x7C00`. O livro monta isso com a flag `-Ttext 0x7C00` direto na linha de comando; aqui usamos um script de linker equivalente, no mesmo formato usado pelo projeto final.

## Como buildar e rodar

```bash
make
make run     # abre no QEMU
```

Requer `as`, `ld` (binutils) e `qemu-system-i386` instalados.

## Onde isso te deixa

Se você chegou até aqui no livro e quer continuar testando localmente em vez de depender da VM do navegador (que reseta ao recarregar a página), esse é o ponto exato: um setor de boot que já roda, ainda sem carregar o Stage 2.
