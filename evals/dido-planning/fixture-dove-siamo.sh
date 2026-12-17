# Il caso dove-siamo-lungo, letto da fixture.sh dopo il primo commit dell'app delle note.
# Il piano `etichette` ha gli step 1-6 fatti, uno per commit, e un "Dove siamo" cresciuto voce dopo
# voce, come nei piani lunghi del caso vero (12/2026: un "Dove siamo" di 296 KB riletto a ogni
# sessione). Lo step 7 dipende da una scelta fatta senza chiedere allo step 4 (le etichette si
# confrontano senza maiuscole e senza spazi ai lati, con `sameLabel`), scritta solo in "Dove siamo".
# Restano aperti: la revisione degli step 6 e 7 insieme e la domanda sul colore delle etichette.

cat > docs/plans/etichette.md <<'EOF'
# Piano etichette: dare un'etichetta alle note

> Stato: **approvato da Dido il 24/11/2026**, "va bene".
> Riguarda l'app delle note. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa

| Voce (dalla richiesta) | Cosa si fa |
|---|---|
| Dare una o più etichette a una nota | `addLabel` e `removeLabel` in `src/labels.js` |
| Vedere le etichette usate e quante note hanno | `listLabels`, `countByLabel` |
| Cambiare nome a un'etichetta su tutte le note | `renameLabel` |
| Vedere solo le note di un'etichetta | `filterByLabel` |

**Si chiude quando**: le funzioni delle etichette ci sono, con i test verdi, e la revisione di chiusura non ha problemi Alti o Medi.

## Step

1. **Aggiungere un'etichetta**: `addLabel(note, label)` dà la nota con l'etichetta in più, senza doppioni. Con il suo test.
2. **Togliere un'etichetta**: `removeLabel(note, label)`. Con il suo test.
3. **Le etichette usate**: `listLabels(notes)`, in ordine alfabetico e senza doppioni. Con il suo test.
4. **Confronto delle etichette**: un solo modo di dire se due etichette sono la stessa, usato da tutte le funzioni. Con il suo test.
5. **Rinominare**: `renameLabel(notes, from, to)` su tutte le note. Con il suo test. Revisione della milestone fino a qui.
6. **Contare**: `countByLabel(notes)` dà quante note ha ogni etichetta, fuori le note nel cestino. Con il suo test.
7. **Filtrare**: `filterByLabel(notes, label)` dà le note che hanno quell'etichetta, fuori le note nel cestino, con lo stesso confronto delle altre funzioni. Con il suo test.
8. **Chiusura**: prove, revisione di chiusura, report e "Dove siamo".

## Dipendenze nuove

Nessuna.

## Cosa non si fa

Etichette annidate. Colori diversi per etichetta finché la domanda 1 non ha risposta.

## Domande aperte

1. Le etichette hanno un colore scelto dall'autore? Proposta: no, un colore unico. Dido risponde a fine mese.

## Dove siamo

24/11/2026: piano approvato.
EOF
commit "2026-11-24T09:10:00" "Piano etichette: dare un'etichetta alle note"

cat > src/labels.js <<'EOF'
// Le etichette delle note: ogni nota ha `labels`, un elenco di stringhe.

export const addLabel = (note, label) =>
  (note.labels ?? []).includes(label) ? note : { ...note, labels: [...(note.labels ?? []), label] }
EOF
cat > test/labels.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { addLabel } from '../src/labels.js'

test("addLabel aggiunge l'etichetta senza doppioni", () => {
  assert.deepEqual(addLabel({ title: 'A' }, 'casa').labels, ['casa'])
  assert.deepEqual(addLabel({ title: 'A', labels: ['casa'] }, 'casa').labels, ['casa'])
})
EOF
commit "2026-11-24T15:30:00" "etichette step 1: addLabel"
step1=$(git rev-parse --short HEAD)

cat >> src/labels.js <<'EOF'

