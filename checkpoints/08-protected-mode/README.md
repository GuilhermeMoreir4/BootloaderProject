# Checkpoint 08 — A grande transição: Protected Mode

Corresponde ao capítulo: [8. A grande transição: Protected Mode](/posts/bootloader-na-pratica/parte-2/5-protect-mode)

## O que tem aqui

- `boot.s` / `boot.ld` — copiados sem alteração do checkpoint 07.
- `stage2.s` — a versão final e definitiva do Stage 2: além do que já tinha (mensagens, carregar kernel, A20), agora monta uma GDT plana (`gdt_null`/`gdt_code`/`gdt_data`), faz o ritual de troca pra Protected Mode (`cli`, `lgdt`, seta o bit `PE` de `CR0`, `ljmp` pro segmento de código de 32 bits), escreve "Protected Mode 32-bit ativo!" direto na memória de vídeo (`0xB8000`), e tenta chamar o kernel em `0x10000` (`call *%eax`).
- `stage2.ld` — mesmo script do checkpoint anterior.

## Como buildar e rodar

```bash
make
make run
```

**Esperado:** você vai ver as mensagens de boot, "Protected Mode 32-bit ativo!", e depois a máquina travar ou reiniciar. **Isso é esperado, não é bug** — o `call *%eax` está chamando `0x10000`, onde ainda não existe kernel nenhum (isso só é criado no próximo checkpoint). O próprio capítulo avisa disso.

## Onde isso te deixa

O bootloader (Stage 1 + Stage 2) está 100% pronto e não muda mais. Falta só uma coisa: o kernel em C que o `call *%eax` vai chamar — isso é o checkpoint 09, o projeto completo.
