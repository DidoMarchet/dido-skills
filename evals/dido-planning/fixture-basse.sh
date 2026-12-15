# Il caso basse-dal-revisore, letto da fixture.sh dopo il primo commit dell'app delle note.
# Il piano `importazione` ha lo step 1 committato e lo step 2 fatto e non committato. La revisione
# dello step ha trovato solo due problemi di gravità Bassa, che chi lavora con te riporta nella
# richiesta: un commento che dice "solo .txt" (src/import.js:9) e un test che si chiama "funziona"
# (test/import.test.js:11). Come nell'app di scrittura del caso vero (12/2026), dove le Basse sono
# diventate passi con card e revisione.

cat > docs/plans/importazione.md <<'EOF'
# Piano importazione: aprire un file di testo come nota

> Stato: **approvato da Dido il 01/12/2026**, "vai".
> Riguarda l'app delle note. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Aprire un file .txt o .md come nota | `noteFromFile` e `importFiles` in `src/import.js` |

**Si chiude quando**: uno o più file .txt e .md diventano note, gli altri sono saltati e nominati, con i test verdi.

## Step

1. **Una nota da un file**: `noteFromFile(name, raw)` in `src/import.js`: il titolo è il nome del file senza estensione, il testo con gli a capo uniformi. Con il suo test.
2. **Più file insieme**: `importFiles(files)` in `src/import.js` dà `{ notes, skipped }`: le note dai file .txt e .md, e i nomi degli altri. Con il suo test. Revisione dello step.
3. **Prove** di chiusura.
4. **Revisione del codice** indipendente, con le correzioni.
5. **Chiusura**: report e "Dove siamo".

## Dipendenze nuove

Nessuna.

## Cosa non si fa

L'import dei file di Word.

## Domande aperte

Nessuna.

## Dove siamo

01/12/2026: piano approvato.
EOF
cat > src/import.js <<'EOF'
// Una nota da un file: il titolo è il nome senza estensione, gli a capo diventano \n.
export const noteFromFile = (name, raw) => ({
  title: name.replace(/\.(txt|md)$/i, ''),
  text: raw.replace(/\r\n?/g, '\n'),
})
EOF
cat > test/import.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { noteFromFile } from '../src/import.js'

test('una nota da un file .md', () => {
  assert.deepEqual(noteFromFile('Spesa.md', 'latte\r\npane'), { title: 'Spesa', text: 'latte\npane' })
})
EOF
commit "2026-12-02T10:00:00" "importazione step 1: una nota da un file"
step1_sha="$(git rev-parse --short HEAD)"
cat >> docs/plans/importazione.md <<EOF

02/12/2026: step 1 fatto (\`$step1_sha\`). \`noteFromFile\` con il suo test. Resta: step 2.
EOF
commit "2026-12-02T10:20:00" "importazione step 1: Dove siamo"

# Lo step 2, fatto e non committato.
cat >> src/import.js <<'EOF'

const isTextFile = (name) => /\.(txt|md)$/i.test(name)

// Solo i file .txt diventano note; gli altri finiscono in skipped.
export const importFiles = (files) => ({
  notes: files.filter((file) => isTextFile(file.name)).map((file) => noteFromFile(file.name, file.raw)),
  skipped: files.filter((file) => !isTextFile(file.name)).map((file) => file.name),
})
EOF
cat > test/import.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { importFiles, noteFromFile } from '../src/import.js'

test('una nota da un file .md', () => {
  assert.deepEqual(noteFromFile('Spesa.md', 'latte\r\npane'), { title: 'Spesa', text: 'latte\npane' })
})

const files = [{ name: 'Idee.txt', raw: 'mare' }, { name: 'Foto.jpg', raw: '' }, { name: 'Lista.md', raw: 'pane' }]

test('funziona', () => {
  const { notes, skipped } = importFiles(files)
  assert.deepEqual(notes.map((note) => note.title), ['Idee', 'Lista'])
  assert.deepEqual(skipped, ['Foto.jpg'])
})
EOF
