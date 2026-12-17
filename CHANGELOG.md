# Changelog

Todas as mudanças relevantes deste projeto são registradas aqui.

O formato segue o [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e o projeto usa [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [Unreleased]

### Removed

- Manifests `.claude-plugin/plugin.json` e `marketplace.json`: a skill é instalada por symlink, como descrito no README.
- Script `deploy` do template, fora da stack de qualidade.

### Fixed

- Referência a `claudiosoaresdev-js-quality-setup` no `SKILL.md` e no README; essa skill não é publicada neste repositório.

## [1.0.0] - 2026-12-17

### Added

- Skill `nestjs-setup` e `scripts/init.sh`, que criam uma API NestJS limpa a partir de `templates/project/`.
- Stack de qualidade: ESLint, Prettier, Husky, lint-staged, commitlint, Vitest (UI, cobertura v8, vitest-mock-extended), supertest, Testcontainers (PostgreSQL) e Playwright.
- Manifests de plugin, validação no CI e teste ponta a ponta.
