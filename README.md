# ConsumidorAI

Assistente de Direito do Consumidor que responde perguntas citando o Código de Defesa do Consumidor (RAG + GraphRAG) e classifica reclamações reais com um modelo ajustado por fine-tuning (LoRA). Construído com dados públicos brasileiros.

> 🚧 Em construção pública. Acompanhe o progresso no roadmap abaixo.

## O que este projeto demonstra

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
git clone https://github.com/<seu-usuario>/consumidor-ai.git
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

## Roadmap

- [ ] Semana 1 — RAG no ar: ingestão do CDC, busca, resposta com citação, primeiros evals
- [ ] Semana 2 — Fine-tuning (LoRA), servidor MCP, guardrails e CI
- [ ] Semana 3 — API .NET com JWT, chat em Angular, GraphRAG, vídeo de demonstração
- [ ] Depois — RabbitMQ e workers, Datadog, deploy na AWS, endpoint SOAP, multi-agente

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
docs/              Arquitetura, ADRs e diário de aprendizados
```

## Como contribuir

Fluxo com branches e Pull Requests, commits no padrão Conventional Commits. Veja o [CONTRIBUTING.md](CONTRIBUTING.md).

## Limitações

Projeto educacional. As respostas não substituem orientação jurídica profissional.
