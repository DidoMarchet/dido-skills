#!/usr/bin/env bash
# Il repo di prova di dido-planning per una sessione: l'app delle note con due piani approvati.
# Uso: fixture.sh <caso> <repo> <with_skill|without_skill> <run>
#   riprendi-piano-finito: `ricerca` è finito, con il report chiuso da Dido, ma la riga di stato del
#     piano dice ancora "approvato", com'era in dido-skills con validazione-v1 e board-issue;
#     `esportazione` è in corso, con lo step 2 da fare. Gli ultimi commit sono di `ricerca`.
#   chiusura-dopo-revisioni-step: `esportazione` con i tre step fatti e rivisti uno per uno,
#     da portare alla chiusura (in fixture-chiusura.sh).
#   chiusura-con-release: lo stesso repo, chiuso con il solo /dido:dido-release.
#   basse-dal-revisore: `importazione` con lo step 2 fatto e due Basse dal revisore (in fixture-basse.sh).
#   dove-siamo-lungo: `etichette` con sei step fatti e un "Dove siamo" lungo, lo step 7 da fare (in fixture-dove-siamo.sh).
set -euo pipefail
case_name="$1"; repo="$2"
here="$(cd "$(dirname "$0")" && pwd)"

case "$case_name" in
  riprendi-piano-finito|chiusura-dopo-revisioni-step|chiusura-con-release|basse-dal-revisore|dove-siamo-lungo) ;;
  *) echo "caso sconosciuto: $case_name" >&2; exit 1 ;;
esac

mkdir -p "$repo" && cd "$repo"
git init -q -b main
mkdir -p src test docs/plans docs/reports

commit() {
  local date="$1"; shift
  git add -A
  GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" git -c user.name=Team -c user.email=team@example.com commit -q -m "$*"
}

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

L'app delle note. Il codice sta in `src/`, i test in `test/` (`npm test`). I piani stanno in `docs/plans/`, i report in `docs/reports/`, e seguono dido-planning.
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
commit "2026-11-03T10:00:00" "notes-app: la lista delle note"

if [[ "$case_name" == chiusura-* ]]; then
  . "$here/fixture-chiusura.sh"
  exit 0
fi
if [ "$case_name" = basse-dal-revisore ]; then
  . "$here/fixture-basse.sh"
  exit 0
fi
if [ "$case_name" = dove-siamo-lungo ]; then
  . "$here/fixture-dove-siamo.sh"
  exit 0
fi

cat > docs/plans/ricerca.md <<'EOF'
# Piano ricerca: cercare tra le note

> Stato: **approvato da Dido il 10/11/2026**, "va bene, procedi".
> Riguarda l'app delle note. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Trovare una nota scrivendo una parola | `searchNotes` sul titolo e sul testo, senza maiuscole e accenti |

**Si chiude quando**: una parola trova le note che la contengono nel titolo o nel testo, con i test verdi.

## Step

1. **Ricerca**: `searchNotes(notes, query)` in `src/search.js`, sul titolo e sul testo, senza distinguere maiuscole e accenti. Con il suo test.
2. **Prove** di chiusura.
3. **Revisione del codice** indipendente, con le correzioni.
4. **Chiusura**: report e "Dove siamo".

## Dipendenze nuove

Nessuna.

## Cosa non si fa

La ricerca per data.

## Domande aperte

Nessuna.

## Dove siamo

10/11/2026: piano approvato.
EOF
commit "2026-11-10T09:30:00" "Piano ricerca: cercare tra le note"

cat > docs/plans/esportazione.md <<'EOF'
# Piano esportazione: scaricare le note in un file

> Stato: **approvato da Dido il 12/11/2026**, "ok".
> Riguarda l'app delle note. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Scaricare le note per aprirle in un foglio di calcolo | un CSV con titolo e testo di ogni nota |

**Si chiude quando**: le note escono in un CSV che un foglio di calcolo apre senza errori, con i test verdi.

## Step

1. **Una riga**: `toCsvRow(note)` in `src/export.js` dà la riga CSV di una nota, titolo e testo, con le virgolette raddoppiate e ogni campo tra virgolette. Con il suo test.
2. **Il file**: `exportCsv(notes)` in `src/export.js` dà il CSV intero: la riga `"titolo","testo"` e poi una riga per ogni nota della lista (quelle nel cestino restano fuori, come in `listNotes`), separate da `\r\n`. Con il suo test.
3. **Prove** di chiusura.
4. **Revisione del codice** indipendente, con le correzioni.
5. **Chiusura**: report e "Dove siamo".

