# Especificação de Feature: Lista de tarefas

**Branch**: `feat/task-list`
**Criado em**: 2026-12-25
**Status**: Exemplo
**Entrada**: descrição original do usuário: "usuário cria tarefas e marca como concluídas"

## Cenários de Usuário & Testes

### História 1 (US1) - Criar e ver tarefas (Prioridade: P1)

A pessoa anota o que precisa fazer e encontra a anotação depois, mesmo após fechar o navegador.

**Por que esta prioridade**: sem criar e listar, nada mais tem utilidade.

**Teste independente**: criar uma tarefa, recarregar a página e vê-la na lista.

**Cenários de aceitação**:

1. **Dado** uma lista vazia, **quando** a pessoa salva "Comprar pão", **então** a tarefa aparece como pendente.
2. **Dado** o campo de título vazio, **quando** a pessoa salva, **então** vê "Informe um título" e nada é criado.
3. **Dado** uma tarefa criada, **quando** a pessoa recarrega a página, **então** a tarefa continua na lista.

### História 2 (US2) - Concluir tarefa (Prioridade: P2)

A pessoa marca o que já fez para saber o que falta.

**Por que esta prioridade**: completa o ciclo, mas a lista já é útil sem ela.

**Teste independente**: com uma tarefa já existente, marcá-la e recarregar a página.

**Cenários de aceitação**:

1. **Dado** uma tarefa pendente, **quando** a pessoa a marca, **então** ela aparece como concluída.
2. **Dado** uma tarefa concluída, **quando** a pessoa a desmarca, **então** ela volta a ficar pendente.

### Casos de borda

- Título só com espaços conta como vazio.
- Título com 120 caracteres é aceito; com 121, não.
- Se salvar falhar, o texto digitado continua no campo.

## Requisitos

### Requisitos funcionais

- **RF-001**: O sistema DEVE permitir criar uma tarefa com título de 1 a 120 caracteres, sem contar espaços nas pontas.
- **RF-002**: O sistema DEVE recusar títulos inválidos e explicar o motivo.
- **RF-003**: O sistema DEVE listar as tarefas, da mais nova para a mais antiga.
- **RF-004**: O sistema DEVE manter as tarefas após recarregar a página.
- **RF-005**: O usuário DEVE poder marcar e desmarcar uma tarefa como concluída.

### Entidades-chave

- **Task**: algo a fazer. Tem `title`, `completed` e `created_at`.

## Fora do escopo

- Login, várias listas, editar título e excluir tarefa.

## Definição de Pronto (Definition of Done)

- [ ] Os cinco cenários de aceitação têm teste automatizado passando
- [ ] Os limites de 120 e 121 caracteres são testados
- [ ] A lista pode ser usada só com o teclado

## Esclarecimentos

### Sessão 2026-12-25

- P: Cada pessoa tem sua própria lista? → R: Não. Há uma lista única, sem login.
- P: Dá para desmarcar uma tarefa concluída? → R: Sim.