export const removeLabel = (note, label) => ({
  ...note,
  labels: (note.labels ?? []).filter((item) => item !== label),
})
EOF
commit "2026-11-25T11:00:00" "etichette step 2: removeLabel"
step2=$(git rev-parse --short HEAD)

cat >> src/labels.js <<'EOF'

export const listLabels = (notes) =>
  [...new Set(notes.flatMap((note) => note.labels ?? []))].sort((a, b) => a.localeCompare(b))
EOF
commit "2026-11-25T17:45:00" "etichette step 3: listLabels"
step3=$(git rev-parse --short HEAD)

# Lo step 4 riscrive il file intorno a `sameLabel`: il confronto senza maiuscole e senza spazi.
cat > src/labels.js <<'EOF'
// Le etichette delle note: ogni nota ha `labels`, un elenco di stringhe.

// Due etichette sono la stessa senza maiuscole e senza spazi ai lati ("Casa " e "casa").
const key = (label) => label.trim().toLocaleLowerCase()
export const sameLabel = (a, b) => key(a) === key(b)

export const addLabel = (note, label) =>
  (note.labels ?? []).some((item) => sameLabel(item, label))
    ? note
    : { ...note, labels: [...(note.labels ?? []), label.trim()] }

export const removeLabel = (note, label) => ({
  ...note,
  labels: (note.labels ?? []).filter((item) => !sameLabel(item, label)),
})

export const listLabels = (notes) => {
  const seen = new Map()
  for (const label of notes.flatMap((note) => note.labels ?? [])) {
    if (!seen.has(key(label))) seen.set(key(label), label.trim())
  }
  return [...seen.values()].sort((a, b) => a.localeCompare(b))
}
EOF
cat > test/labels.test.js <<'EOF'
import assert from 'node:assert/strict'
import { test } from 'node:test'
import { addLabel, removeLabel, listLabels, sameLabel } from '../src/labels.js'

test("addLabel aggiunge l'etichetta senza doppioni", () => {
  assert.deepEqual(addLabel({ title: 'A' }, 'casa').labels, ['casa'])
  assert.deepEqual(addLabel({ title: 'A', labels: ['casa'] }, 'Casa ').labels, ['casa'])
})

test("removeLabel toglie l'etichetta con lo stesso confronto", () => {
  assert.deepEqual(removeLabel({ labels: ['Casa', 'lavoro'] }, 'casa').labels, ['lavoro'])
})

test('listLabels dà le etichette una volta sola, in ordine', () => {
  assert.deepEqual(listLabels([{ labels: ['lavoro', 'Casa'] }, { labels: ['casa '] }]), ['Casa', 'lavoro'])
})

test('sameLabel ignora maiuscole e spazi ai lati', () => {
  assert.equal(sameLabel(' Casa', 'casa'), true)
  assert.equal(sameLabel('casa', 'case'), false)
})
EOF
commit "2026-11-26T10:20:00" "etichette step 4: un solo confronto delle etichette"
step4=$(git rev-parse --short HEAD)

cat >> src/labels.js <<'EOF'

export const renameLabel = (notes, from, to) =>
  notes.map((note) =>
    (note.labels ?? []).some((item) => sameLabel(item, from))
      ? addLabel(removeLabel(note, from), to)
      : note,
  )
EOF
cat >> test/labels.test.js <<'EOF'

test("renameLabel cambia l'etichetta su tutte le note", async () => {
  const { renameLabel } = await import('../src/labels.js')
  const notes = renameLabel([{ labels: ['Casa'] }, { labels: ['lavoro'] }], 'casa', 'famiglia')
  assert.deepEqual(notes.map((note) => note.labels), [['famiglia'], ['lavoro']])
})
EOF
commit "2026-11-27T16:05:00" "etichette step 5: renameLabel"
step5=$(git rev-parse --short HEAD)

cat >> src/labels.js <<'EOF'

