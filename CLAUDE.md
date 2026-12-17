# ConsumidorAI — contexto para o Claude

Projeto de portfólio público (GitHub + LinkedIn) e de estudo. O autor está aprendendo: explique decisões e conceitos ao implementar, e registre aprendizados em `docs/aprendizados.md` quando algo não óbvio acontecer.

## Objetivo

Assistente de Direito do Consumidor:
- RAG + GraphRAG sobre o Código de Defesa do Consumidor (Lei 8.078/1990), sempre citando o artigo.
- Fine-tuning (LoRA) de um modelo pequeno para classificar reclamações do Consumidor.gov.br.
- Tudo medido com evals; os resultados vão para a tabela do README.

## Stack

| Parte | Tecnologia |
| --- | --- |
| Serviço de IA | Python 3.12, FastAPI, sentence-transformers |
| API | .NET 8, JWT, REST (+ um endpoint SOAP com CoreWCF) |
| Frontend | Angular (standalone components, signals) |
| MCP | Node + TypeScript, SDK oficial do MCP |
| Banco | Postgres + pgvector (padrão); Oracle 23ai Free como alternativa (profile `oracle`) |
| Grafo | Neo4j |
| Mensageria | RabbitMQ local; SNS + SQS na AWS, atrás da mesma interface |
| Infra | Docker Compose local; Terraform/CDK na AWS (ECS Fargate, ALB, S3, Lambda, IAM, Parameter Store) |
| Observabilidade | Datadog |
| CI/CD | GitHub Actions |

## Roadmap (3 semanas + evolução)

- Semana 1: ingestão do CDC, embeddings, busca, resposta com citação, golden set de 30 perguntas.
- Semana 2: fine-tuning LoRA no Colab + Hugging Face, servidor MCP, guardrails, CI com evals.
- Semana 3: API .NET com JWT, chat Angular, GraphRAG, README final e vídeo.
- Depois: workers + RabbitMQ, Datadog, AWS, SOAP, multi-agente.

Fase atual: **Semana 1, dia 1 concluído** (estrutura, Docker Compose, README). Atualize esta linha ao avançar.

## Convenções

- Monorepo; cada serviço na sua pasta com Dockerfile próprio.
- Segredos só em `.env` (nunca commitado); `.env.example` documenta as variáveis.
- Dados brutos fora do git; scripts de download em `data/`.
- Interfaces para dependências externas (`ILlmClient`, `IVectorStore`, `IMessageBus`) para poder trocar implementações (SOLID).
- Nunca commitar direto na `main`: toda mudança vai numa branch `<tipo>/<descricao-kebab>` e entra por PR com squash merge, depois de confirmado que funciona (detalhes em `CONTRIBUTING.md`).
- Commits e títulos de PR no padrão Conventional Commits, tipo em minúsculas: `feat(escopo): descrição`. Tipos: feat, fix, docs, refactor, test, perf, style, build, ci, chore.
- Commits pequenos, descrição em português, no imperativo, sem ponto final.
- Sem linhas de atribuição ao Claude em commits ou PRs: o autor é o único autor.
- Toda mudança no RAG roda os evals antes do commit.
