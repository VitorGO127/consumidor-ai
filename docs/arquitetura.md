# Arquitetura

O sistema tem dois caminhos:

1. **Perguntas em tempo real**: Angular (via API .NET com JWT) ou um cliente MCP (via servidor MCP em Node) chamam o serviço de IA em Python, que busca no banco vetorial e no grafo e gera a resposta com o LLM.
2. **Ingestão assíncrona**: um arquivo chega no S3, uma Lambda valida e publica no SNS, o evento vai para filas SQS (RabbitMQ localmente) e os workers fazem chunking, embeddings e classificação, gravando no banco e no grafo.

```
Angular ──HTTPS+JWT──> API .NET 8 ──┐
                                    ├──> Serviço de IA (Python) ──> Postgres/pgvector · Neo4j · LLM
Cliente MCP ─────────> Servidor MCP ┘

S3 ──> Lambda ──> SNS ──> SQS/RabbitMQ ──> Workers ──> Postgres/pgvector · Neo4j
```

Transversal: GitHub Actions (CI/CD com gate de evals), Datadog (traces, logs, custo do LLM) e infraestrutura AWS como código.

## Ambientes

| Peça | Local | AWS |
| --- | --- | --- |
| Arquivos | pasta montada / MinIO | S3 |
| Mensageria | RabbitMQ | SNS + SQS |
| Execução | Docker Compose | ECS Fargate + ALB |
| Segredos | `.env` | Parameter Store |
| Banco | Postgres + pgvector (ou Oracle 23ai) | RDS |

As decisões ficam registradas em [`adr/`](adr/).
