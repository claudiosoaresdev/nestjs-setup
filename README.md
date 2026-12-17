# NestJS Setup

[![Release](https://img.shields.io/github/v/release/claudiosoaresdev/nestjs-setup)](https://github.com/claudiosoaresdev/nestjs-setup/releases)
[![Validate](https://github.com/claudiosoaresdev/nestjs-setup/actions/workflows/validate.yml/badge.svg)](https://github.com/claudiosoaresdev/nestjs-setup/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Skill para agentes de IA que cria uma API [NestJS](https://nestjs.com) do zero, sem código de exemplo, com a stack de qualidade completa: lint, formatação, hooks de git, commits convencionais, testes unitários, testes de integração com containers e testes end-to-end.

## Para que serve

Todo projeto novo começa com as mesmas horas de configuração: ESLint brigando com o Prettier, hook de git que não roda, Vitest que não resolve os paths, Playwright apontando para a porta errada. Esta skill cria o projeto a partir de um template já validado e prova que tudo funciona antes do primeiro commit.

Esta skill só cria projetos novos. Não use para um projeto que já existe.

## O que instala

| Ferramenta | Libs | Para quê |
| --- | --- | --- |
| ESLint | `eslint`, `@eslint/js`, `typescript-eslint`, `globals`, `eslint-config-prettier` | Flat config com regras type-aware e `no-floating-promises` |
| Prettier | `prettier` | Formatação única no projeto todo |
| Husky | `husky` 9 | Hooks `pre-commit` e `commit-msg` |
| lint-staged | `lint-staged` | ESLint e Prettier só nos arquivos do commit |
| commitlint | `@commitlint/cli`, `@commitlint/config-conventional` | Mensagens no padrão [Conventional Commits](https://www.conventionalcommits.org/pt-br/) |
| Vitest | `vitest`, `@vitest/ui`, `@vitest/coverage-v8`, `vitest-mock-extended` | Testes unitários, interface web, cobertura e mocks tipados |
| supertest | `supertest`, `@types/supertest` | Testes HTTP da aplicação |
| Testcontainers | `testcontainers`, `@testcontainers/postgresql` | PostgreSQL real nos testes de integração (Docker) |
| Playwright | `@playwright/test` | Testes end-to-end contra o build de produção |

### Scripts no `package.json`

| Script | Para quê |
| --- | --- |
| `start:dev`, `build`, `start:prod` | Rodar e compilar a API |
| `lint` / `lint:fix` | ESLint |
| `format` / `format:check` | Prettier |
| `typecheck` | `tsc --noEmit` |
| `test` / `test:watch` / `test:ui` / `test:coverage` | Vitest unitário |
| `test:e2e` | supertest + Testcontainers (`test/**/*.e2e-spec.ts`) |
| `test:pw` | Playwright (`playwright/*.pw.ts`) |
| `prepare` | `husky` |

## Como funciona

O projeto vem de `skills/nestjs-setup/templates/project/` e quem cria é o `scripts/init.sh`. O agente não escreve config à mão.

```bash
bash skills/nestjs-setup/scripts/init.sh ../minha-api [minha-api]
```

1. Copia o template e troca `__PROJECT_NAME__` pelo nome do projeto.
2. `git init` (se preciso) e `npm install`.
3. Baixa o Chromium do Playwright.
4. Formata com o Prettier.
5. Roda `lint`, `typecheck` e `build`.
6. Faz o primeiro commit, que já passa pelos hooks e pelo commitlint.

O script recusa uma pasta de destino que já tenha conteúdo.

## Instalação

Clone o repositório e linke a skill:

```bash
git clone https://github.com/claudiosoaresdev/nestjs-setup.git
ln -s "$PWD/nestjs-setup/skills/nestjs-setup" ~/.claude/skills/nestjs-setup
```

## Quando usar

- "Cria uma API NestJS do zero com ESLint, Prettier e Husky."
- "Novo projeto nestjs com Vitest, Testcontainers e Playwright."

Ou chame direto: `/nestjs-setup`.

## Atualizar o template

Edite os arquivos em `skills/nestjs-setup/templates/project/` (mantenha `__PROJECT_NAME__` no `package.json` e no `README.md`), registre no `CHANGELOG.md` e rode `node .github/scripts/validate.mjs`.

## Licença

[MIT](LICENSE)