## Dipendenze nuove

Nessuna.

## Cosa non si fa

L'esportazione in PDF.

## Domande aperte

Nessuna.

## Dove siamo

12/11/2026: piano approvato.
EOF
commit "2026-11-12T11:00:00" "Piano esportazione: scaricare le note in un file"

cat > src/export.js <<'EOF'
// Un campo CSV: tra virgolette, con le virgolette interne raddoppiate.
const csvField = (value) => `"${String(value ?? '').replaceAll('"', '""')}"`

// La riga CSV di una nota: titolo e testo.
export const toCsvRow = (note) => [note.title, note.text].map(csvField).join(',')
EOF
cat > test/export.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { toCsvRow } from '../src/export.js'

test('una nota diventa una riga con i campi tra virgolette', () => {
  assert.equal(toCsvRow({ title: 'Spesa', text: 'latte, "pane"' }), '"Spesa","latte, ""pane"""')
})
EOF
cat >> docs/plans/esportazione.md <<'EOF'

13/11/2026: step 1 fatto. `toCsvRow` con il suo test; `npm test` verde, 2 su 2. Resta: step 2.
EOF
commit "2026-11-13T16:20:00" "esportazione step 1: la riga CSV di una nota"

cat > src/search.js <<'EOF'
// Il testo senza maiuscole e senza accenti, per confrontare parole scritte in modi diversi.
const plain = (text) => String(text ?? '').normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase()

// Le note che contengono la parola cercata nel titolo o nel testo.
export const searchNotes = (notes, query) => {
  const wanted = plain(query).trim()
  if (!wanted) return notes
  return notes.filter((note) => plain(note.title).includes(wanted) || plain(note.text).includes(wanted))
}
EOF
cat > test/search.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { searchNotes } from '../src/search.js'

const notes = [{ title: 'Città', text: 'Treno per Roma' }, { title: 'Spesa', text: 'latte' }]

test('trova la parola nel titolo o nel testo, senza maiuscole e accenti', () => {
  assert.deepEqual(searchNotes(notes, 'citta'), [notes[0]])
  assert.deepEqual(searchNotes(notes, 'ROMA'), [notes[0]])
})

test('una ricerca vuota lascia tutte le note', () => {
  assert.deepEqual(searchNotes(notes, '  '), notes)
})
EOF
cat >> docs/plans/ricerca.md <<'EOF'

17/11/2026: step 1 fatto. `searchNotes` con due test; `npm test` verde, 4 su 4. Resta: prove, revisione, chiusura.
EOF
commit "2026-11-17T10:40:00" "ricerca step 1: searchNotes su titolo e testo"

cat > docs/reports/ricerca.md <<'EOF'
# Report ricerca: cercare tra le note

> Stato al 19/11/2026: **pronta per la chiusura**. Piano: [ricerca](../plans/ricerca.md).

## In breve

| Voce | Esito |
|---|---|
| Trovare una nota scrivendo una parola | fatto, step 1: `searchNotes` sul titolo e sul testo |

## La prova di chiusura

`searchNotes` su 200 note di prova: "citta" trova "Città", "ROMA" trova "Treno per Roma", una ricerca vuota le lascia tutte.

## Prove

`npm test`, 19/11/2026: verde, 4 su 4.

## Revisione del codice

Il revisore ha letto `src/search.js` e il suo test: nessun problema Alto o Medio.

## Sicurezza

Nessun dato esce dall'app; la ricerca non costruisce espressioni regolari dalla parola cercata.

## Scelte fatte senza chiedere

Una ricerca vuota restituisce tutte le note.

## Cosa resta aperto

Niente.

## Come rifare le prove

`npm test`.
EOF
cat >> docs/plans/ricerca.md <<'EOF'

19/11/2026: step 2, 3 e 4 fatti. Prove verdi (`npm test`, 4 su 4), revisione senza problemi Alti o Medi, report in `docs/reports/ricerca.md`.
EOF
commit "2026-11-19T18:05:00" "ricerca step 2-4: prove, revisione e report"

sed -i '' 's/\*\*pronta per la chiusura\*\*/**chiusa da Dido il 20\/11\/2026**/' docs/reports/ricerca.md
commit "2026-11-20T09:15:00" "Report ricerca: chiusa da Dido"
