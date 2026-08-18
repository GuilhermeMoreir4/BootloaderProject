# Checkpoint 04 — O mundo do Real Mode

Corresponde ao capítulo: [4. O mundo do Real Mode](/posts/bootloader-na-pratica/parte-2/1-real-mode)

## O que tem aqui

- `real-mode-demo.s` — lê o primeiro byte da memória de vídeo (`0xB8000`) e imprime o valor em hexadecimal via BIOS (`int 0x10`). **Ainda não é um setor de boot**: não tem a assinatura `0xAA55` nem os 512 bytes de padding, porque o capítulo é sobre ler memória crua, não sobre bootar de verdade (isso começa no capítulo 5).
- `real-mode-demo.ld` — script de linkedição minimalista, só pra manter o binário pequeno e sem seções extras (sem isso o `ld` inclui uma seção `.note` distante e o `.bin` fica cheio de padding).

## Como buildar

```bash
make
```

Isso só monta e linka pra `real-mode-demo.bin` — o próprio capítulo não dá instrução de "rodar" essa versão como imagem de boot (ela ainda não está pronta pra isso), então este checkpoint não tem `make run`. É pra ler e entender segmento:offset, não pra executar num emulador.

## Onde isso te deixa

Se você entendeu a fórmula `segmento * 16 + offset` e como `DS`/`ES` funcionam, está pronto pro capítulo 5, onde esse mesmo tipo de código vira, de verdade, um setor de boot.
