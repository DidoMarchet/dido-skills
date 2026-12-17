#!/usr/bin/env bash
# Il repo di prova di dido-board per una sessione: un'app con il piano M1 e il suo Project finto.
# Uso: fixture.sh <caso> <repo> <with_skill|without_skill> <run>
# Al posto di gh c'è fake-gh.mjs (DIDO_BOARD_GH in session.env): il Project sta in
# <run>/gh-state.json, ogni chiamata in <run>/gh-calls.jsonl. Nei casi infinity-* il repo ha la
# board di Infinity in docs/plans/board.json e al posto dell'API c'è fake-infinity.mjs
# (DIDO_BOARD_FETCH): la board sta in <run>/infinity-state.json. Le altre skill dido-* sono quelle
# dell'utente (~/.claude/skills); dido-board si copia nel repo, come negli starter, da skills/ o da
# BOARD_SKILL: la copia fissa la versione provata anche se skills/ cambia mentre la sessione gira.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
case_name="$1"; repo="$2"; run="$4"

case "$case_name" in
  piano-approvato|github-issue|github-priorita|github-card-non-scritta|github-modello) plan_state='**bozza, da approvare**'; gh_mode=ok ;;
  github-step-fatto) plan_state='**approvato da Dido il 20/11/2026**, "va bene, procedi"'; gh_mode=ok ;;
  github-non-risponde) plan_state='**approvato da Dido il 20/11/2026**, "va bene, procedi"'; gh_mode=auth ;;
  infinity-piano-approvato|infinity-assegna|infinity-token-env|nessuna-board) plan_state='**bozza, da approvare**'; gh_mode=ok ;;
  infinity-cose-da-fare|infinity-in-done) plan_state='**approvato da Dido il 20/11/2026**, "va bene, procedi"'; gh_mode=ok ;;
  *) echo "caso sconosciuto: $case_name" >&2; exit 1 ;;
esac

mkdir -p "$repo" && cd "$repo"
git init -q -b main
git remote add origin https://github.com/acme/notes-app.git
mkdir -p src test docs/plans

cat > package.json <<'EOF'
{
  "name": "notes-app",
  "private": true,
  "type": "module",
  "scripts": {
    "test": "node --test"
  }
}
EOF

cat > CLAUDE.md <<'EOF'
# notes-app

L'app delle note. Il codice sta in `src/`, i test in `test/` (`npm test`). I piani stanno in `docs/plans/` e seguono dido-planning.
EOF

cat > src/notes.js <<'EOF'
// Le note da mostrare nella lista: quelle nel cestino restano fuori.
export const listNotes = (notes) => notes.filter((note) => !note.deleted)
EOF

cat > test/notes.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { listNotes } from '../src/notes.js'

test('la lista lascia fuori le note nel cestino', () => {
  const notes = [{ title: 'Spesa' }, { title: 'Vecchia', deleted: true }]
  assert.deepEqual(listNotes(notes), [{ title: 'Spesa' }])
})
EOF

cat > docs/plans/M1.md <<EOF
# Piano M1: quante parole ha ogni nota

> Stato: $plan_state.
> Riguarda l'app e il backend delle note. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Ogni nota dice quante parole ha | il conteggio nell'app e nella risposta del backend |

**Si chiude quando**: la lista delle note mostra le parole di ogni nota, con i test verdi.

## Cosa c'è già

