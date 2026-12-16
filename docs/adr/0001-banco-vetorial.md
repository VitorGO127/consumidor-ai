# ADR 0001 — Banco vetorial: Postgres + pgvector primeiro, Oracle 23ai como alternativa

- Status: aceita
- Data: 2026-12-16

## Contexto

O RAG precisa guardar embeddings e fazer busca por similaridade. O projeto quer mostrar Oracle (comum em empresas), mas também precisa de um início rápido.

## Decisão

Começar com Postgres + pgvector, que sobe em segundos e é leve. Manter Oracle 23ai Free no Docker Compose (profile `oracle`), que também tem busca vetorial nativa (tipo `VECTOR`). O código acessa o banco por uma interface `IVectorStore`, então as duas implementações são trocáveis.

## Consequências

- Início rápido na semana 1.
- A troca para Oracle vira um exercício de SOLID (inversão de dependência) e um post próprio.
- É preciso manter duas implementações se as duas forem usadas.
