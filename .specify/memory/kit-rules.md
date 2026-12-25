# Regras do kit SDD

Valem para todos os comandos `/sdd-*`. Ficam só aqui: para mudar uma regra, edite este arquivo.

## Regra de perguntas

Toda dúvida, confirmação ou decisão do usuário é feita com `AskUserQuestion`, nunca como pergunta solta no texto.

- Dê de 2 a 4 opções concretas, cada uma com o que ela implica. A recomendada vem primeiro, marcada "(Recomendado)".
- O campo livre "Outro" sempre fica disponível. Se a ferramenta não existir, numere as opções e termine com "Outro: digite o que você prefere".
- Perguntas de sim ou não também seguem a regra.
- Uma resposta vaga em "Outro" pede nova pergunta, até a decisão ficar clara.

## Dúvida bloqueia

Se algo admite mais de uma interpretação e isso muda o resultado, pare e pergunte. Não suponha e siga. O que dá para descobrir lendo o projeto não é pergunta: vá ler.

## Idioma

- **Inglês**: código, comentários, arquivos, pastas, branches, tabelas, colunas, chaves de configuração e mensagens de commit.
- **Português**: textos exibidos ao usuário final e os documentos do fluxo (`spec.md`, `plan.md`, `tasks.md`).
- Exceções só valem se estiverem em "Restrições Adicionais" na constituição.

## Ordem de precedência

Constituição > spec > plano > tarefas. O design guia a aparência, mas a spec vence no comportamento. Aponte os conflitos ao usuário em vez de resolvê-los em silêncio.

## Relato honesto

Só diga que algo funciona depois de rodar a checagem. Se um teste falhou ou não foi rodado, diga isso.
