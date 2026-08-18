# Checkpoint 01 — Conhecendo o Parede de Carne

Corresponde ao capítulo: [1. Conhecendo o Parede de Carne](/posts/bootloader-na-pratica/parte-1/1-introduction)

## O que tem aqui

- `ola.s` — o primeiro programa em Assembly do livro. **Não faz parte do bootloader/kernel** que você vai construir nos capítulos seguintes: é um programa de *userspace* Linux normal, que usa `int $0x80` pra chamar syscalls (`write` e `exit`) diretamente do kernel Linux. O objetivo aqui é só aprender o fluxo de montar (`as`) e linkar (`ld`) Assembly, antes de entrar no mundo sem sistema operacional do bootloader.

## Como buildar e rodar

```bash
make
make run
```

Não precisa de QEMU nem de nada especial — roda como um programa comum no seu Linux.

## Onde isso te deixa

Se você só quer relembrar o fluxo básico de `as`/`ld` antes de seguir pro capítulo 4 (onde a coisa fica séria com Real Mode), esse é o ponto.
