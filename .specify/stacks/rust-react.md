# Perfil de stack: Rust + React

Usado pelo `/sdd-architecture` em projetos novos. Para oferecer outra stack, crie outro arquivo nesta pasta com as mesmas seções.

Versões conferidas em 2026-12-25. Ao iniciar um projeto, use a última correção dentro da mesma versão principal.

## Backend

| Papel | Tecnologia |
|---|---|
| Linguagem | Rust estável, edition 2024 |
| HTTP | axum 0.8, tokio 1, tower-http 0.7 |
| Banco | PostgreSQL, sqlx 0.9 (migrations em `backend/migrations/`) |
| OpenAPI | utoipa 6, utoipa-axum 0.3 |
| Erros e logs | thiserror, tracing |
| Testes | `cargo test`, com `#[sqlx::test]` para banco |
| Lint e formato | `cargo clippy -- -D warnings`, `cargo fmt` |

## Frontend

| Papel | Tecnologia |
|---|---|
| Linguagem | TypeScript 7, modo `strict` |
| UI | React 19, Vite 8, Tailwind 4 |
| Rotas e dados | TanStack Router 1, TanStack Query 5, openapi-fetch |
| Testes | Vitest 5 com Testing Library; Playwright para ponta a ponta |
| Lint e formato | Biome 2 |
| Pacotes | npm, Node 24 LTS ou mais novo |

## Incompatibilidades com TypeScript 7

- **openapi-typescript 7** exige TypeScript 5. Instale-o isolado em `tools/openapi/`, com `typescript@5` e `package.json` próprio. O arquivo gerado compila normalmente com TypeScript 7 (testado).
- **typescript-eslint 8** só aceita TypeScript abaixo de 6.1. Por isso o lint é o Biome.
- **@hey-api/openapi-ts 0.99** falhou ao rodar com TypeScript 7 (testado).

## Estrutura

```text
backend/
├── migrations/          # SQL versionado
├── src/
│   ├── main.rs          # sobe o servidor
│   ├── lib.rs           # monta o Router, reutilizado nos testes
│   ├── error.rs         # AppError -> resposta HTTP
│   ├── routes/          # handlers: HTTP e validação
│   ├── services/        # regras de negócio
│   └── repositories/    # consultas SQLx
└── tests/               # testes de integração
frontend/
├── src/
│   ├── routes/          # páginas
│   ├── features/        # componentes e hooks por funcionalidade
│   ├── components/      # componentes compartilhados
│   └── api/             # cliente e tipos gerados (schema.d.ts)
└── e2e/                 # Playwright
tools/openapi/           # gerador de tipos isolado
```

## Onde cada tipo de código novo deve ir

| Tipo de código | Caminho | Exemplo |
|---|---|---|
| Rota HTTP | `backend/src/routes/` | `tasks.rs` |
| Regra de negócio | `backend/src/services/` | `task_service.rs` |
| Consulta SQL | `backend/src/repositories/` | `task_repository.rs` |
| Migration | `backend/migrations/` | `20260101120000_create_tasks.sql` |
| Teste de API | `backend/tests/` | `tasks.rs` |
| Página | `frontend/src/routes/` | `tasks.tsx` |
| Componente de uma funcionalidade | `frontend/src/features/<nome>/` | `TaskForm.tsx` |
| Teste de componente | ao lado do componente | `TaskForm.test.tsx` |
| Teste ponta a ponta | `frontend/e2e/` | `tasks.spec.ts` |

## Padrões

- O contrato nasce no Rust: utoipa gera o OpenAPI, e dele saem os tipos do frontend. Não escreva tipos da API à mão.
- `routes` chama `services`, que chama `repositories`. SQL só em `repositories`.
- Use as macros `query!` e `query_as!`. Rode `cargo sqlx prepare` e versione `.sqlx/` para compilar sem banco, como no CI. Com o banco ainda vazio, compile com `SQLX_OFFLINE=true`: as macros consultam tabelas que as migrations ainda não criaram.
- Sem `unwrap()` ou `expect()` ao tratar requisições: retorne `AppError`.
- Migration já aplicada não se edita: crie outra.
- Dados do servidor ficam no TanStack Query, não em `useState`.
- Sem `any` em TypeScript.

## Decidir por projeto

- Autenticação (sessão em cookie, JWT ou provedor externo)
- Hospedagem e versão do PostgreSQL em produção
- Servir o frontend pelo próprio axum ou separado
