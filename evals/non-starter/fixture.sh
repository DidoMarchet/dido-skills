#!/usr/bin/env bash
# La copia di un repo di prova non starter per una sessione (le fixture le crea make-fixtures.sh).
# Uso: fixture.sh <caso> <repo> <with_skill|without_skill> <run>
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
