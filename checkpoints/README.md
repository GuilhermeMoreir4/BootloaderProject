# Checkpoints — SeldonOS por capítulo

Este diretório guarda um "ponto de restauração" de código pra cada capítulo (com artefato de código) do livro [Bootloader na Prática](/posts/bootloader-na-pratica). A ideia: a VM que roda no navegador do site não guarda estado entre recarregamentos de página, então se você perdeu o progresso (ou está começando uma sessão nova), pode pegar o checkpoint que bate com onde você parou e continuar localmente com `qemu-system-i386` de verdade, em vez de retranscrever o código da página inteira de novo.

## ⚠️ Isso é código de referência, não o seu progresso pessoal

Cada checkpoint tem o **código oficial do livro** naquele ponto da história — não o seu código. Se você estava no meio de um exercício próprio (um dos `Desafio`/`Prática` de cada capítulo, por exemplo implementando `memcmp` ou `print_int` do zero), esse trabalho **não está salvo em lugar nenhum aqui**. Os checkpoints te dão um lugar conhecido-bom pra *recomeçar a partir dali*, não uma forma de recuperar o que você mesmo escreveu.

## Índice

| Checkpoint | Capítulo do livro | Rota |
|---|---|---|
| [`01-introducao/`](./01-introducao) | 1. Conhecendo o Parede de Carne | `/posts/bootloader-na-pratica/parte-1/1-introduction` |
| — | 2. A oficina | `/posts/bootloader-na-pratica/parte-1/2-tooling` (sem checkpoint de código — capítulo é só tooling/comandos ilustrativos) |
| — | 3. Assembly x86 sem mistério | `/posts/bootloader-na-pratica/parte-1/3-assembly-x86` (sem checkpoint de código — capítulo de referência, sem artefato único) |
| [`04-real-mode/`](./04-real-mode) | 4. O mundo do Real Mode | `/posts/bootloader-na-pratica/parte-2/1-real-mode` |
| [`05-disco-e-bios/`](./05-disco-e-bios) | 5. O disco e o BIOS | `/posts/bootloader-na-pratica/parte-2/2-disk-and-bios` |
| [`06-stage-1/`](./06-stage-1) | 6. Stage 1: O elevador de 512 bytes | `/posts/bootloader-na-pratica/parte-2/3-stage-1` |
| [`07-stage-2/`](./07-stage-2) | 7. Stage 2: Respirando fora dos 512 bytes | `/posts/bootloader-na-pratica/parte-2/4-stage-2` |
| [`08-protected-mode/`](./08-protected-mode) | 8. A grande transição: Protected Mode | `/posts/bootloader-na-pratica/parte-2/5-protect-mode` |
| [`09-seldon-os/`](./09-seldon-os) | 9. Vida no Protected Mode | `/posts/bootloader-na-pratica/parte-3/1-seldon-os` |

Cada checkpoint tem seu próprio `README.md` com o que contém e como buildar/rodar (`make` + `make run`, requer `as`/`ld`/`gcc -m32`/`qemu-system-i386`).

## Duas observações de conteúdo (fora do escopo de corrigir aqui)

- O capítulo 3 termina prometendo um próximo capítulo sobre "o C de kernel" fechando a Parte I, mas a navegação (`ChapterNav`) pula direto pro capítulo 4 — parece uma referência solta no texto do blog. Não é algo que afeta os checkpoints, só um aviso caso você repare.
- Os arquivos da **raiz** deste repositório (fora de `checkpoints/`) são o projeto "oficial" do autor e divergem um pouco do texto do livro em alguns detalhes pequenos (ver o README do checkpoint 09 pra a lista exata). Os checkpoints seguem o texto do livro, não a raiz.
