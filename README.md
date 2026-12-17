# ConsumidorAI

Assistente de Direito do Consumidor que responde perguntas citando o Código de Defesa do Consumidor (RAG + GraphRAG) e classifica reclamações reais com um modelo ajustado por fine-tuning (LoRA). Construído com dados públicos brasileiros.

## Funcionalidades

- **RAG medido**: busca híbrida, reranking e respostas com citação do artigo, avaliadas com um golden set.
- **GraphRAG**: grafo de referências cruzadas entre artigos do CDC (Neo4j).
- **Fine-tuning**: classificador de reclamações com LoRA, comparado ao modelo base.
- **Agentes e MCP**: servidor MCP que expõe a base para clientes como o Claude Desktop.
- **Guardrails e evals**: proteção contra prompt injection e vazamento de dados pessoais, com gate de qualidade no CI.
- **Engenharia de produção**: API .NET com JWT, Angular, mensageria, workers, Docker, CI/CD e AWS.

## Arquitetura

```
Angular ──HTTPS+JWT──> API .NET 8 ──┐
                                    ├──> Serviço de IA (Python) ──> Postgres/pgvector · Neo4j · LLM
Cliente MCP ─────────> Servidor MCP ┘

S3 ──> Lambda ──> SNS ──> SQS/RabbitMQ ──> Workers (chunk, embedding, classificação)
```

Detalhes em [docs/arquitetura.md](docs/arquitetura.md).

## Como rodar

Pré-requisitos: Docker e Docker Compose.

```bash
git clone https://github.com/VitorGO127/consumidor-ai.git
cd consumidor-ai
cp .env.example .env
docker compose up -d
```

Serviços disponíveis hoje:

| Serviço | Porta | Uso |
| --- | --- | --- |
| Postgres + pgvector | 5432 | Dados relacionais e vetores |
| RabbitMQ | 5672 / 15672 (painel) | Mensageria local |
| Oracle 23ai Free (opcional) | 1521 | `docker compose --profile oracle up -d` |

## Resultados (evals)

| Abordagem | Recall@5 | Citação correta | Custo/pergunta |
| --- | --- | --- | --- |
| LLM sem contexto | – | – | – |
| RAG | – | – | – |
| RAG + rerank | – | – | – |
| GraphRAG | – | – | – |
| RAG + embedding ajustado | – | – | – |

## Dados

| Fonte | Uso | Licença / observação |
| --- | --- | --- |
| [Código de Defesa do Consumidor (Lei 8.078/1990)](https://www.planalto.gov.br/ccivil_03/leis/l8078compilado.htm) | RAG e GraphRAG | Texto legal, sem proteção de direito autoral (Lei 9.610/98, art. 8º) |
| Reclamações do Consumidor.gov.br (dados.gov.br) | Fine-tuning e evals | Conferir a licença na página do conjunto; dados pessoais removidos antes do treino |

Os dados brutos não são versionados; os scripts em [`data/`](data/) fazem o download.

## Status

| Componente | Status |
| --- | --- |
| Infraestrutura local (Docker Compose, Postgres + pgvector, RabbitMQ) | ✅ Pronto |
| Ingestão do CDC e RAG com citação | Em desenvolvimento |
| Fine-tuning (LoRA) do classificador de reclamações | Planejado |
| Servidor MCP e guardrails | Planejado |
| API .NET com JWT e frontend Angular | Planejado |
| GraphRAG (Neo4j) | Planejado |
| Workers, Datadog e deploy na AWS | Planejado |

## Estrutura

```
api-dotnet/        API .NET 8 (JWT, REST, SOAP)
ai-service/        Python/FastAPI: RAG, GraphRAG, agentes, guardrails
workers/           Consumidores de fila: ingestão e classificação
mcp-server/        Servidor MCP em Node/TypeScript
frontend-angular/  Chat, painel e admin
finetuning/        Notebooks e scripts de LoRA + model cards
evals/             Golden set, scripts e relatórios
data/              Scripts de download dos dados públicos
infra/             Banco local e, depois, Terraform/CDK da AWS
docs/              Arquitetura e registros de decisão (ADRs)
```

## Aviso

As respostas do assistente são informativas e não substituem orientação jurídica profissional.
