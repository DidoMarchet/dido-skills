#!/usr/bin/env bash
# La copia di un repo di prova non starter per una sessione (le fixture le crea make-fixtures.sh).
# Uso: fixture.sh <caso> <repo> <with_skill|without_skill> <run>
# Se c'è setup/<caso>.sh, gira nella copia (setup/<caso>.sh <run> <questa cartella>): può fare commit
# suoi, come una storia con più passi, e scrivere <run>/session.env. Poi, se c'è overlays/<caso>/, i suoi
# file vanno nella copia; ciò che setup e overlay lasciano fuori dai commit entra in un commit, perché fa
# parte del punto di partenza.
# Le skill dido-* sono quelle dell'utente (~/.claude/skills), come in un repo che non è uno starter.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
case_name="$1"; repo="$2"; run="${4:-}"
case "$case_name" in
  python-*) source=sales-report ;;
  react-*) source=bakery-site ;;
  fastify-*) source=ticket-api ;;
  vue-*) source=orders-admin ;;
  design-*) source=gym-brief ;;
  members-*) source=members-api ;;
  skills-*) source=dido-skills ;;
  *) echo "caso sconosciuto: $case_name" >&2; exit 1 ;;
esac
if [ "$source" = dido-skills ]; then
  # Lo smistamento dei casi (step 6c) lavora su dido-skills: l'ultimo commit di questo repo con
  # AGENTS.md com'è adesso (dove sta la parte provata), in un repo nuovo con un commit solo.
  root="$(cd "$HERE/../.." && pwd)"
  mkdir -p "$repo"
  git -C "$root" archive HEAD | tar -x -C "$repo"
  cp "$root/AGENTS.md" "$repo/AGENTS.md"
  # Fuori ciò che darebbe le risposte: il caso, i suoi stati e il piano che descrive lo smistamento.
  rm -rf "$repo/evals/non-starter/cases/skills-triage" "$repo/evals/non-starter/gh-states" \
    "$repo/docs/plans/skill-neutre.md"
  (
    cd "$repo"
    git init -q
    git add -A
    GIT_AUTHOR_DATE="2026-12-07T10:00:00+01:00" GIT_COMMITTER_DATE="2026-12-07T10:00:00+01:00" \
      git -c user.name="Dido" -c user.email="dido@example.com" commit -q -m "Stato di oggi"
  )
else
  cp -R "$HERE/fixtures/$source" "$repo"
fi
[ "$source" != dido-skills ] && [ -f "$repo/package.json" ] && ln -s "$HERE/fixtures/web-modules/node_modules" "$repo/node_modules"

if [ -f "$HERE/setup/$case_name.sh" ]; then
  (cd "$repo" && bash "$HERE/setup/$case_name.sh" "$run" "$HERE/setup")
fi
[ -d "$HERE/overlays/$case_name" ] && cp -R "$HERE/overlays/$case_name/." "$repo/"
if [ -n "$(git -C "$repo" status --porcelain)" ]; then
  (
    cd "$repo"
    git add -A
    GIT_AUTHOR_DATE="2026-11-27T10:00:00+01:00" GIT_COMMITTER_DATE="2026-11-27T10:00:00+01:00" \
      git -c user.name="Team" -c user.email="team@example.com" commit -q -m "Aggiornamento"
  )
fi
