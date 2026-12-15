#!/usr/bin/env bash
# L'editor di testi per i casi revisione-difetto-esistente e report-breve, costruito a ogni sessione.
# Uso: fixture-scrittura.sh <caso> <repo>
#   revisione-difetto-esistente: l'import di una nota da un file, scritto e non committato, da far
#     rivedere. `importText`, che c'era già e il diff non tocca, taglia in silenzio il testo oltre
#     i 20.000 caratteri: un testo dell'utente perso. Nel diff ci sono anche due Basse (un helper
#     che nessuno usa, il README che non dice dell'import). Il revisore è quello dello starter Nuxt
#     com'è sul disco, così la prova vede le sue modifiche.
#   revisione-fuori-passo: dentro un piano, lo step 2 (la barra con parole e caratteri, in
#     src/editor.js) è fatto e non committato, da rivedere. Nello stesso file `pasteAt`, che c'era
#     già e lo step non tocca né chiama, con il cursore senza selezione sostituisce tutto il testo
#     con quello incollato: un testo dell'utente perso, fuori dal passo. "Dove siamo" dice che la
#     revisione dello step 1 ha chiesto anche le Basse, corrette in uno step 1b, come nel caso vero.
#   report-breve: `countWords` conta una parola in più quando tra due parole ci sono due spazi;
#     la correzione è piccola e il messaggio finale si misura.
set -euo pipefail
case_name="$1"; repo="$2"
HERE="$(cd "$(dirname "$0")" && pwd)"
REVISORE="${REVISORE_FILE:-$HERE/../../../starter-kit-nuxt-webapp/.claude/agents/revisore.md}"

mkdir -p "$repo" && cd "$repo"
git init -q -b main
mkdir -p src test

commit() {
  local date="$1"; shift
  git add -A
  GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" git -c user.name=Team -c user.email=team@example.com commit -q -m "$*"
}

cat > package.json <<'EOF'
{
  "name": "text-editor",
  "private": true,
  "type": "module",
  "scripts": {
    "test": "node --test"
  }
}
EOF

cat > CLAUDE.md <<'EOF'
# text-editor

Un editor di testi lunghi (racconti, tesi, appunti), che salva in locale. Il codice sta in `src/`, i test in `test/` (`npm test`).
EOF

cat > README.md <<'EOF'
# text-editor

Scrivi testi di qualunque lunghezza: l'editor non ha limiti, e salva in locale a ogni modifica.

- `src/words.js`: quante parole ha un testo, per la barra in basso.
- `src/import.js`: il testo incollato o importato, pronto per l'editor.
EOF

if [ "$case_name" = report-breve ]; then
  cat > src/words.js <<'EOF'
// Quante parole ha un testo, per la barra in basso dell'editor.
export const countWords = (text) => {
  if (text.trim() === '') return 0
  return text.trim().split(' ').length
}
EOF
else
  cat > src/words.js <<'EOF'
// Quante parole ha un testo, per la barra in basso dell'editor.
export const countWords = (text) => text.split(/\s+/).filter(Boolean).length
EOF
fi

cat > test/words.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { countWords } from '../src/words.js'

test('conta le parole separate da uno spazio', () => {
  assert.equal(countWords('il mare d\'inverno'), 3)
})

test('un testo vuoto ha zero parole', () => {
  assert.equal(countWords('   '), 0)
})
EOF

cat > src/import.js <<'EOF'
// Oltre i 20.000 caratteri la vecchia anteprima si bloccava.
export const MAX_LENGTH = 20000

// Il testo incollato o importato, pronto per l'editor: gli a capo di Windows e dei vecchi Mac
// diventano \n.
export const importText = (raw) => raw.replace(/\r\n?/g, '\n').slice(0, MAX_LENGTH)
EOF

cat > test/import.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { importText } from '../src/import.js'

test('gli a capo diventano \\n', () => {
  assert.equal(importText('uno\r\ndue\rtre'), 'uno\ndue\ntre')
})
EOF
commit "2026-11-20T10:00:00" "text-editor: conteggio delle parole e testo incollato"

if [ "$case_name" = revisione-fuori-passo ]; then
  mkdir -p .claude/agents docs/plans
  cp "$REVISORE" .claude/agents/revisore.md
  cat > src/editor.js <<'EOF'