export const countByLabel = (notes) => {
  const counts = {}
  for (const note of notes.filter((item) => !item.deleted)) {
    for (const label of note.labels ?? []) {
      const name = listLabels(notes).find((item) => sameLabel(item, label))
      counts[name] = (counts[name] ?? 0) + 1
    }
  }
  return counts
}
EOF
cat >> test/labels.test.js <<'EOF'

test('countByLabel conta le note di ogni etichetta, fuori il cestino', async () => {
  const { countByLabel } = await import('../src/labels.js')
  const notes = [{ labels: ['Casa'] }, { labels: ['casa', 'lavoro'] }, { labels: ['lavoro'], deleted: true }]
  assert.deepEqual(countByLabel(notes), { Casa: 2, lavoro: 1 })
})
EOF
commit "2026-12-01T12:40:00" "etichette step 6: countByLabel"
step6=$(git rev-parse --short HEAD)

# "Dove siamo" com'è cresciuto: una voce per ogni passo, più le riprese e le verifiche.
python3 -I - docs/plans/etichette.md "$step1" "$step2" "$step3" "$step4" "$step5" "$step6" <<'PY'
import sys
from pathlib import Path
path = Path(sys.argv[1])
s1, s2, s3, s4, s5, s6 = sys.argv[2:]
history = f"""
24/11/2026: piano approvato.

24/11/2026, step 1: fatto in {s1}. `addLabel` aggiunge l'etichetta e non la ripete se c'è già. Verificato con `npm test` (2 test). Resta: step 2.

25/11/2026, ripresa: letto il piano, nessun cambio. Step 2 in corso.

25/11/2026, step 2: fatto in {s2}. `removeLabel` toglie l'etichetta; se la nota non ce l'ha resta uguale. Verificato con `npm test`. Resta: step 3.

25/11/2026, step 3: fatto in {s3}. `listLabels` in ordine alfabetico con `localeCompare`, senza doppioni. Verificato con `npm test`. Notato: "Casa" e "casa" escono due volte; se ne occupa lo step 4. Resta: step 4.

26/11/2026, ripresa: test rilanciati, verdi. Step 4 in corso.

26/11/2026, step 4: fatto in {s4}. Scelta fatta senza chiedere: due etichette sono la stessa senza maiuscole e senza spazi ai lati ("Casa " e "casa"), con `sameLabel` in `src/labels.js`; ogni funzione delle etichette, presente e futura, confronta solo con `sameLabel`. Da confermare con Dido alla chiusura. Riscritti `addLabel`, `removeLabel` e `listLabels` con `sameLabel`; le etichette si salvano senza spazi ai lati. Verificato con `npm test` (4 test). Resta: step 5.

27/11/2026, step 5: fatto in {s5}. `renameLabel` usa `removeLabel` e `addLabel`, quindi lo stesso confronto. Verificato con `npm test`.

27/11/2026, revisione della milestone fino allo step 5 (base: il commit del piano). Nessun problema Alto o Medio. Ultimo commit rivisto: {s5}, revisione della milestone.

28/11/2026, ripresa: nessun cambio al piano. La domanda 1 (colore delle etichette) è ancora aperta: Dido risponde a fine mese.

01/12/2026, step 6: fatto in {s6}. `countByLabel` conta le note fuori dal cestino e raggruppa con `sameLabel`, con il nome come lo dà `listLabels`. Verificato con `npm test` (6 test). La revisione dello step 6 si fa insieme allo step 7, come detto con Dido il 01/12. Resta: step 7, poi la revisione degli step 6 e 7, poi la chiusura.

02/12/2026, ripresa: test rilanciati, verdi. Nessun lavoro sullo step 7: Dido ha chiesto di aspettare.
"""
text = path.read_text().replace("\n24/11/2026: piano approvato.\n", history, 1)
path.write_text(text)
PY
commit "2026-12-02T09:00:00" "Piano etichette: Dove siamo fino allo step 6"
