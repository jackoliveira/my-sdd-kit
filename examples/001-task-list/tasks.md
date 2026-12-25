# Tarefas: Lista de tarefas

`[P]` = pode rodar em paralelo. `[US1]` = história da spec. O requisito atendido fica no fim da linha.

O exemplo supõe que `backend/` e `frontend/` já existem. Em um projeto vazio, haveria antes uma fase de setup.

## Fase 1: Criar e ver tarefas (P1)

### Banco e testes (os testes devem falhar)

- [ ] T001 [US1] Criar a migration da tabela `tasks` em `backend/migrations/20261225120000_create_tasks.sql` (RF-004)
- [ ] T002 [US1] Testar `GET /tasks` e `POST /tasks`: ordem, título vazio, só espaços, 120 e 121 caracteres, em `backend/tests/tasks.rs` (RF-001, RF-002, RF-003)
- [ ] T003 [P] [US1] Testar o formulário: mensagem de erro e texto mantido após falha, em `frontend/src/features/tasks/TaskForm.test.tsx` (RF-002)
- [ ] T004 [P] [US1] Testar criar, recarregar e ver a tarefa, só com o teclado, em `frontend/e2e/tasks.spec.ts` (RF-004)

### Implementação

- [ ] T005 [US1] Implementar inserção e listagem em `backend/src/repositories/task_repository.rs` (RF-003, RF-004)
- [ ] T006 [US1] Implementar a validação do título em `backend/src/services/task_service.rs` (RF-001, RF-002)
- [ ] T007 [US1] Implementar `GET /tasks` e `POST /tasks` em `backend/src/routes/tasks.rs` (RF-001, RF-003)
- [ ] T008 [US1] Gerar os tipos da API em `frontend/src/api/schema.d.ts` (RF-001)
- [ ] T009 [P] [US1] Criar o formulário em `frontend/src/features/tasks/TaskForm.tsx` (RF-001, RF-002)
- [ ] T010 [P] [US1] Criar a lista em `frontend/src/features/tasks/TaskList.tsx` (RF-003)
- [ ] T011 [US1] Montar a página em `frontend/src/routes/tasks.tsx` (RF-003)

**Marco**: já dá para usar a lista, mesmo sem a Fase 2.

## Fase 2: Concluir tarefa (P2)

- [ ] T012 [US2] Testar `PATCH /tasks/{id}`: marcar, desmarcar e id inexistente, em `backend/tests/tasks.rs` (RF-005)
- [ ] T013 [P] [US2] Testar marcar e desmarcar com o teclado em `frontend/e2e/tasks.spec.ts` (RF-005)
- [ ] T014 [US2] Implementar a atualização em `backend/src/repositories/task_repository.rs` (RF-005)
- [ ] T015 [US2] Implementar `PATCH /tasks/{id}` em `backend/src/routes/tasks.rs` (RF-005)
- [ ] T016 [US2] Gerar de novo os tipos em `frontend/src/api/schema.d.ts` (RF-005)
- [ ] T017 [US2] Adicionar a caixa de seleção em `frontend/src/features/tasks/TaskList.tsx` (RF-005)

## Fase 3: Conferência

- [ ] T018 Rodar todos os testes e o lint de `backend/` e `frontend/`
- [ ] T019 Conferir cada item da Definição de Pronto em `spec.md`

## Dependências

- T001 → T002 → T005 → T006 → T007 → T008 → T009 e T010 → T011
- T003 e T004 antes de T009
- Fase 1 → Fase 2 → Fase 3; na Fase 2, T012 e T013 antes de T014, e o resto em ordem

## Exemplo de execução em paralelo

T003 e T004 mexem em arquivos diferentes. Depois de T008, T009 e T010 também.
