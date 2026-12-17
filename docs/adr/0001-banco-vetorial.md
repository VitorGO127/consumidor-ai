# ADR 0001 — Banco vetorial: Postgres + pgvector primeiro, Oracle 23ai como alternativa

- Status: aceita
- Data: 2026-12-16

## Contexto

O RAG precisa guardar embeddings e fazer busca por similaridade. O sistema deve suportar Oracle, comum em ambientes corporativos, sem atrasar o desenvolvimento inicial.

## Decisão

Começar com Postgres + pgvector, que sobe em segundos e é leve. Manter Oracle 23ai Free no Docker Compose (profile `oracle`), que também tem busca vetorial nativa (tipo `VECTOR`). O código acessa o banco por uma interface `IVectorStore`, então as duas implementações são trocáveis.

## Consequências

- O ambiente local sobe em segundos.
- A troca para Oracle não afeta o domínio, graças à inversão de dependência.
- É preciso manter duas implementações se as duas forem usadas.
