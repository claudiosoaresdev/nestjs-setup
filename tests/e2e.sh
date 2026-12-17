#!/usr/bin/env bash
# Ponta a ponta: init.sh → lint, typecheck, testes e commitlint no projeto gerado.
# Precisa de rede. Uso: bash tests/e2e.sh [pasta-de-trabalho]
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
work="${1:-$(mktemp -d)}"
mkdir -p "$work"
export GIT_AUTHOR_NAME=ci GIT_AUTHOR_EMAIL=ci@example.com GIT_COMMITTER_NAME=ci GIT_COMMITTER_EMAIL=ci@example.com

bash "$here/skills/nestjs-setup/scripts/init.sh" "$work/app" app
cd "$work/app"
npm run format:check
npm test
git log --oneline | grep -q "chore: initial project setup"
echo "mensagem fora do padrão" | npx --no -- commitlint >/dev/null 2>&1 && { echo "commitlint deveria rejeitar" >&2; exit 1; }
# a pasta não pode ser reutilizada
bash "$here/skills/nestjs-setup/scripts/init.sh" "$work/app" app >/dev/null 2>&1 && { echo "init.sh deveria recusar pasta não vazia" >&2; exit 1; }
echo "e2e ok"
