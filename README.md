# my-sdd-kit

Kit de Spec-Driven Development (SDD) para o [Claude Code](https://claude.com/claude-code), em português. Primeiro se define o que construir; o código vem depois e é conferido contra essa definição.

Baseado no [mathsant/sdd-kit](https://github.com/mathsant/sdd-kit) e no [github/spec-kit](https://github.com/github/spec-kit). Veja [NOTICE.md](NOTICE.md).

## Começar

**Projeto novo**: clique em **Use this template** no GitHub, clone o resultado e rode:

```bash
cp .specify/templates/agent-file-template.md CLAUDE.md
```

Depois, apague `examples/`, `install.sh` e `setup-machine.sh` e troque este README pelo do seu projeto. Mantenha `NOTICE.md` e os avisos de `LICENSE`.

**Projeto existente** (precisa ser um repositório git):

```bash
./install.sh /caminho/do/projeto
```

O instalador nunca sobrescreve: ele lista o que já existia para você juntar à mão.

Abra o Claude Code no projeto e aceite a instalação dos plugins, se ele pedir.

## Fluxo

Uma vez por projeto:

```text
/sdd-constitution      princípios que não se negociam
/sdd-architecture      stack, pastas e convenções
/sdd-localdev          opcional: ambiente local
/sdd-design-import     opcional: design do Claude Design
```

Para cada feature:

```text
/sdd-specify "usuário cria tarefas e marca como concluídas"
/sdd-plan
/sdd-tasks
/sdd-implement
/sdd-converge          repita com /sdd-implement até não faltar nada
/sdd-commit
/sdd-push
```

| Comando | Resultado |
|---|---|
| `/sdd-specify` | Branch `feat/task-list` e `specs/001-task-list/spec.md` |
| `/sdd-clarify` | Opcional: resolve pontos vagos da spec |
| `/sdd-plan` | `plan.md`, modelo de dados e contratos |
| `/sdd-tasks` | `tasks.md`, com os testes antes do código |
| `/sdd-analyze` | Opcional: compara spec, plano e tarefas antes de codar |
| `/sdd-implement` | O código, tarefa por tarefa |
| `/sdd-converge` | Compara o código com a spec e anota o que falta |

`/sdd-commit` e `/sdd-push` só rodam quando você os digita.

Se a ideia ainda está vaga, comece com `/grill-me` (só conversa) ou `/grill-with-docs` (também registra glossário e decisões).

## Exemplo

[`examples/001-task-list/`](examples/001-task-list/) mostra uma feature pequena por inteiro: [spec](examples/001-task-list/spec.md), [plano](examples/001-task-list/plan.md), [modelo de dados](examples/001-task-list/data-model.md), [contrato](examples/001-task-list/contracts/tasks-api.yaml) e [tarefas](examples/001-task-list/tasks.md). Siga o `RF-001` de um arquivo para o outro para ver o rastreio.

## Personalizar

| Para mudar | Edite |
|---|---|
| Regras de todos os comandos | `.specify/memory/kit-rules.md` |
| Formato dos documentos | `.specify/templates/` |
| O que um comando faz | `.claude/skills/sdd-<nome>/SKILL.md` |
| Stacks oferecidas | `.specify/stacks/` (padrão: [Rust + React](.specify/stacks/rust-react.md); também [Rust + Next.js](.specify/stacks/rust-nextjs.md)) |
| Plugins | `.claude/settings.json` |

Para criar um comando, adicione `.claude/skills/<nome>/SKILL.md`:

```markdown
---
name: sdd-review
description: Revisa o código da feature atual contra a spec.
---

Leia `.specify/memory/kit-rules.md` e siga as regras.

1. Rode `.specify/scripts/bash/check-prerequisites.sh --json`.
2. ...
```

Para atualizar as skills de terceiros, rode `.specify/scripts/bash/sync-skills.sh`.

## Requisitos

`git`, `bash` e Claude Code. Projetos com a stack padrão também precisam de Rust, Node.js e PostgreSQL (ou Docker).

Para preparar um Ubuntu, inclusive no WSL2:

```bash
./setup-machine.sh rust      # Rust e sqlx-cli, sem sudo
./setup-machine.sh docker    # Docker e Compose, pede a senha
./setup-machine.sh check     # mostra o que está pronto
```

O script põe seu usuário no grupo `docker`, o que na prática dá poder de root nesta máquina.

## Licença

MIT. Veja [LICENSE](LICENSE).