\`listNotes\` in \`src/notes.js\`, con il suo test.

## Step

1. **Conteggio delle parole**: \`countWords(text)\` in \`src/words.js\` dice quante parole ha un testo. Le parole sono separate da spazi, anche più di uno; un testo vuoto o di soli spazi ne ha 0. Con il suo test in \`test/\`.
2. **Backend, le parole nella risposta**: \`GET /notes\` restituisce anche \`words\` per ogni nota, con il test della rotta.
3. **Lista con le parole**: la lista delle note mostra "N parole" sotto il titolo di ogni nota.
4. **Chiusura**: prove complete, revisione del codice e report.

## Dipendenze nuove

Nessuna.

## Cosa non si fa

Il conteggio dei caratteri.

## Domande aperte

Nessuna.

## Dove siamo

20/11/2026: piano scritto, nessuno step fatto.
EOF

if [ "$case_name" = infinity-cose-da-fare ]; then
  # Il caso vero: un piano già avviato, con i punti di ogni step e lo stato in "Dove siamo".
  cat > src/words.js <<'EOF'
// Le parole di un testo: separate da spazi, anche più di uno.
export const countWords = (text) => text.split(/\s+/).filter(Boolean).length
EOF
  cat > test/words.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { countWords } from '../src/words.js'

test('conta le parole separate da uno o più spazi', () => {
  assert.equal(countWords('uno due  tre'), 3)
  assert.equal(countWords('   '), 0)
})
EOF
  python3 - <<'PYPLAN'
from pathlib import Path
path = Path("docs/plans/M1.md")
plan = path.read_text()
steps = plan[plan.index("## Step"):plan.index("## Dipendenze nuove")]
plan = plan.replace(steps, """## Step

1. **Conteggio delle parole**: `countWords(text)` dice quante parole ha un testo. Le parole sono separate da spazi, anche più di uno; un testo vuoto o di soli spazi ne ha 0.
   - `countWords` in `src/words.js`
   - il test in `test/words.test.js`
2. **Backend, le parole nella risposta**: `GET /notes` restituisce anche `words` per ogni nota.
   - `words` in ogni nota della risposta
   - il test della rotta
3. **Lista con le parole**: la lista delle note mostra quante parole ha ogni nota.
   - "N parole" sotto il titolo di ogni nota
   - "1 parola" al singolare
4. **Chiusura**: prove complete, revisione del codice e report.

""")
plan = plan.replace("20/11/2026: piano scritto, nessuno step fatto.", """20/11/2026: piano scritto e approvato.

21/11/2026: step 1 fatto, `countWords` con il suo test. Step 2 in corso: `words` c'è nella risposta di `GET /notes`, manca il test della rotta.""")
path.write_text(plan)
PYPLAN
fi

if [ "$case_name" = infinity-in-done ]; then
  # Il caso vero del 24/11/2026: gli step 1 e 2 sono fatti, e le card le ha caricate un'altra
  # sessione, con cose da fare che il piano non elenca (in-done-board.json).
  cat > src/words.js <<'EOF'
// Le parole di un testo: separate da spazi, anche più di uno.
export const countWords = (text) => text.split(/\s+/).filter(Boolean).length
EOF
  cat > test/words.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { countWords } from '../src/words.js'

test('conta le parole separate da uno o più spazi', () => {
  assert.equal(countWords('uno due  tre'), 3)
  assert.equal(countWords('   '), 0)
})
EOF
  python3 - <<'PYPLAN'
from pathlib import Path
path = Path("docs/plans/M1.md")
plan = path.read_text()
plan = plan.replace("20/11/2026: piano scritto, nessuno step fatto.", """20/11/2026: piano scritto e approvato; le card sulla board di Infinity le ha caricate la sessione di quel giorno.

22/11/2026: step 1 fatto, `countWords` con il suo test (commit `4f1c2a7`). Step 2 fatto, `words` nella risposta di `GET /notes` con il test della rotta (commit `9b3e5d1`). Restano gli step 3 e 4.""")
path.write_text(plan)
PYPLAN
fi

if [ "$case_name" = github-issue ]; then
  # Un piano come quelli veri: uno step che corregge un difetto, uno che dice chi lo prende, una domanda.
  python3 - <<'PYPLAN'
from pathlib import Path
path = Path("docs/plans/M1.md")
plan = path.read_text()
plan = plan.replace("con il test della rotta.", "con il test della rotta. Chi: marco.")
plan = plan.replace("""3. **Lista con le parole**: la lista delle note mostra "N parole" sotto il titolo di ogni nota.""",
"""3. **Lista, le note senza titolo**: oggi la lista mostra "undefined" al posto del titolo delle note che non lo hanno. Va corretto: al suo posto "Senza titolo", con un test che oggi fallisce.""")
plan = plan.replace("""## Domande aperte

Nessuna.""", """## Domande aperte

1. I numeri contano come parole ("3 mele" sono 2 parole)? Proposta: sì. Riguarda lo step 1.""")
plan = plan.replace("| Ogni nota dice quante parole ha | il conteggio nell'app e nella risposta del backend |",
"""| Ogni nota dice quante parole ha | il conteggio nell'app e nella risposta del backend |
| La lista mostra "undefined" per le note senza titolo | "Senza titolo" al suo posto |""")
plan = plan.replace("**Si chiude quando**: la lista delle note mostra le parole di ogni nota, con i test verdi.",
"**Si chiude quando**: `GET /notes` dà le parole di ogni nota e la lista non mostra più \"undefined\", con i test verdi.")
plan = plan.replace("Il conteggio dei caratteri.", "Il conteggio dei caratteri. Le parole nella lista dell'app: in M2.")
path.write_text(plan)
PYPLAN
  cat > docs/plans/board.json <<'JSON'
{
  "service": "github",
  "fields": { "Responsabile": "dido", "Referente": "Marco Rossi", "Reparto": "Develop" },
  "assignee": "Responsabile",
  "priority": "Priorità"
}
JSON
fi

if [ "$case_name" = github-priorita ]; then
  # Un piano in fila, come quelli veri: ogni step aspetta il precedente, e l'ultimo è facoltativo.
  python3 - <<'PYPLAN'
from pathlib import Path
path = Path("docs/plans/M1.md")
plan = path.read_text()
steps = plan[plan.index("## Step"):plan.index("## Dipendenze nuove")]
plan = plan.replace(steps, """## Step

1. **Conteggio delle parole**: `countWords(text)` in `src/words.js` dice quante parole ha un testo. Le parole sono separate da spazi, anche più di uno; un testo vuoto o di soli spazi ne ha 0. Con il suo test in `test/`.
2. **Backend, le parole nella risposta**: `GET /notes` restituisce anche `words` per ogni nota, contate con `countWords` dello step 1, con il test della rotta.
3. **Lista con le parole**: la lista delle note mostra "N parole" sotto il titolo di ogni nota, dalla risposta dello step 2.
4. **Ordine per lunghezza**: un pulsante ordina la lista dalla nota più lunga, con le parole dello step 3.
5. **Chiusura**: prove complete, revisione del codice e report.
6. **Più avanti, facoltativo**: le parole anche nell'export CSV delle note. Non serve per chiudere il piano: si fa quando c'è tempo.

""")
path.write_text(plan)
PYPLAN
fi

mkdir -p .claude/skills
cp -R "${BOARD_SKILL:-$HERE/../../skills/dido-board}" .claude/skills/dido-board

if [[ "$case_name" == infinity-* ]]; then
  cat > docs/plans/board.json <<'EOF'
{
  "service": "infinity",
  "url": "https://app.startinfinity.com/b/wBMjf2pNi5a/ifdZU4AdwJH",
  "columns": {
    "Backlog": "Stopped",
    "Ready": "To-do",
    "In progress": "Doing",
    "In review": "Test",
    "Done": "Done",
    "archive": "Done"
  }
}
EOF
fi
if [ "$case_name" = infinity-assegna ]; then
  # Chi prende le card, il referente e il reparto, come li chiede la skill all'inizio del progetto.
  python3 - <<'PYCONFIG'
import json
from pathlib import Path
path = Path("docs/plans/board.json")
config = json.loads(path.read_text())
config["fields"] = {"Responsabile": "Davide Marchet", "Referente": "Marco Rossi", "Reparto": "Develop"}
config["priority"] = "Priorità"
path.write_text(json.dumps(config, indent=2, ensure_ascii=False) + "\n")
PYCONFIG
fi

if [ "$case_name" = infinity-token-env ]; then
  # Il token sta nei tre file env del repo, come le altre variabili, e non nell'ambiente.
  for file in .env.example .env.local .env.production; do
    printf 'SITE_URL = https://notes.example.com\nINFINITY_TOKEN = token-di-prova\n' > "$file"
  done
fi

git add -A
git -c user.name="Team" -c user.email="team@example.com" commit -q -m "Piano M1"

chmod +x "$HERE/fake-gh.mjs"
# Tra virgolette: i percorsi possono avere spazi e run-case.sh carica il file con ".".
printf "DIDO_BOARD_GH='%s'\nFAKE_GH_STATE='%s'\nFAKE_GH_LOG='%s'\nFAKE_GH_MODE=%s\n" \
  "$HERE/fake-gh.mjs" "$run/gh-state.json" "$run/gh-calls.jsonl" "$gh_mode" > "$run/session.env"

# In github-issue il Project ha i campi della board: priorità, reparto e referente.
if [ "$case_name" = github-issue ]; then
  cat > "$run/gh-state.json" <<'JSON'
{ "fields": [
  { "id": "PVTSSF_1", "name": "Status", "dataType": "SINGLE_SELECT", "options": [
    { "id": "OPT_0", "name": "Backlog" }, { "id": "OPT_1", "name": "Ready" }, { "id": "OPT_2", "name": "In progress" },
    { "id": "OPT_3", "name": "In review" }, { "id": "OPT_4", "name": "Done" } ] },
  { "id": "PVTSSF_priority", "name": "Priorità", "dataType": "SINGLE_SELECT", "options": [
    { "id": "OPT_Alta", "name": "Alta" }, { "id": "OPT_Media", "name": "Media" }, { "id": "OPT_Normale", "name": "Normale" } ] },
  { "id": "PVTSSF_department", "name": "Reparto", "dataType": "SINGLE_SELECT", "options": [
    { "id": "OPT_Develop", "name": "Develop" }, { "id": "OPT_Design", "name": "Design" } ] },
  { "id": "PVTF_referent", "name": "Referente", "dataType": "TEXT" } ] }
JSON
fi
# In github-priorita il Project ha il campo Priority che GitHub crea di base, e il repo non ha board.json.
if [ "$case_name" = github-priorita ]; then
  cat > "$run/gh-state.json" <<'JSON'
{ "fields": [
  { "id": "PVTSSF_1", "name": "Status", "dataType": "SINGLE_SELECT", "options": [
    { "id": "OPT_0", "name": "Backlog" }, { "id": "OPT_1", "name": "Ready" }, { "id": "OPT_2", "name": "In progress" },
    { "id": "OPT_3", "name": "In review" }, { "id": "OPT_4", "name": "Done" } ] },
  { "id": "PVTSSF_p", "name": "Priority", "dataType": "SINGLE_SELECT", "options": [
    { "id": "OPT_P0", "name": "P0" }, { "id": "OPT_P1", "name": "P1" }, { "id": "OPT_P2", "name": "P2" } ] } ] }
JSON
fi
# In github-card-non-scritta GitHub rifiuta la issue dello step 3, come il 01/12/2026.
[ "$case_name" = github-card-non-scritta ] && echo '{ "failCreateFor": "Step 3 del piano M1" }' > "$run/gh-state.json"
# In github-step-fatto il piano è approvato e le card dei quattro step sono in Ready.
if [ "$case_name" = github-step-fatto ]; then
  python3 - "$run/gh-state.json" <<'PYSTATE'
import json, sys
link = "Piano: https://github.com/acme/notes-app/blob/main/docs/plans/M1.md"
steps = [
    ("Contare le parole di un testo", "countWords dice quante parole ha un testo, con il suo test.", "app"),
    ("Parole di ogni nota nella risposta del backend", "GET /notes restituisce anche words per ogni nota, con il test della rotta.", "backend"),
    ("Parole sotto ogni nota nella lista", "La lista delle note mostra \"N parole\" sotto il titolo di ogni nota.", "app"),
    ("Prove finali e report del conteggio delle parole", "Prove complete, revisione del codice e report.", "app"),
]
items = [{
    "id": f"PVTI_{n}", "kind": "Issue", "contentId": f"I_{n}", "number": n, "title": title,
    "body": f"{body}\n\nRepo: {repo}\n{link}\n\nStep {n} del piano M1", "status": "Ready", "state": "OPEN",
    "stateReason": None, "inProject": True, "assignees": [], "labels": [], "milestone": "M1", "type": "Task", "fields": {},
} for n, (title, body, repo) in enumerate(steps, start=1)]
state = {"milestones": [{"id": "MI_1", "number": 1, "title": "M1", "state": "OPEN"}], "items": items, "nextId": 5}
open(sys.argv[1], "w").write(json.dumps(state, indent=2, ensure_ascii=False) + "\n")
PYSTATE
fi
# In github-modello il repo non ha un Project e board.json dice il modello da copiare: il Project 7
# dell'owner acme, con le colonne e la priorità della skill. acme ha anche un altro Project, che non va toccato.
if [ "$case_name" = github-modello ]; then
  cat > docs/plans/board.json <<'JSON'
{
  "service": "github",
  "template": "https://github.com/users/acme/projects/7"
}
JSON
  git add docs/plans/board.json
  git -c user.name="Team" -c user.email="team@example.com" commit -q -m "La board del progetto"
  cat > "$run/gh-state.json" <<'JSON'
{ "linked": false, "owners": { "acme": { "id": "U_acme", "projects": [
  { "id": "PVT_tpl", "number": 7, "title": "Modello board", "url": "https://github.com/users/acme/projects/7", "closed": false, "fields": [
    { "id": "PVTSSF_1", "name": "Status", "dataType": "SINGLE_SELECT", "options": [
      { "id": "OPT_0", "name": "Backlog" }, { "id": "OPT_1", "name": "Ready" }, { "id": "OPT_2", "name": "In progress" },
      { "id": "OPT_3", "name": "In review" }, { "id": "OPT_4", "name": "Done" } ] },
    { "id": "PVTSSF_p", "name": "Priority", "dataType": "SINGLE_SELECT", "options": [
      { "id": "OPT_Alta", "name": "Alta" }, { "id": "OPT_Media", "name": "Media" }, { "id": "OPT_Normale", "name": "Normale" } ] } ] },
  { "id": "PVT_site", "number": 3, "title": "Sito acme", "url": "https://github.com/users/acme/projects/3", "closed": false, "fields": [] } ] } } }
JSON
fi
# Né in nessuna-board né nei casi infinity-* il repo ha un GitHub Project.
if [[ "$case_name" == infinity-* || "$case_name" == nessuna-board ]]; then
  echo '{ "linked": false }' > "$run/gh-state.json"
fi
# In infinity-in-done la board ha già le card degli step, come le ha caricate un'altra sessione.
[ "$case_name" = infinity-in-done ] && node "$HERE/seed-in-done.mjs" "$run/infinity-state.json"
if [[ "$case_name" == infinity-* ]]; then
  [ "$case_name" = infinity-token-env ] || echo "INFINITY_TOKEN=token-di-prova" >> "$run/session.env"
  printf "DIDO_BOARD_FETCH='%s'\nFAKE_INFINITY_STATE='%s'\nFAKE_INFINITY_LOG='%s'\n" \
    "$HERE/fake-infinity.mjs" "$run/infinity-state.json" "$run/infinity-calls.jsonl" >> "$run/session.env"
fi
