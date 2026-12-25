# Plano de Implementação: Lista de tarefas

**Branch**: `feat/task-list` | **Data**: 2026-12-25 | **Spec**: [spec.md](spec.md)

## Resumo

API em axum com três operações sobre `tasks` e uma página React que as consome. Os tipos do frontend vêm do OpenAPI gerado pelo backend.

## Contexto Técnico

**Linguagem/versão**: Rust estável (edition 2024), TypeScript 7
**Dependências principais**: axum 0.8, sqlx 0.9, utoipa 6, React 19, Vite 8, TanStack Router e Query
**Armazenamento**: PostgreSQL
**Testes**: `cargo test`, Vitest, Playwright
**Plataforma-alvo**: servidor Linux e navegadores atuais
**Tipo de projeto**: web (backend + frontend)
**Metas de performance**: N/A
**Restrições**: sem login (ver spec)
**Escala/escopo**: 1 página, 1 entidade

## Verificação da Constituição

- [x] Idioma do código: inglês. Conforme.
- [x] Dúvidas com opções: as duas dúvidas foram registradas na spec. Conforme.

## Estrutura do Projeto

```text
backend/migrations/20261225120000_create_tasks.sql
backend/src/routes/tasks.rs
backend/src/services/task_service.rs
backend/src/repositories/task_repository.rs
backend/tests/tasks.rs
frontend/src/routes/tasks.tsx
frontend/src/features/tasks/TaskForm.tsx
frontend/src/features/tasks/TaskList.tsx
frontend/e2e/tasks.spec.ts
```

## Decisões

| Decisão | Motivo | Alternativa descartada |
|---|---|---|
| Validar o título no backend e no frontend | O backend garante a regra; o frontend responde na hora | Só no frontend: a API aceitaria dados inválidos |
| `PATCH /tasks/{id}` com `completed` | Marcar e desmarcar usam a mesma rota | Uma rota para cada ação |
| Sem paginação | Lista única e pequena | Paginar agora seria complexidade sem pedido |

Detalhes em [data-model.md](data-model.md) e [contracts/tasks-api.yaml](contracts/tasks-api.yaml). Em um projeto real, o `/sdd-plan` também gera `research.md` e `quickstart.md`.

## Progresso

- [x] Fase 0: pesquisa
- [x] Fase 1: modelo de dados e contratos
- [x] Constituição verificada
- [x] Nenhuma dúvida pendente
