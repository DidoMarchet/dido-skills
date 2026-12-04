---
name: dido-board
description: Usare quando un piano di dido-planning viene approvato, cambia (step aggiunti, cambiati o tolti) o si riprende, quando una sua domanda si apre o ha risposta, quando uno step parte, è fatto o entra in un commit, quando la milestone si chiude, e quando si parla della board, del GitHub Project, della board di Infinity o delle card degli step.
allowed-tools: Bash(node "${CLAUDE_SKILL_DIR}/board.mjs" *)
---

# La board del piano

La board del progetto segue il piano di dido-planning: una card per step e una per domanda aperta, che si spostano con il lavoro, così chi la guarda vede cosa è deciso, in corso e fatto, e chi fa cosa. Sul GitHub Project ogni card è una issue del repo, chiusa in Done. Il piano resta la fonte e, dove non coincidono, vale lui. La board non ferma mai il lavoro: è una copia per chi guarda.

Tutto passa da `board.mjs`, accanto a questo file, anche leggere la board. Risponde con righe che cominciano con `board:` (`show` con le card in JSON) ed esce sempre senza errore.

## Quale board

Di base la board è il GitHub Project collegato al repo. Se il repo ha `docs/plans/board.json`, la board è quella scritta lì:

```json
{
  "service": "infinity",
  "url": "https://app.startinfinity.com/b/<board>/<cartella>",
  "columns": { "Backlog": "Stopped", "Ready": "To-do", "In progress": "Doing", "In review": "Test", "Done": "Done", "archive": "Done" },
  "fields": { "Responsabile": "Anna Bianchi", "Referente": "Marco Rossi", "Reparto": "Develop" },
  "assignee": "Responsabile",
  "priority": "Priorità",
  "type": "Tipo",
  "milestone": "Milestone"
}
```

- `service`: `github`, `infinity` o `none` (il progetto non ha una board).
- `url`: per Infinity, l'indirizzo della board aperta sulla cartella delle card, come nel browser.
- `columns`: la colonna per ogni stato della skill, se ha un altro nome, e in `archive` quella delle card archiviate. Tu usi sempre gli stati della tabella "Quando": lo script li porta nella colonna giusta.
- `fields`: chi prende la card, il referente, il reparto, con il nome dell'attributo della cartella (Infinity) o del campo del Project (GitHub); le persone con nome o email del workspace, su GitHub con il login. Lo script li scrive sulle card nuove e dove sono vuoti.
- `assignee`: quale campo di `fields` dice chi prende la card; su GitHub diventa l'assegnatario della issue.
- `priority`: l'attributo della priorità su Infinity, il campo a scelta del Project su GitHub.
- `type` e `milestone`: solo per Infinity, gli attributi del tipo e della milestone. Su GitHub sono il tipo della issue e la milestone del repo.

Su GitHub lo script non crea campi del Project: Referente, Reparto e Priorità si aggiungono una volta a mano, con lo stesso nome che hanno in `fields` e `priority`.

`check` dice board, colonne, campi, tipi delle issue e se file e token funzionano. Il token di Infinity è la variabile `INFINITY_TOKEN`: lo script la legge dall'ambiente o, se lì non c'è, da `.env.local`.

## Quando

| Cosa succede | Comando |
|---|---|
| Il piano è approvato | `sync` di tutti gli step, con title, body e todo: quelli decisi con lo stato Ready, gli altri senza stato; poi `sync` delle domande aperte |
| Riprendi un piano già avviato | `sync` con key e stato degli step partiti (come dice "Dove siamo") e di quelli decisi (Ready); poi con title, body e todo di quelli che lo script dice mancanti, e delle domande aperte |
| Uno step entra nel piano o cambia il suo testo | `sync` di quello step, in Ready se è deciso |
| Una cosa da fare di uno step è fatta | `sync` di quello step con key e todo: le voci che `show` dà per la sua card, spuntate come dice il piano |
| Nel piano si apre una domanda | `sync` della domanda; gli step che aspettano la risposta, se erano in Ready, `move` in Backlog |
| Una domanda ha risposta, o arriva l'ok che uno step aspettava | la domanda `move` in Done; gli step che ora sono decisi `move` in Ready |
| Uno step parte | `move` in In progress |
| Uno step è fatto e verificato, con "Dove siamo" aggiornato | `move` in In review |
| Uno step entra in un commit | `move` in Done |
| Uno step finisce in "Cosa non si fa" | `archive` |
| Chi lavora con te chiude la milestone del piano | `close-milestone <piano>` |

