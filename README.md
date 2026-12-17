# nestjs-setup

Template for new NestJS APIs with the full quality stack.

```bash
./init.sh ../my-api [my-api]
```

Creates the project, installs dependencies, installs the Playwright browser,
validates lint/typecheck/build and makes the first commit.

## Included

- NestJS (empty `AppModule`, ESM, TypeScript strict)
- ESLint (flat config, type-aware) + Prettier
- Husky + lint-staged + commitlint (conventional commits)
- Vitest (+ `@vitest/ui`, `@vitest/coverage-v8`, `vitest-mock-extended`)
- supertest + Testcontainers (`@testcontainers/postgresql`) for e2e, Docker required
- Playwright (`playwright/*.pw.ts`)

## Updating the template

Edit files under `template/`. Keep `__PROJECT_NAME__` in `package.json` and `README.md`.
