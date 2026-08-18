# Checkpoint 07 — Stage 2: Respirando fora dos 512 bytes

Corresponde ao capítulo: [7. Stage 2: Respirando fora dos 512 bytes](/posts/bootloader-na-pratica/parte-2/4-stage-2)

## O que tem aqui

- `boot.s` / `boot.ld` — copiados sem alteração do checkpoint 06. O capítulo 7 não mexe no Stage 1.
- `stage2.s` — o Stage 2 de verdade, substituindo o placeholder: imprime status via `print_string_rm`, carrega o kernel (32 setores a partir do setor 6) pra `0x10000` via `int 0x13`, e habilita a linha A20 pela porta `0x92`. Ainda sem GDT/Protected Mode (isso é o próximo checkpoint).

  **Nota importante:** o `DL = 0x80` na leitura do kernel está fixo no código ("hardcoded"). O próprio capítulo chama atenção pra isso de propósito — o Stage 1 é cuidadoso e reaproveita o drive de boot salvo, o Stage 2 aqui não é. É simplificação pedagógica proposital, não um bug pra corrigir por conta própria.

  **Nota sobre este checkpoint especificamente:** o trecho do livro nesse ponto do capítulo é ilustrativo — mostra o Stage 2 "até aqui" no meio da explicação, sem instrução de parada no final (o texto segue direto pra `print_string_rm`, que nesse ponto seria executado sem ter sido chamado). Pra esse checkpoint rodar de forma previsível, foi adicionado um `cli`/`hlt` logo depois da mensagem de A20, comentado no próprio `stage2.s` como uma adição do checkpoint. Esse `hlt` é substituído pela transição real pra Protected Mode no checkpoint 08 — igual acontece no livro.
- `stage2.ld` — script de linkedição em `0x7E00`, mesmo formato do `boot.ld`.

## Como buildar e rodar

```bash
make
make run
```

## Onde isso te deixa

Você deve ver as mensagens de Stage 1, carregamento do kernel e A20 habilitada, e depois a máquina para (halt). É esperado — ainda não tem Protected Mode nem kernel rodando.