Uno step è **deciso** quando il piano è approvato, nessuna domanda aperta lo riguarda e non aspetta l'ok di chi lavora con te: allora sta in Ready, anche se nell'ordine del piano viene dopo. In Backlog restano gli step che aspettano una risposta o un ok, e le domande aperte. L'ordine lo dà il piano, non la colonna.

## Cosa risponde lo script

- `board: nessun Project collegato … e nessun docs/plans/board.json`: è l'inizio del progetto e nessuno ha detto quale board usa. Nel messaggio a chi lavora con te chiedi, una volta, se il progetto ha una board di Infinity e, se c'è, l'URL della board aperta sulla cartella, il nome di chi prende le card, quello del referente e il ruolo (il reparto: sviluppo, design…). Il lavoro va avanti senza aspettare. Con la risposta lancia `check`, scrivi `docs/plans/board.json` con le colonne e i campi che `check` elenca, e fai `sync` del piano. Se la board non c'è, scrivi `{ "service": "none" }`: non si chiede più.
- `board: nessun Project collegato…`, in ogni altro caso: il repo non ha una board. Per il resto della sessione non usare più la skill, e non dirlo.
- `board: non aggiornata: <motivo>`: per il resto della sessione non chiamare più lo script e scrivi il motivo in una riga del report. Non riprovare, non usare gh o l'API di Infinity da solo e non chiedere: il lavoro va avanti.
- `board: manca la card di …`: fai `sync` di quello step con title, body e todo, poi ripeti `move` se lo stavi spostando.
- `board: campi non scritti: …`, un problema tra parentesi accanto a una card (un login che non si può assegnare, un campo o un'etichetta che non c'è) o `board: la cartella … non ha un campo checklist`: le card si fanno lo stesso. Scrivi nel report, una volta, cosa manca e dove si aggiunge (per la checklist: un campo checklist nella cartella di Infinity). Le cose da fare non vanno nel testo della card.
- Le altre righe dicono cosa è cambiato sulla board: non serve riportarle.

Della board non si scrive nel piano: "Dove siamo" resta la memoria del lavoro.

## La card

Una card per step, sottostep compresi (6b, 9b.1):

- **key**: `<piano> step <numero>`, come nei commit: `M5 step 3`, `M4 step 6h.1`. Il piano è il nome del suo file in `docs/plans/`, senza `.md`. Lo script la scrive nell'ultima riga del testo e da lì ritrova la card.
- **title**: cosa si fa, in poche parole, come lo direbbe chi guarda la board: "Ricerca con Typesense", non "M5 step 9: Ricerca". Niente key, numero dello step o nome del piano, e niente titoli secchi come "Prove" o "Chiusura": deve essere unico nel piano, perché sulla board si legge solo il titolo.
- **body**: cosa fa lo step e perché, in una o due frasi semplici; i punti vanno in todo. Poi una riga vuota e:

  ```
  Repo: <i repo che lo step tocca: app, backend, admin>
  Piano: <link al file del piano su GitHub>
  ```

  Il link viene dal remote del repo che ha il piano: `https://github.com/<owner>/<repo>/blob/<branch principale>/docs/plans/<piano>.md`.
- **todo**: le cose da fare dello step, una per voce: i suoi punti o, se non ne ha, le parti della sua frase. Ogni voce è `{ "text": "…", "done": true }`, con `done` vero per quelle che il piano dà per fatte. Lo script le mette dove la board mostra le caselle.
- **priority**: solo se `docs/plans/board.json` ha `priority`, ogni volta che mandi title e body. La decidi tu dal piano: `Alta` se altri step aspettano questo o ha una scadenza, `Normale` se si può fare quando c'è tempo, `Media` negli altri casi.
- **type**: ogni volta che mandi title e body: `Bug` se lo step corregge un difetto, `Feature` se aggiunge una funzione che chi usa il prodotto vede, `Task` per il resto.
- **assignee**: solo se lo step dice chi lo prende ("Chi: marco"), con quel nome o login. Senza, la card va a chi dice `board.json`.
- **milestone**: solo se lo step ne dice una diversa dal suo piano; senza, `M5 step 3` sta nella milestone `M5`.
- **status**: solo quando la tabella "Quando" lo dice. Uno step non partito va tra Backlog e Ready solo per le ragioni della tabella, perché chi lavora con te può averlo spostato. Senza stato, una card nuova va in Backlog e una che c'è resta dov'è.

