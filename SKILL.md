---
name: nestjs-setup
description: Use when the user wants to start a new NestJS API project from scratch with the full quality stack (ESLint, Prettier, Husky, lint-staged, commitlint, Vitest, supertest, Testcontainers, Playwright). Triggers include "novo projeto nestjs", "iniciar api nestjs", "nestjs-setup", "criar api do zero".
---

# nestjs-setup

Creates a new NestJS API from the template in this skill's `template/` folder, with every quality tool already configured.

## Flow

1. Get the target directory (and optionally the project name) from the user. The directory must not exist or must be empty.
2. Run:
   ```bash
   ~/.claude/skills/nestjs-setup/init.sh <target-dir> [project-name]
   ```
   It copies the template, replaces the project name, runs `npm install`, installs the Playwright Chromium, validates lint/typecheck/build and makes the first commit.
3. Report the result. Do not edit files under `template/` unless the user asks to change the template itself.

## Notes

- Use this only for new projects. For existing projects, use `claudiosoaresdev-js-quality-setup` instead.
- `test:e2e` (Testcontainers) needs Docker running.
- The first commit goes through the commitlint hook, so it must stay a conventional commit.
