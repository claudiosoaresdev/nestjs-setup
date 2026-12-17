#!/usr/bin/env bash
# Usage: ./init.sh <target-dir> [project-name]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:?usage: init.sh <target-dir> [project-name]}"
NAME="${2:-$(basename "$TARGET")}"

if [ -e "$TARGET" ] && [ -n "$(ls -A "$TARGET" 2>/dev/null)" ]; then
  echo "error: $TARGET exists and is not empty" >&2; exit 1
fi
mkdir -p "$TARGET"
cp -R "$HERE/template/." "$TARGET/"
cd "$TARGET"
grep -rl '__PROJECT_NAME__' . | xargs sed -i.bak "s/__PROJECT_NAME__/$NAME/g"
find . -name '*.bak' -delete

[ -d .git ] || git init -q -b main
npm install
npx playwright install chromium
npx prettier --write . >/dev/null
npm run lint && npm run typecheck && npm run build
git add -A
git commit -q -m "chore: initial project setup"
echo "ok: $NAME ready in $TARGET"
