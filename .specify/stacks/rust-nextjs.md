# Perfil de stack: Rust + Next.js

Para sites com páginas públicas que precisam aparecer em buscadores e ter prévia ao serem compartilhadas. Para aplicações sem essa necessidade, o `rust-react.md` é mais simples.

Versões conferidas em 2026-12-25. Ao iniciar um projeto, use a última correção dentro da mesma versão principal.

## Backend

| Papel | Tecnologia |
|---|---|
| Linguagem | Rust estável, edition 2024 |
| HTTP | axum 0.8, tokio 1, tower-http 0.7 |
| Banco | PostgreSQL, sqlx 0.9 (migrations em `apps/api/migrations/`) |
| OpenAPI | utoipa 6, utoipa-axum 0.3 |
| Erros e logs | thiserror, tracing |
| Testes | `cargo test`, com `#[sqlx::test]` para banco |
| Lint e formato | `cargo clippy -- -D warnings`, `cargo fmt` |

## Frontend

| Papel | Tecnologia |
|---|---|
| Linguagem | TypeScript 7, modo `strict` |
| UI | Next.js 16 (App Router), React 19, Tailwind 4 |
| Dados | openapi-fetch no servidor; TanStack Query 5 nas partes interativas |
| Testes | Vitest 5 com Testing Library; Playwright para ponta a ponta |
| Lint e formato | Biome 2 |
| Pacotes | npm, Node 24 LTS ou mais novo |

## Cuidados com TypeScript 7

- Defina `experimental.useTypeScriptCli: true` no `next.config`. Com Next.js 16.5 e TypeScript 7.1, o build passou e acusou erros de tipo (testado).
- **openapi-typescript 7** exige TypeScript 5. Instale-o isolado em `tools/openapi/`, com `typescript@5` e `package.json` próprio. O arquivo gerado compila com TypeScript 7 (testado).
- **typescript-eslint 8** só aceita TypeScript abaixo de 6.1. Por isso o lint é o Biome.

## Estrutura

```text
apps/
├── api/
│   ├── migrations/          # SQL versionado
│   ├── src/
│   │   ├── main.rs          # sobe o servidor
│   │   ├── lib.rs           # monta o Router, reutilizado nos testes
│   │   ├── error.rs         # AppError -> resposta HTTP
│   │   ├── bin/             # tarefas: importações, exportar o OpenAPI
│   │   └── <modulo>/        # routes.rs, service.rs, repository.rs
│   └── tests/               # testes de integração
└── web/
    ├── src/
    │   ├── app/             # páginas e layouts
    │   ├── features/        # componentes e hooks por funcionalidade
    │   ├── components/      # componentes compartilhados
    │   └── api/             # cliente e tipos gerados (schema.d.ts)
    └── e2e/                 # Playwright
tools/openapi/               # gerador de tipos isolado
```

## Onde cada tipo de código novo deve ir

| Tipo de código | Caminho | Exemplo |
|---|---|---|
| Rota HTTP | `apps/api/src/<modulo>/routes.rs` | `catalog/routes.rs` |
| Regra de negócio | `apps/api/src/<modulo>/service.rs` | `decks/service.rs` |
| Consulta SQL | `apps/api/src/<modulo>/repository.rs` | `catalog/repository.rs` |
| Tarefa de linha de comando | `apps/api/src/bin/` | `import_cards.rs` |
| Migration | `apps/api/migrations/` | `20260101120000_create_cards.sql` |
| Teste de API | `apps/api/tests/` | `catalog.rs` |
| Página | `apps/web/src/app/` | `cards/page.tsx` |
| Componente de uma funcionalidade | `apps/web/src/features/<nome>/` | `CardFilters.tsx` |
| Teste de componente | ao lado do componente | `CardFilters.test.tsx` |
| Teste ponta a ponta | `apps/web/e2e/` | `cards.spec.ts` |

## Padrões

- O contrato nasce no Rust: utoipa gera o OpenAPI, e dele saem os tipos do frontend. Não escreva tipos da API à mão.
- `routes` chama `service`, que chama `repository`. SQL só em `repository`. Um módulo usa outro pelo `service`, nunca pelas tabelas dele.
- O Next.js não acessa o banco nem repete regra de negócio. Route handlers e server actions só repassam chamadas à API, quando necessários.
- Página pública é renderizada no servidor. Use `"use client"` só onde há interação.
- Use as macros `query!` e `query_as!`. Rode `cargo sqlx prepare` e versione `.sqlx/`. Com o banco vazio, compile com `SQLX_OFFLINE=true`.
- Sem `unwrap()` ou `expect()` ao tratar requisições: retorne `AppError`.
- Migration já aplicada não se edita: crie outra.
- Sem `any` em TypeScript.

## Decidir por projeto

- Autenticação e domínio dos cookies entre os dois deploys
- Hospedagem dos dois serviços e do PostgreSQL
- Política de cache das páginas públicas
