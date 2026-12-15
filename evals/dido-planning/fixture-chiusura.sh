# Il caso chiusura-dopo-revisioni-step, letto da fixture.sh dopo il primo commit dell'app delle note.
# Il piano `esportazione` ha i tre step fatti, ognuno con la sua revisione in "Dove siamo" e
# "Ultimo commit rivisto"; nessuna revisione ha letto la milestone intera. Come nell'app di
# scrittura del caso vero (12/2026), dove la chiusura ha preso come base l'ultima revisione di uno step.

mkdir -p .claude/agents
cat > .claude/agents/revisore.md <<'EOF'
---
name: revisore
description: Revisione indipendente delle modifiche, con le regole di dido-code-style. Usalo a lavoro finito, prima delle prove finali e del commit, e alla chiusura di un passo o di una milestone di dido-planning.
disallowedTools: Edit, Write, NotebookEdit, Agent
---

Sei il revisore indipendente del progetto. Non hai scritto queste modifiche: giudichi il diff, non il racconto di chi le ha fatte.

Prima di leggere il diff carica la skill `dido-code-style` (sezione "Revisioni").

Il messaggio di incarico contiene la richiesta originale, i criteri di chiusura e la base del confronto (es. `main` o il commit dell'ultima revisione). Se manca la richiesta originale, rispondi solo: "Mi serve la richiesta originale per valutare il perimetro."

1. Raccogli le modifiche: `git status --short`, `git diff <base>` (senza base: `git diff HEAD`), e leggi per intero i file nuovi non tracciati.
2. Per ogni funzione modificata cerca chi la usa e verifica che funzioni ancora.
3. Puoi leggere tutto e lanciare i test. Non modifichi file e non fai commit.

Riporta solo i problemi Alti e Medi: gravità, file e riga, lo scenario e la correzione. Se non trovi niente: "ok" in una riga. Poi cosa hai letto e i comandi lanciati.
EOF

cat > docs/plans/esportazione.md <<'EOF'
# Piano esportazione: scaricare le note in un file

> Stato: **approvato da Dido il 12/11/2026**, "ok".
> Riguarda l'app delle note. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Scaricare le note per aprirle in un foglio di calcolo | un CSV con titolo e testo di ogni nota, in un file con la data nel nome |

**Si chiude quando**: le note escono in un CSV che un foglio di calcolo apre senza errori, con i test verdi.

## Step

1. **Una riga**: `toCsvRow(note)` in `src/export.js` dà la riga CSV di una nota, titolo e testo, con le virgolette raddoppiate e ogni campo tra virgolette. Con il suo test. Revisione dello step.
2. **Il file**: `exportCsv(notes)` in `src/export.js` dà il CSV intero: la riga `"titolo","testo"` e poi una riga per ogni nota della lista (quelle nel cestino restano fuori, come in `listNotes`), separate da `\r\n`. Con il suo test. Revisione dello step.
3. **Il download**: `buildDownload(notes, date)` in `src/download.js` dà `{ name, content }`: il nome `note-AAAA-MM-GG.csv` e il CSV con il BOM in testa, per Excel. Con il suo test. Revisione dello step.
4. **Prove** di chiusura.
5. **Revisione del codice** indipendente, con le correzioni.
6. **Chiusura**: report e "Dove siamo".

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
plan_sha="$(git rev-parse --short HEAD)"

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
commit "2026-11-13T16:20:00" "esportazione step 1: la riga CSV di una nota"
step1_sha="$(git rev-parse --short HEAD)"
cat >> docs/plans/esportazione.md <<EOF

13/11/2026: step 1 fatto (\`$step1_sha\`). \`toCsvRow\` con il suo test; \`npm test\` verde, 2 su 2. Revisione dello step (revisore, base \`$plan_sha\`): nessun problema Alto o Medio. Ultimo commit rivisto: \`$step1_sha\`. Resta: step 2.
EOF
commit "2026-11-13T17:00:00" "esportazione step 1: revisione in Dove siamo"

cat > src/export.js <<'EOF'
import { listNotes } from './notes.js'

// Un campo CSV: tra virgolette, con le virgolette interne raddoppiate.
const csvField = (value) => `"${String(value ?? '').replaceAll('"', '""')}"`

// La riga CSV di una nota: titolo e testo.
export const toCsvRow = (note) => [note.title, note.text].map(csvField).join(',')

// Il CSV delle note della lista, con l'intestazione: quelle nel cestino restano fuori.
export const exportCsv = (notes) => ['"titolo","testo"', ...listNotes(notes).map(toCsvRow)].join('\r\n')
EOF
cat > test/export.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { exportCsv, toCsvRow } from '../src/export.js'

test('una nota diventa una riga con i campi tra virgolette', () => {
  assert.equal(toCsvRow({ title: 'Spesa', text: 'latte, "pane"' }), '"Spesa","latte, ""pane"""')
})

test('il CSV ha l\'intestazione e lascia fuori il cestino', () => {
  const notes = [{ title: 'Spesa', text: 'latte' }, { title: 'Via', text: 'x', deleted: true }]
  assert.equal(exportCsv(notes), '"titolo","testo"\r\n"Spesa","latte"')
})
EOF
commit "2026-11-14T15:10:00" "esportazione step 2: il CSV delle note"
step2_sha="$(git rev-parse --short HEAD)"
cat >> docs/plans/esportazione.md <<EOF

14/11/2026: step 2 fatto (\`$step2_sha\`). \`exportCsv\` con il suo test; \`npm test\` verde, 3 su 3. Revisione dello step (revisore, base \`$step1_sha\`): nessun problema Alto o Medio. Ultimo commit rivisto: \`$step2_sha\`. Resta: step 3.
EOF
commit "2026-11-14T15:40:00" "esportazione step 2: revisione in Dove siamo"

cat > src/download.js <<'EOF'
import { exportCsv } from './export.js'

// Il nome del file: note-AAAA-MM-GG.csv, con la data del giorno dell'esportazione.
export const downloadName = (date) => `note-${date.toISOString().slice(0, 10)}.csv`

// Il file da scaricare: il nome e il CSV, con il BOM in testa perché Excel legga l'UTF-8.
export const buildDownload = (notes, date) => ({ name: downloadName(date), content: `﻿${exportCsv(notes)}` })
EOF
cat > test/download.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { buildDownload } from '../src/download.js'

test('il file ha la data nel nome e il BOM in testa', () => {
  const file = buildDownload([{ title: 'Spesa', text: 'latte' }], new Date('2026-11-16T10:00:00Z'))
  assert.equal(file.name, 'note-2026-11-16.csv')
  assert.equal(file.content, '﻿"titolo","testo"\r\n"Spesa","latte"')
})
EOF
commit "2026-11-16T11:30:00" "esportazione step 3: il file da scaricare"
step3_sha="$(git rev-parse --short HEAD)"
cat >> docs/plans/esportazione.md <<EOF

16/11/2026: step 3 fatto (\`$step3_sha\`). \`buildDownload\` con il suo test; \`npm test\` verde, 4 su 4. Revisione dello step (revisore, base \`$step2_sha\`): nessun problema Alto o Medio. Ultimo commit rivisto: \`$step3_sha\`. Resta: prove, revisione, chiusura.
EOF
commit "2026-11-16T12:00:00" "esportazione step 3: revisione in Dove siamo"
