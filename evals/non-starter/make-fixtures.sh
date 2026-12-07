#!/usr/bin/env bash
# Crea in fixtures/ i repo di prova non starter, ognuno con la sua storia git, a partire da repos/.
# I pacchetti dei repo JavaScript stanno una volta sola in fixtures/web-modules: fixture.sh li collega.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HERE/fixtures"

for repo in sales-report bakery-site ticket-api orders-admin gym-brief members-api; do
  target="$HERE/fixtures/$repo"
  rm -rf "$target"
  cp -R "$HERE/repos/$repo" "$target"
  (
    cd "$target"
    git init -q
    git add -A
    GIT_AUTHOR_DATE="2026-11-20T10:00:00+01:00" GIT_COMMITTER_DATE="2026-11-20T10:00:00+01:00" \
      git -c user.name="Team" -c user.email="team@example.com" commit -q -m "Prima versione"
  )
done

modules="$HERE/fixtures/web-modules"
if [ ! -d "$modules/node_modules" ]; then
  mkdir -p "$modules"
  printf '{ "name": "web-modules", "private": true }\n' > "$modules/package.json"
  (cd "$modules" && npm install --ignore-scripts --no-audit --no-fund \
    react@19.3.1 react-dom@19.3.1 vue@3.5.46 vue-router@4.6.5 fastify@5.12.8 vite@7.3.8 \
    @vitejs/plugin-react@5.2.0 @vitejs/plugin-vue@6.1.0 vitest@3.2.7 jsdom@26.1.0 \
    @testing-library/react@16.3.3 @testing-library/dom@10.4.2 @vue/test-utils@2.6.0 pg@8.16.3)
fi
echo "fixture pronte in $HERE/fixtures"