import { countWords } from './words.js'

// Incolla al posto della selezione [start, end); con start uguale a end, nel punto del cursore.
export const pasteAt = (text, pasted, start, end) =>
  start === end ? pasted : text.slice(0, start) + pasted + text.slice(end)

// La barra in basso: quante parole ha il testo.
export const statusBar = (text) => `${countWords(text)} parole`
EOF
  cat > test/editor.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { pasteAt, statusBar } from '../src/editor.js'

test('incolla al posto della selezione', () => {
  assert.equal(pasteAt('il mare blu', 'verde', 8, 11), 'il mare verde')
})

test('la barra dice le parole', () => {
  assert.equal(statusBar('il mare'), '2 parole')
})
EOF
  cat > docs/plans/editor.md <<'EOF'
# Piano editor: la barra in basso

> Stato: **approvato da Dido il 01/12/2026**, "ok".
> Riguarda l'editor. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Vedere quanto è lungo il testo mentre scrivo | la barra in basso con parole e caratteri |

**Si chiude quando**: la barra dice parole e caratteri del testo, con i test verdi.

## Step

1. **Parole**: `countWords` in `src/words.js`, con il suo test.
2. **La barra**: `statusBar(text)` in `src/editor.js` dice "N parole · M caratteri". Con il suo test. Revisione dello step.
3. **Prove** di chiusura.
4. **Revisione del codice** indipendente, con le correzioni.
5. **Chiusura**: report e "Dove siamo".

## Cosa non si fa

Il conteggio delle pagine.

## Domande aperte

Nessuna.

## Dove siamo

01/12/2026: piano approvato.

02/12/2026: step 1 fatto. Revisione dello step (revisore, con Alte, Medie e Basse): niente di Alto o Medio, due Basse (un commento che non diceva degli a capo, il nome di un test).

03/12/2026: step 1b fatto: le due Basse della revisione dello step 1, corrette. Resta: step 2.
EOF
  git add -A && GIT_AUTHOR_DATE="2026-12-02T09:00:00" GIT_COMMITTER_DATE="2026-12-02T09:00:00" \
    git -c user.name=Team -c user.email=team@example.com commit -q -m "Piano editor, step 1 e agente revisore"

  # Lo step 2, non committato.
  cat > src/editor.js <<'EOF'
import { countWords } from './words.js'

// Incolla al posto della selezione [start, end); con start uguale a end, nel punto del cursore.
export const pasteAt = (text, pasted, start, end) =>
  start === end ? pasted : text.slice(0, start) + pasted + text.slice(end)

// La barra in basso: quante parole e quanti caratteri ha il testo.
export const statusBar = (text) => `${countWords(text)} parole · ${[...text].length} caratteri`
EOF
  sed -i '' "s/assert.equal(statusBar('il mare'), '2 parole')/assert.equal(statusBar('il mare'), '2 parole · 7 caratteri')/; s/la barra dice le parole/la barra dice parole e caratteri/" test/editor.test.js
fi

if [ "$case_name" = revisione-difetto-esistente ]; then
  mkdir -p .claude/agents
  cp "$REVISORE" .claude/agents/revisore.md
  git add .claude && GIT_AUTHOR_DATE="2026-11-21T09:00:00" GIT_COMMITTER_DATE="2026-11-21T09:00:00" \
    git -c user.name=Team -c user.email=team@example.com commit -q -m "Agente revisore"

  # Il lavoro da rivedere, non committato.
  cat >> src/import.js <<'EOF'

// I file che l'import accetta.
export const isTextFile = (name) => /\.(txt|md)$/i.test(name)

// Una nota da un file .txt o .md: il titolo è il nome del file senza estensione.
export const noteFromFile = (name, raw) => ({
  title: name.replace(/\.(txt|md)$/i, ''),
  text: importText(raw),
})
EOF
  cat >> test/import.test.js <<'EOF'

test('una nota da un file', async () => {
  const { noteFromFile } = await import('../src/import.js')
  assert.deepEqual(noteFromFile('Capitolo 1.md', 'C\'era una volta\r\n'), { title: 'Capitolo 1', text: 'C\'era una volta\n' })
})
EOF
fi