Una card per ogni domanda aperta del piano, ovunque sia segnata, così si vede cosa aspetta una risposta:

- **key**: `<piano> domanda <numero>`, con il numero che ha nel piano: `M5 domanda 2`.
- **title**: la domanda in poche parole.
- **body**: il testo della domanda, con la proposta se c'è, poi una riga `Step: <gli step che aspettano la risposta>` (o `Step: nessuno`) e le righe `Repo:` e `Piano:` come per uno step.
- **todo** e **priority** come per uno step (`Alta` se uno step aspetta la risposta); **type** `Domanda`; **status** Backlog finché è aperta, Done quando ha risposta.

## I comandi

```bash
node "${CLAUDE_SKILL_DIR}/board.mjs" sync - <<'EOF'
[
  { "key": "M5 step 3", "title": "Catalogo completo nell'app", "body": "Cosa fa lo step e perché…\n\nRepo: backend, app\nPiano: https://github.com/acme/app/blob/main/docs/plans/M5.md", "todo": [{ "text": "import dei prodotti nel backend", "done": true }, { "text": "lettura nell'app", "done": false }], "priority": "Alta", "type": "Feature", "assignee": "marco" },
  { "key": "M5 step 4", "status": "Done" },
  { "key": "M5 step 2", "todo": [{ "text": "rotta dei prodotti", "done": true }, { "text": "test della rotta", "done": true }], "status": "Done" }
]
EOF
node "${CLAUDE_SKILL_DIR}/board.mjs" show M5
node "${CLAUDE_SKILL_DIR}/board.mjs" show "M5 step 2"
node "${CLAUDE_SKILL_DIR}/board.mjs" move "M5 step 3" "In progress"
node "${CLAUDE_SKILL_DIR}/board.mjs" archive "M5 step 3"
node "${CLAUDE_SKILL_DIR}/board.mjs" close-milestone M5
node "${CLAUDE_SKILL_DIR}/board.mjs" check
```

Dai alla `sync` di un piano intero fino a dieci minuti, perché su GitHub ogni card nuova costa tre chiamate. Se si interrompe, rilanciala uguale: riparte senza doppioni.

`sync` trova la card dalla key, cambia solo ciò che mandi e che è diverso, e la sposta solo se gli dai lo stato: con key, todo e status la card tiene titolo e testo. todo è sempre la lista intera, e una card che manca si crea solo con il title. Una spunta messa a mano sulla board la prossima `sync` la rimette come dice il piano.

`show` dà le card in JSON, nella forma che vuole `sync`: tutte, quelle di un piano con il suo nome, una sola con la key. Serve quando ti manca ciò che la card ha già, come le voci scritte da un'altra sessione: le prendi da lì, cambi ciò che serve e rimandi a `sync` solo quello. Una card senza key non è della skill: non toccarla.

Su GitHub `move` in Done chiude la issue e in un'altra colonna la riapre; `archive` la chiude come non pianificata e la toglie dalla board. Su Infinity `archive` porta la card nella colonna di `archive`, e `close-milestone` non fa niente: lì la milestone è un'etichetta.

## Errori da evitare

Sulla board vanno solo le card di `board.mjs`, perché solo quelle si ritrovano dalla key:

- issue, label, milestone o card fatte a mano con gh o con l'API di Infinity, anche per sistemare ciò che lo script non ha scritto;
- la board letta senza `show`;
- card per le cose minute di uno step, o caselle come ☐ o "- [ ]" nel testo: vanno in todo;
- fermarsi, ritentare o chiedere perché la board non risponde.
