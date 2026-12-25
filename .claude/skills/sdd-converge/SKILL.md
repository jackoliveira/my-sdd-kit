---
name: sdd-converge
description: Confere o código atual contra spec, plan e tasks da feature e acrescenta em tasks.md o que ainda falta.
---

Argumentos opcionais do usuário (ex.: focar em uma história):
$ARGUMENTS

## Antes de começar

Leia `.specify/memory/kit-rules.md` e siga as regras de lá (perguntas ao usuário, idioma do código, dúvida bloqueia). Se o arquivo não existir, avise o usuário: o kit está incompleto.

## Sua tarefa

Rode depois do `/sdd-implement`. O objetivo é achar a diferença entre o que foi pedido e o que o código faz hoje. Um checkbox marcado não é prova: confira no código.

**Única escrita permitida**: acrescentar uma fase no fim de `tasks.md`. Não altere `spec.md`, `plan.md`, o código nem as tarefas existentes. Se nada faltar, não mude nenhum arquivo.

1. Rode:
   ```
   .specify/scripts/bash/check-prerequisites.sh --json --require-tasks --include-tasks
   ```
   Se falhar, diga qual comando rodar antes (`/sdd-specify`, `/sdd-plan` ou `/sdd-tasks`).

2. Leia `spec.md`, `plan.md`, `tasks.md`, `contracts/*` e `data-model.md` (se existirem) e `.specify/memory/constitution.md` (pule se ainda tiver placeholders).

3. Liste o que deve ser verdade: cada requisito (`RF-001`), cenário (`US1/C2`), caso de borda, decisão do plano, item da Definição de Pronto, princípio da constituição e tarefa existente.

4. Para cada item, leia o código envolvido e rode os testes que o cobrem. Limite-se aos arquivos citados no plano e nas tarefas e aos que implementam os mesmos conceitos. Classifique cada diferença:
   - **missing**: não existe.
   - **partial**: existe, mas não atende por completo.
   - **contradicts**: faz algo diferente do pedido ou viola a constituição.
   - **unrequested**: existe, mas ninguém pediu. A tarefa gerada é justificar ou remover.

5. Dê a severidade: **CRITICAL** (viola a constituição ou impede a P1), **HIGH** (requisito ou cenário principal), **MEDIUM** (requisito secundário) ou **LOW** (acabamento).

6. Mostre a tabela antes de escrever:

   | ID | Tipo | Severidade | Origem | Evidência (arquivo:linha) | O que falta |
   |---|---|---|---|---|---|

7. Se houver diferenças, acrescente no fim de `tasks.md` uma seção `## Fase N: Convergência` (N = última fase + 1), com as mais graves primeiro e a numeração continuando do maior ID:

   ```markdown
   - [ ] T042 [US1] Rejeitar título com mais de 120 caracteres em `backend/src/routes/tasks.rs` (RF-001, partial)
   ```

   Se já existir uma fase de convergência anterior, crie outra abaixo dela.

8. Reporte o que foi conferido, quantas diferenças há por tipo e quais testes rodou. Se algo não pôde ser verificado, diga o quê e por quê, e não declare convergência.
   - **Com diferenças**: sugira `/sdd-implement` e depois `/sdd-converge` de novo.
   - **Sem diferenças**: diga "Convergiu: o código atende à spec, ao plano e às tarefas" e sugira `/sdd-commit`.
