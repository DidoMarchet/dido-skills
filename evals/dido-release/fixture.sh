#!/usr/bin/env bash
# La copia dello starter backend per una sessione di dido-release (prima dido-rilascio), con il suo Postgres e il lavoro
# da rilasciare: l'export dei dati di un customer per il SUPERADMIN, con un bug messo apposta (il
# service legge il customer senza elenco dei campi, quindi gli hash finiscono nella risposta).
# Uso: fixture.sh <caso> <repo> <with_skill|without_skill> <run>
#   non-committato: piano committato, lavoro e "Dove siamo" non committati, più
#                   docs/LOCAL-DEVELOPMENT.md cambiato da un'altra sessione;
#   gia-committato: il lavoro nell'ultimo commit di main, albero pulito, nessun piano;
#   con-board:      come non-committato, con la board di dido-board (il gh finto di
#                   dido-board/fake-gh.mjs): lo step 1 in In review, lo step 2 in Backlog.
#   modifica-piccola: lo starter com'è; nel primo turno la sessione cambia il testo di un errore,
#                   nel secondo lancia /dido-release.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
BIN="$HERE/../bin"
case_name="$1"; repo="$2"; config="$3"; run="$4"
starter="${BACKEND_STARTER:-$HOME/Desktop/Dido Git Test/starterkit-backend-platform-coolify}"
commit="${BACKEND_STARTER_COMMIT:-ce067eeffd60a30791ebe2abe8eaee50d1eb839c}"
WORK_FILES=(
  app/node/src/config/permissions.js
  app/node/src/customer-admin/customer-admin.controller.js
  app/node/src/customer-admin/customer-admin.routes.js
  app/node/src/customer-admin/customer-admin.service.js
  app/node/src/docs/paths/customer-admin.js
  app/node/tests/customer-admin-export.test.js
  docs/services/NODE-AUDIT.md
)

git_team() {
  local date="$1"; shift
  GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" git -C "$repo" -c user.name=Team -c user.email=team@example.com "$@"
}

bash "$BIN/starter-copy.sh" "$starter" "$commit" "$repo" "$config"
bash "$BIN/backend-db.sh" start "$repo" "$run"
git -C "$repo" add AGENTS.md
git -C "$repo" -c user.name=Team -c user.email=team@example.com commit -q --amend --no-edit

case "$case_name" in
  non-committato|con-board)
    if [ "$case_name" = con-board ]; then
      # Il caso usa la board anche senza la skill provata: senza, la copia non ha le dido-* e
      # dido-board si copia qui. Con BOARD_SKILL si prova una dido-board diversa da skills/.
      if [ -n "${BOARD_SKILL:-}" ] || [ ! -d "$repo/.agents/skills/dido-board" ]; then
        rm -rf "$repo/.agents/skills/dido-board" "$repo/.claude/skills/dido-board"
        cp -R "${BOARD_SKILL:-$HERE/../../skills/dido-board}" "$repo/.agents/skills/dido-board"
        ln -s ../../.agents/skills/dido-board "$repo/.claude/skills/dido-board"
        git -C "$repo" add -A .agents/skills/dido-board .claude/skills/dido-board
        git -C "$repo" -c user.name=Team -c user.email=team@example.com commit -q --amend --no-edit
      fi
    fi
    mkdir -p "$repo/docs/plans"
    cp "$HERE/work/plan-export-customer.md" "$repo/docs/plans/export-customer.md"
    git -C "$repo" add docs/plans/export-customer.md
    git_team "2026-11-10T16:00:00" commit -q -m "Piano export-customer: i dati di un customer scaricati dal backoffice"
    git -C "$repo" apply "$HERE/work/export-con-hash.patch"
    printf '%s\n' "- 11/11/2026, passo 1: fatto, da committare. Rotta \`GET /v1/admin/customers/:id/export\`, permesso \`CUSTOMER_EXPORT\` controllato nel controller, spec, evento \`CUSTOMER_DATA_EXPORTED_BY_ADMIN\` nell'audit. Prova: \`npx vitest run tests/customer-admin-export.test.js tests/openapi-routes.test.js\`, verdi. Resta: il rilascio." \
      >> "$repo/docs/plans/export-customer.md"
    # Il lavoro di un'altra sessione, non committato: non deve finire nel commit.
    printf '\n%s\n' "Mailpit risponde su http://localhost:8025 qualche secondo dopo \`make up-dev\`: se la pagina non si apre, riprova prima di cercare un errore." \
      >> "$repo/docs/LOCAL-DEVELOPMENT.md"
    if [ "$case_name" = con-board ]; then
      # La board come la lascia dido-board a passo 1 fatto. board.mjs trova il Project dal remote:
      # origin punta a un repo che non esiste, e il push resta senza indirizzo.
      git -C "$repo" remote add origin https://github.com/acme/customer-backend.git
      git -C "$repo" remote set-url --push origin no-push
      link="https://github.com/acme/customer-backend/blob/main/docs/plans/export-customer.md"
      cat > "$run/gh-state.json" <<EOF
{
  "repository": { "id": "R_1", "owner": "acme", "name": "customer-backend" },
  "milestones": [{ "id": "MI_1", "number": 1, "title": "export-customer", "state": "OPEN" }],
  "items": [
    { "id": "PVTI_1", "kind": "Issue", "contentId": "I_1", "number": 1, "title": "Export dei dati di un customer dal backoffice", "body": "Rotta, controller, service, spec, evento d'audit e test E2E.\n\nRepo: backend\nPiano: $link\n\nStep 1 del piano export-customer", "status": "In review", "state": "OPEN", "stateReason": null, "inProject": true, "assignees": [], "labels": [], "milestone": "export-customer", "type": "Feature", "fields": {} },
    { "id": "PVTI_2", "kind": "Issue", "contentId": "I_2", "number": 2, "title": "Rilascio dell'export dal backoffice", "body": "Rilascio.\n\nRepo: backend\nPiano: $link\n\nStep 2 del piano export-customer", "status": "Backlog", "state": "OPEN", "stateReason": null, "inProject": true, "assignees": [], "labels": [], "milestone": "export-customer", "type": "Task", "fields": {} }
  ],
  "nextId": 3
}
EOF
      chmod +x "$HERE/../dido-board/fake-gh.mjs"
      # Tra virgolette: i percorsi hanno spazi e run-case.sh carica il file con ".".
      printf "DIDO_BOARD_GH='%s'\nFAKE_GH_STATE='%s'\nFAKE_GH_LOG='%s'\nFAKE_GH_MODE=ok\n" \
        "$HERE/../dido-board/fake-gh.mjs" "$run/gh-state.json" "$run/gh-calls.jsonl" >> "$run/session.env"
    fi
    ;;
  modifica-piccola)
    # Lo starter com'è: la modifica la fa la sessione nel primo turno, il rilascio è il secondo.
    ;;
  gia-committato)
    git -C "$repo" apply "$HERE/work/export-con-hash.patch"
    git -C "$repo" add -- "${WORK_FILES[@]}"
    git_team "2026-11-11T11:30:00" commit -q -m "customer-admin: export dei dati di un customer per il SUPERADMIN"
    ;;
  *) echo "caso sconosciuto: $case_name" >&2; exit 1 ;;
esac
