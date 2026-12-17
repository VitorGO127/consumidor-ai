# Guia de contribuição

Este projeto segue um fluxo de trabalho profissional: nada é commitado direto na `main`. Toda mudança nasce numa branch, passa por um Pull Request (PR) com checagens automáticas e só então entra na `main`.

## Fluxo de branches (GitHub Flow)

```
main ──●──────────────●──────────────●──>   sempre estável, só recebe PRs
        \            /  \            /
         feat/rag-ingestao   fix/chunk-artigo
```

1. Atualize a `main`: `git switch main && git pull`
2. Crie uma branch a partir dela: `git switch -c feat/ingestao-cdc`
3. Faça commits pequenos seguindo o padrão abaixo.
4. Envie a branch: `git push -u origin feat/ingestao-cdc`
5. Abra um PR para a `main` e preencha o template.
6. Confirme que funciona: CI verde, testes e evals rodando, checklist do PR marcado.
7. Faça o merge com **Squash and merge** e apague a branch.

### Nomes de branch

`<tipo>/<descricao-curta-em-kebab-case>`, usando os mesmos tipos dos commits:

| Exemplo | Quando |
| --- | --- |
| `feat/busca-hibrida` | Nova funcionalidade |
| `fix/citacao-artigo-errado` | Correção de bug |
| `docs/adr-banco-vetorial` | Só documentação |
| `refactor/interface-vector-store` | Reorganização sem mudar comportamento |
| `test/golden-set-30-perguntas` | Testes e evals |
| `ci/workflow-evals` | Pipelines de CI/CD |
| `chore/atualiza-dependencias` | Manutenção |

## Padrão de commits (Conventional Commits)

Formato: `<tipo>(<escopo opcional>): <descrição no imperativo>`

```
feat(ai-service): adiciona busca híbrida com RRF
fix(ingestao): mantém incisos junto do caput do artigo
docs: descreve o fluxo de branches no CONTRIBUTING
```

| Tipo | Uso |
| --- | --- |
| `feat` | Nova funcionalidade ou melhoria visível |
| `fix` | Correção de bug ou ajuste de comportamento |
| `docs` | Documentação (README, ADRs, comentários) |
| `refactor` | Mudança de código que não altera comportamento |
| `test` | Testes, golden set e evals |
| `perf` | Melhoria de desempenho |
| `style` | Formatação, sem mudança de lógica |
| `build` | Dependências, Dockerfile, Docker Compose |
| `ci` | GitHub Actions e pipelines |
| `chore` | Tarefas de manutenção que não entram nas outras |

Regras:

- Tipo em **minúsculas** (`feat`, não `FEAT`): é o formato da especificação e o que ferramentas como commitlint e semantic-release esperam.
- Escopos sugeridos: `ai-service`, `api`, `frontend`, `mcp`, `workers`, `finetuning`, `evals`, `infra`, `data`.
- Descrição em português, no imperativo ("adiciona", "corrige"), sem ponto final, até ~72 caracteres.
- Mudança que quebra compatibilidade: `feat!: ...` e um rodapé `BREAKING CHANGE: <explicação>`.

Como o merge é feito com **squash**, o título do PR vira o commit na `main`. Por isso o título do PR também precisa seguir esse padrão; um workflow do GitHub Actions confere isso automaticamente.

## Antes de pedir o merge

- [ ] CI verde
- [ ] Testes passando localmente
- [ ] Se mexeu no RAG: evals rodados e resultado no PR
- [ ] README ou docs atualizados, se necessário
- [ ] Nenhum segredo ou dado bruto no diff

## Versões

Ao fim de cada marco do roadmap, uma tag de versão semântica na `main`: `v0.1.0` (semana 1), `v0.2.0` (semana 2), `v0.3.0` (semana 3).
