# Checkpoint 06 — Stage 1: O elevador de 512 bytes

Corresponde ao capítulo: [6. Stage 1: O elevador de 512 bytes](/posts/bootloader-na-pratica/parte-2/3-stage-1)

## O que tem aqui

- `boot.s` — o Stage 1 definitivo: além de imprimir e travar (checkpoint anterior), agora lê 4 setores do disco (a partir do setor 2) via `int 0x13` e salta pra `0x7E00` com `ljmp`. Trata erro de leitura.
  (Livro chama de `stage1.s`; aqui é `boot.s`, mesmo código, nome normalizado — ver checkpoint 05.)
- `boot.ld` — mesmo script do checkpoint anterior.
- `stage2-placeholder.s` / `stage2-placeholder.ld` — um Stage 2 **trivial e descartável**, só pra você testar se o salto do Stage 1 está funcionando antes de escrever o Stage 2 de verdade (isso acontece no próximo checkpoint). Ele só imprime "Stage 2 vivo!" e trava.

## Como buildar e rodar

```bash
make
make run
```

Você deve ver três linhas: duas do Stage 1 (`[BOOT] Stage 1...`, `[BOOT] Stage 2 carregado...`) e uma do placeholder (`Stage 2 vivo!`) — sinal de que o encadeamento Stage 1 → Stage 2 funcionou.

## Onde isso te deixa

O Stage 1 está pronto e não muda mais daqui pra frente nos próximos checkpoints. A partir do checkpoint 07, o `stage2-placeholder.s` é substituído por um `stage2.s` de verdade.
