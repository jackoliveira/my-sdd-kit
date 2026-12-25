# Modelo de dados: Lista de tarefas

## `tasks`

| Coluna | Tipo | Regra |
|---|---|---|
| `id` | `uuid` | chave primária, gerada pelo banco |
| `title` | `text` | sem espaços nas pontas, 1 a 120 caracteres (`CHECK`) |
| `completed` | `boolean` | padrão `false` |
| `created_at` | `timestamptz` | padrão `now()` |

**Ordem da lista**: `created_at DESC, id DESC`.

**Estados**: pendente (`completed = false`) ⇄ concluída (`completed = true`).
