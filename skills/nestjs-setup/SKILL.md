---
name: nestjs-setup
description: Cria um projeto NestJS (API) do zero, sem código de exemplo, com a stack de qualidade já configurada - ESLint (flat config type-aware + eslint-config-prettier), Prettier, Husky, lint-staged, commitlint (conventional commits), Vitest (+ UI, cobertura v8, vitest-mock-extended), supertest, Testcontainers (PostgreSQL) e Playwright - e valida tudo no fim com o primeiro commit. Use quando o usuário pedir "novo projeto nestjs", "iniciar api nestjs", "criar api do zero", "nestjs com eslint, prettier, husky e vitest", ou rodar /nestjs-setup. Para projeto que já existe, use a skill de qualidade (claudiosoaresdev-js-quality-setup).
license: MIT
metadata:
  author: claudiosoaresdev
  version: "1.0.0"
---

# nestjs-setup

Cria uma API NestJS nova e limpa (módulo raiz vazio, ESM, TypeScript strict) com a stack de qualidade completa. Não instala libs de app (banco, auth, ORM): isso fica para depois.

O projeto vem de `templates/project/` e quem cria é o `scripts/init.sh`. Não escreva as configs à mão.

`<skill>` abaixo é a pasta desta skill (onde está este `SKILL.md`).

## Passo 1 — Perguntar

Pergunte a pasta de destino e, se quiser, o nome do projeto (padrão: nome da pasta). A pasta não pode existir com conteúdo: o script recusa.

## Passo 2 — Criar

```bash
bash "<skill>/scripts/init.sh" <pasta-destino> [nome-do-projeto]
```

O script:

1. copia `templates/project/` e troca `__PROJECT_NAME__` pelo nome do projeto;
2. faz `git init` (se preciso) e `npm install`;
3. baixa o Chromium do Playwright;
4. formata o projeto com o Prettier;
5. roda `lint`, `typecheck` e `build`;
6. faz o primeiro commit (`chore: initial project setup`), que já passa pelos hooks do Husky e pelo commitlint.

Não declare pronto se algum passo falhar: mostre o erro.

## Passo 3 — Resumir

Diga o que foi criado, os scripts disponíveis e o que ficou pendente (CI, banco, `.env`). Avise que `npm run test:e2e` precisa do Docker rodando.

## O que vem no projeto

| Ferramenta | Arquivos e scripts |
| --- | --- |
| ESLint + Prettier | `eslint.config.mjs`, `.prettierrc`, `.prettierignore`; `lint`, `lint:fix`, `format`, `format:check`, `typecheck` |
| Husky + lint-staged + commitlint | `.husky/pre-commit`, `.husky/commit-msg`, `lint-staged.config.mjs`, `commitlint.config.mjs`; `prepare` |
| Vitest | `vitest.config.ts` (unitários em `src/**/*.spec.ts`, cobertura v8); `test`, `test:watch`, `test:ui`, `test:coverage`, `test:debug` |
| supertest + Testcontainers | `vitest.config.e2e.ts` (`test/**/*.e2e-spec.ts`, timeouts altos, sem paralelismo); `test:e2e` |
| Playwright | `playwright.config.ts`, pasta `playwright/` (`*.pw.ts`); `test:pw` |

## Decisões (explique em uma frase cada no resumo)

| Escolha | Motivo |
| --- | --- |
| `eslint-config-prettier`, sem `eslint-plugin-prettier` | O Prettier formata, o ESLint aponta problemas de código: mais rápido e sem conflito |
| Regras type-aware com `projectService` | Pega `no-floating-promises` e erros que só o tipo revela |
| `resolve.tsconfigPaths` no Vitest | O Vite resolve os paths do `tsconfig.json` sem plugin |
| Unitários só em `src`, Playwright em `playwright/*.pw.ts` | Um runner não pega os testes do outro |
| e2e sem paralelismo e com timeouts altos | Containers sobem devagar e dividem o Docker |
| Husky 9 com `"prepare": "husky"` | Sintaxe atual |
| `npx --no --` no `commit-msg` | Não deixa o `npx` baixar pacote dentro do hook |

## Armadilhas

- **Corpo do commit:** o commitlint barra linhas com mais de 100 caracteres.
- **Docker desligado:** `test:e2e` com Testcontainers falha; os testes unitários não dependem dele.
- **Windows:** os hooks precisam do Git Bash.
- **lint-staged:** nunca `eslint .` no config; ele passa só os arquivos staged.
