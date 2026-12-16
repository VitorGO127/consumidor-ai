-- Executado só na primeira vez que o volume do Postgres é criado.
CREATE EXTENSION IF NOT EXISTS vector;

-- Trechos da lei com seus embeddings (dimensão ajustada ao modelo escolhido no dia 2).
CREATE TABLE IF NOT EXISTS chunks (
    id          BIGSERIAL PRIMARY KEY,
    fonte       TEXT        NOT NULL,          -- ex.: 'cdc'
    artigo      TEXT        NOT NULL,          -- ex.: 'art. 49'
    texto       TEXT        NOT NULL,
    url         TEXT,
    metadados   JSONB       NOT NULL DEFAULT '{}',
    embedding   vector(1024),
    criado_em   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS chunks_embedding_hnsw
    ON chunks USING hnsw (embedding vector_cosine_ops);
