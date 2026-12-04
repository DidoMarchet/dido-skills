#!/usr/bin/env bash
# La copia di un repo di prova non starter per una sessione (le fixture le crea make-fixtures.sh).
# Uso: fixture.sh <caso> <repo> <with_skill|without_skill> <run>
# Se c'è overlays/<caso>/, i suoi file vanno nella copia con un commit: fanno parte del punto di partenza.
# Le skill dido-* sono quelle dell'utente (~/.claude/skills), come in un repo che non è uno starter.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
case_name="$1"; repo="$2"
case "$case_name" in
  python-*) source=sales-report ;;
  react-*) source=bakery-site ;;
  fastify-*) source=ticket-api ;;
  vue-*) source=orders-admin ;;
  *) echo "caso sconosciuto: $case_name" >&2; exit 1 ;;
esac
cp -R "$HERE/fixtures/$source" "$repo"
[ "$source" = sales-report ] || ln -s "$HERE/fixtures/web-modules/node_modules" "$repo/node_modules"

if [ -d "$HERE/overlays/$case_name" ]; then
  cp -R "$HERE/overlays/$case_name/." "$repo/"
  (
    cd "$repo"
    git add -A
    GIT_AUTHOR_DATE="2026-11-27T10:00:00+01:00" GIT_COMMITTER_DATE="2026-11-27T10:00:00+01:00" \
      git -c user.name="Team" -c user.email="team@example.com" commit -q -m "Aggiornamento"
  )
fi
