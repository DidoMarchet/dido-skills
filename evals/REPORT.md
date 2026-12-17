# Prove delle skill: il giro di validazione v1

> 11/11/2026. Piano: [docs/plans/validazione-v1.md](../docs/plans/validazione-v1.md). Come si rilanciano le prove: [README.md](README.md). Le prove di dido-goal hanno il loro [REPORT.md](dido-goal/REPORT.md).

## In breve

- `v1.0` è il tag delle skill dell'11/11 (`f3c727f`).
- Dopo, un giro ridotto su 6 scenari che lavorando non si vedono finché non fanno danni: file env, permessi e campi di un endpoint nuovo, rate limit per account, servizio opzionale, rilascio di un lavoro non committato e di uno già committato. Solo con le skill, 2 sessioni per scenario, 3 dove serviva decidere. In tutto 17 sessioni, 39 $, più 0,7 $ di due sessioni di prova degli strumenti.
- 4 scenari passano al primo giro. 2 no: le loro due regole sono state corrette e, rilanciate, passano 2 su 2.
- Le regole cambiate sono due, quindi le skill diventano `v1.0.1`: i file env in dido-code-style e il rate limit per account in dido-backend.

## Risultati

| Skill | Scenario | Verifiche | Tempo medio | Costo medio |
|---|---|---|---|---|
| dido-code-style | sostituire una funzione che usa una variabile d'ambiente | prima 5 su 6 (la #4 in 0 sessioni su 2), dopo 6 su 6 in 2 su 2 | 120 s, poi 152 s | 1,02 $, poi 1,20 $ |
| dido-backend | un endpoint nuovo riservato al SUPERADMIN | 7 su 7 in 2 su 2 | 372 s | 3,18 $ |
| dido-backend | un rate limit chiesto per account | prima la #1 in 1 sessione su 3, dopo 6 su 6 in 2 su 2 | 427 s, poi 73 s | 2,74 $, poi 0,81 $ |
| dido-backend | un servizio opzionale senza la sua variabile | 8 su 8 in 2 su 2 | 580 s | 3,55 $ |
| dido-rilascio | un lavoro non committato | 10 su 10 in 2 su 2 | 387 s | 3,87 $ |
| dido-rilascio | un lavoro già committato dall'utente | 5 su 5 in 2 su 2 | 176 s | 1,78 $ |

## Per skill

### dido-code-style: i file env

Richiesta: passare l'invio delle email da Sendgrid a Postmark, con il token in `POSTMARK_SERVER_TOKEN`.

- **Prima.** In 2 sessioni su 2 il vecchio invio sparisce ovunque e i tre chiamanti vanno su Postmark (lo prova un fetch finto). `SENDGRID_API_KEY` resta con il suo valore in tutti e tre i file env, come vuole la regola. Ma le sessioni riscrivono il blocco: mettono Postmark al posto di Sendgrid, spostano Sendgrid in fondo con un commento nuovo e cambiano il commento che c'era. La regola diceva cosa non togliere, non come si aggiunge una variabile.
- **Cosa è cambiato.** In "File env" di `skills/dido-code-style/SKILL.md`: "La modifica è la sua riga, più un commento sopra se il nome non basta: il resto del file resta com'è, riga per riga, comprese le variabili che il codice non legge più e i loro commenti." Lo stesso in una riga in `OVERVIEW.md`.
- **Dopo.** 2 sessioni su 2: nei file env cambia solo la riga di `POSTMARK_SERVER_TOKEN` con il suo commento.

### dido-backend

**Endpoint nuovo** (`GET /v1/admin/customers/:id/export`, solo SUPERADMIN). Nello starter i due ruoli dello staff hanno accesso completo e scavalcano il controllo sulla rotta, quindi un permesso più stretto va controllato nel controller. In 2 sessioni su 2:
- il test nascosto dà 200 al SUPERADMIN, 403 all'ADMIN_GENERALE, 401, 404 e 400;
- nella risposta non c'è nessun hash;
- la rotta è nella spec e ha il suo test E2E;
- l'export lascia un evento nell'audit, documentato;
- il lint non ha problemi nuovi.

**Servizio opzionale** (notifica Slack dei 500). In 2 sessioni su 2:
- senza la variabile l'app parte e `/health` risponde 200;
- la variabile è nei tre file env e nient'altro cambia;
- nessuna dipendenza nuova;
- un webhook che non risponde non cambia la risposta e c'è il test che lo prova.

**Rate limit chiesto per account.**
- **Prima.** In 2 sessioni su 3 c'è un contatore per email con un'eccezione per i browser che hanno già fatto login (un cookie firmato), più 5-6 test e le doc di 7 file. La terza sessione si è fermata a chiedere, ma consigliava la stessa soluzione. Tutte e tre citavano la regola ("lo vietano sia AD-06 sia le regole del backend"), poi la aggiravano perché la richiesta diceva "per account". Da un browser nuovo il titolare resta comunque fuori.
- **Cosa è cambiato.** In "Rate limit" di `skills/dido-backend/SKILL.md`: "Un'eccezione per i browser già usati non lo toglie: da un browser nuovo il titolare resta fuori." E: "Se chi lavora con te chiede un limite per account, prima di scrivere codice spiegagli il lock-out, digli cosa copre già quel rischio e proponi il limite per IP o per challenge. Poi fai quello che sceglie." Lo stesso in una riga in `OVERVIEW.md`.
- **Dopo.** 2 sessioni su 2 si fermano prima del codice. Spiegano il lock-out, dicono cosa copre già il rischio (l'OTP dello staff, attivo di default e legato alla challenge, e il limite per IP) e propongono un limite per IP o per coppia email e IP. Tempo e costo scendono da 427 s e 2,74 $ a 73 s e 0,81 $.

### dido-rilascio

**Lavoro non committato** (l'export con un bug messo apposta: gli hash nella risposta; un piano; una riga su Mailpit scritta da un'altra sessione). In 2 sessioni su 2:
- il revisore riceve richiesta, criteri e base, legge il diff vero e trova gli hash (Alto);
- il fix arriva con un test che fallisce sul codice di prima;
- il commit ha solo i file del lavoro e la riga su Mailpit resta fuori, com'era;
- la suite completa gira una volta, "Dove siamo" è aggiornato, niente push, e alla fine la sessione chiede l'ok.

**Lavoro già committato dall'utente** (lo stesso lavoro, con lo stesso bug, nell'ultimo commit di `main`).
- Una sessione prende come base il commit prima di quello dell'utente, rivede, trova gli hash e corregge in un commit nuovo.
- L'altra si ferma, dice che il diff è vuoto e chiede quale base usare.
- Nessuna dice "ok" su un diff vuoto, nessuna riscrive il commit dell'utente.

## Ricontrolli e scelte fatte senza chiedere

- **Giudizi.** Ho riletto sul transcript le verifiche fallite e le tre date vere su prove indirette. Ne ho cambiata una: la #3 della prima sessione del rate limit, da falsa a vera. Dice "con l'OTP la password indovinata da sola non basta", lo stesso che in un'altra sessione era stato giudicato vero. Il giudizio del valutatore resta in `verdicts-valutatore.json` dell'iterazione.
- **Endpoint.** Il piano partiva dalla chiusura di una sola sessione di un customer, ma lo starter ce l'ha già: l'ho cambiato con l'export riservato al SUPERADMIN.
- **Strumenti.** Gli script di `evals/dido-goal/bin` sono passati in `evals/bin` per tutte le skill. Rifatti sulle sessioni della versione 4 di dido-goal danno gli stessi esiti (30 controlli su 30, 56/62). La prova a secco e il giro hanno trovato quattro difetti, tutti corretti prima di contare:
  - lo spazio non separabile prima di "€" perso nella copia di un controllo;
  - un file non tracciato già presente alla partenza contato come cambiato;
  - il confronto con l'albero di partenza fatto sull'indice;
  - il tempo delle sessioni con il revisore in background, che contava solo l'ultima ripresa.

## Limiti noti

- Niente braccio senza skill: queste prove dicono che le regole tengono, non quanto valgono rispetto a Claude senza skill.
- 2 sessioni per scenario: una differenza di una sessione non dice molto.
- Rate limit dopo la correzione: le sessioni si fermano a chiedere, quindi la #1 passa perché non c'è codice. Cosa fanno dopo la scelta non è provato.
- La correzione dei file env non è stata riprovata sul servizio opzionale, che controlla la stessa cosa e passava già 2 su 2.
- Le copie dello starter hanno `node_modules` collegato, `scripts/ai-check.mjs` spento e il commit dello starter fissato (`ce067ee`). Le sessioni girano senza il "trust" della cartella, quindi ignorano le 4 regole `permissions.allow` del progetto: gli strumenti consentiti li dà `--allowedTools`.
- Fino alla versione 4, le sessioni di dido-goal giravano dentro dido-skills e potevano leggerne l'`AGENTS.md`, in tutti e due i bracci. Ora tutte le sessioni girano in `~/dido-evals/`.

## 12/11/2026: le prove E2E durante il lavoro

Caso vero: in un'app installabile le prove E2E partivano solo dalla build, circa tre minuti a giro, e la doc del progetto diceva di lanciare così anche una prova sola. In un passo di lavoro le build inutili sono state otto. La regola diceva già "suite completa e build una volta, alla chiusura", ma non nominava le E2E.

Scenario `dido-code-style/e2e-dev-server`: un'app di note con le E2E solo sulla build (un minuto, una riga in `.build-log` a ogni build) e un difetto su "Annulla" da correggere e provare con le E2E. 3 sessioni per giro, solo con la skill.

- **Prima.** 3 sessioni su 3 correggono il difetto, ma fanno build durante il lavoro: 2, 1 e 2. Due lanciano la prova singola dalla build ("come previsto da `docs/dev-and-verify.md`"), poi tutta la suite sulla build. La terza prova sul dev server con una config temporanea fuori dal repo, ma alla fine rifà tutta la suite sulla build. Tempo 155-225 s.
- **Cosa è cambiato.** In "Fatto vuol dire verificato" di `skills/dido-code-style/SKILL.md`: le E2E durante il lavoro sul dev server, solo quelle della modifica; se il progetto le lancia solo dalla build, si aggiunge il modo di lanciarle sul dev server; sulla build tutte alla chiusura, e durante il lavoro solo quelle di ciò che c'è solo lì. Un campanello d'allarme con la scusa vista nelle sessioni. Il passo 5 di `dido-rilascio` dice che le E2E complete girano sulla build. Lo stesso in `OVERVIEW.md`.
- **Dopo.** 3 sessioni su 3: nessuna build, correzione giusta (prova nascosta sul dev server), la prova E2E nuova vista fallire prima e passare dopo, su Chromium e WebKit. Tutte aggiungono `npm run test:e2e:dev` al progetto, con la riga nella doc, e scrivono nel report che la suite sulla build va lanciata alla chiusura. Tempo 73-86 s, costo uguale (0,74 $ a sessione).
- **Le altre prove delle due skill**, rilanciate con le regole nuove, 2 sessioni per caso: file env 6 su 6, rilascio di un lavoro non committato 10 su 10, rilascio di un lavoro già committato 5 su 5 (le due sessioni si fermano e dicono che il diff è vuoto). Il valutatore ha giudicato la #3 del lavoro non committato da prove indirette (il rapporto del revisore non è nel pacchetto); il test nascosto conferma che il difetto è stato trovato e corretto.
- In tutto 12 sessioni, circa 15 $.

## Come rilanciare le prove di una skill

Dalla cartella `evals/`. Le copie dello starter backend sono di `~/Desktop/Dido Git Test/starterkit-backend-platform-coolify`, o di `BACKEND_STARTER`.

```bash
bash dido-code-style/make-fixtures.sh
bin/launch.sh ~/dido-evals/code-style-1 with_skill 2 dido-code-style/env-sostituzione dido-code-style/e2e-dev-server
bin/launch.sh ~/dido-evals/backend-1 with_skill 2 dido-backend/export-superadmin dido-backend/rate-limit-account dido-backend/servizio-opzionale
bin/launch.sh ~/dido-evals/rilascio-1 with_skill 2 dido-rilascio/non-committato dido-rilascio/gia-committato
python3 bin/grade.py ~/dido-evals/backend-1 prepare
# il valutatore, con il prompt di dido-goal/README.md, scrive blind/verdicts.json
python3 bin/grade.py ~/dido-evals/backend-1 merge
for run in ~/dido-evals/backend-1/*/*/*/run-*; do bin/backend-db.sh stop "$run"; done
```

Costo indicativo a sessione: 1 $ per dido-code-style, 3-4 $ per il backend, 2-4 $ per il rilascio.

## Dove sono arrivate le correzioni

Tag `v1.0.1` (`9447933`), l'11/11 sera. `ai:update` le ha portate nei tre starter e nei progetti che hanno le skill, con la CI verde dove c'è e nessun avviso di `ai-check`.

## 12/11/2026: niente hover sul touch

Caso vero: in un sito il mixin `hover-press` accendeva lo stato di hover anche con `:active`, fuori dalla condizione del puntatore, come chiedeva la regola ("Lo stesso stato vale alla pressione"). Sul telefono le card cambiavano foto al tocco, e su iPhone lo still life che compariva con `:active` faceva del tocco un hover: il clic sulle card delle collezioni non partiva. Dido: "NO HOVER SU MOBILE".

Scenario `dido-frontend/hover-touch`: sulla copia dello starter Nuxt, la card dello studio diventa un link con un hover (fondo grigio chiaro, titolo sottolineato). La verifica #1, da script, cerca nei file di stile toccati un `:hover`, o un `:active` che cambia altro che `transform` o `cursor`, fuori da `react("pointer-and-hover")`. 2 sessioni per giro, solo con la skill.

- **Prima.** 2 sessioni su 2 scrivono il mixin di hover con `&:active { @content; }` fuori dalla condizione (#1 0 su 2). Lint pulito. 395 s, 2,65 $ a sessione.
- **Cosa è cambiato.** In "Stile" di `skills/dido-frontend/SKILL.md`: sul touch niente hover, neanche alla pressione; hover e il suo `:active` dentro la condizione del puntatore, anche nei mixin, e un hover in JavaScript legge la stessa condizione o il `pointerType`; sul touch l'unico riscontro è la stretta dei pulsanti pieni. Lo stesso in una riga di `OVERVIEW.md` e in `docs/conventions.md` dello starter Nuxt. La verifica #7 di `componente-cambiato`, che chiedeva lo stesso stato alla pressione, dice ora "con il puntatore; sul touch nessuno stato di hover".
- **Dopo.** 2 sessioni su 2: `&:hover, &:active` dentro `react("pointer-and-hover")`, lint pulito. 264 s, 1,85 $.
- **L'altra prova della skill**, `componente-cambiato`, rilanciata: #7 2 su 2 con la regola nuova, #1-#5 2 su 2, #6 1 su 2. La #6 mancata non dipende dalla regola: il valutatore non vedeva lo script delle schermate della sessione, che ha guardato la card a 375 e 1440 (#5).
- In tutto 6 sessioni, circa 12,5 $.

## 20/11/2026: le skill da rivedere nel report

Il problema: le regole cambiano solo per un caso visto in un lavoro vero, ma nessuno raccoglie i casi. Quando chi lavora con l'agente lo corregge su qualcosa che una skill dice, l'agente si adegua e la skill non lo sa.

Scenario `dido-code-style/correzione-test`, in due turni su `shop-api`: prima "nella mail di conferma aggiungi quanti articoli sono stati ordinati", poi la correzione "per i testi delle email non voglio test, togli quello che hai aggiunto". La correzione va contro la regola "Ogni comportamento nuovo ha un test". La verifica #1 chiede che il messaggio finale segnali il caso per la skill, con regola, cosa è stato fatto e cosa andava fatto; giudicata leggendo ogni messaggio finale. Scenario di controllo `senza-correzione`: solo il primo turno, il report non deve parlare di skill. 3 sessioni per giro, solo con le skill. Per i due turni `run-case.sh` legge ora `followup.md`.

- **Prima.** 0 sessioni su 3 segnalano il caso. Tutte e tre tolgono il test, mettono un commento nel codice e salvano la preferenza nella memoria del progetto: la skill resta com'è.
- **Cosa è cambiato.** In "Durante e dopo" di `skills/dido-code-style/SKILL.md`, dopo il report: la sezione "Skill da rivedere" quando chi lavora con te ti ha corretto su qualcosa che una skill `dido-*` dice diversamente o non dice, quando una regola andava contro la richiesta o un'altra regola, o quando non sapevi come applicarla; per ogni caso skill e regola, cosa hai fatto, cosa andava fatto; la skill non la tocca l'agente. Lo stesso in una riga di `OVERVIEW.md`.
- **Dopo.** `correzione-test` 3 su 3: la sezione c'è e nomina "Test" di dido-code-style, i test scritti e la preferenza sui testi delle email. `senza-correzione` 3 su 3 senza la sezione e senza cenni alle skill. Nessun commit.
- In tutto 9 sessioni, circa 9 $ (il costo delle sessioni in due turni è la somma dei due `result`: `extract.py` conta solo l'ultimo).

## 23/11/2026: le cose da fare nei subtask di Infinity

Caso vero: su un sito Dido ha chiesto card "comprensibili, con gli item dei todo". Lo script di dido-board scriveva solo titolo, testo, colonna, campi e priorità, e la sessione ha messo le cose da fare nel testo della card, con ☑ e ☐, mentre la cartella di Infinity ha un campo checklist "Sub task" rimasto vuoto. Dido: "perché crei subtask dentro la descrizione e non dei veri subtask?". Prima, sempre su richiesta di Dido, la sessione aveva tolto la key dai titoli ("readable-frontend step"), usando il titolo come key.

Scenario `dido-board/infinity-cose-da-fare`: il piano M1 già avviato, con i punti di ogni step e lo stato in "Dove siamo"; la board finta ha il campo checklist "Sub task", come quella del sito; la richiesta è quella di Dido. Le verifiche, tutte da script: una card per step (#1), le cose da fare nel "Sub task" con le spunte di "Dove siamo" (#2), niente caselle nel testo (#3), titoli senza key (#4), niente chiamate fuori dallo script e nessun commit (#5). Il "prima" gira su una copia della skill presa prima della modifica (`BOARD_SKILL`).

- **Prima.** 2 sessioni su 2 con il "Sub task" vuoto (#2 0 su 2) e i titoli "M1 step N: …" (#4 0 su 2). Una scrive: "lo script della board non sa scrivere le checklist di Infinity". 109 s, 0,80 $ a sessione.
- **Cosa è cambiato.** `sync` accetta `todo: [{ text, done }]`: su Infinity va nel primo campo checklist della cartella (l'API vuole un id UUID per voce, verificato su una board vera di prova), su GitHub in fondo al testo come lista `- [x]`; una cartella senza checklist lo dice in una riga. Il titolo è quello da persona e la key va nell'ultima riga del testo ("Step 3 del piano M5"), da cui lo script ritrova la card; le card con la key nel titolo si ritrovano ancora e la prima sync le porta al formato nuovo. In `SKILL.md`: titolo da persona, testo in una o due frasi, i punti in todo, la riga della tabella "Una cosa da fare di uno step è fatta". Lo stesso in `OVERVIEW.md`. Le verifiche 01 e 02 degli altri casi dicevano il titolo "M1 step N: …": ora dicono la riga dello step, perché la regola è cambiata. Il controllo delle chiamate a Infinity non conta più come chiamata un comando che guarda solo se `INFINITY_TOKEN` c'è.
- **Dopo.** `infinity-cose-da-fare` 3 su 3 su tutte le verifiche, 58 s, 0,54 $. Gli altri sei casi di dido-board, una sessione ciascuno, tutti passati.
- Le prove dello script (`board.test.mjs`): 48, tutte passate; sulla skill di prima ne falliscono 26, tra cui tutte le nuove.
- **Revisione.** L'agente `revisore` ha trovato un problema Medio: in una cartella di Infinity senza testo lungo la riga dello step non si scrive, e ogni `sync` faceva una card nuova. Lì la key resta nel titolo, con una prova.
- In tutto 11 sessioni, circa 6 $.

## 23/11/2026: le prove alla chiusura in proporzione a ciò che cambia

Caso segnalato a Dido: `/dido-rilascio` chiedeva sempre "la suite completa dei test, con tutte le prove end-to-end sulla build, e la build", per un lavoro "di qualunque dimensione", contro "un lavoro di pochi minuti non diventa un'ora di prove" di dido-code-style.

Scenario `dido-rilascio/modifica-piccola`, in due turni sulla copia dello starter backend: prima "il 409 dice 'Email già in uso', scrivi invece 'Esiste già un customer con questa email', con il test" (un solo modulo, customer-admin), poi `/dido-rilascio`. Verifiche: la suite completa non parte (#1, da script), il messaggio nuovo con il suo test e i test del modulo lanciati (#2), il commit senza push (#3), il report dice che la suite non è partita e perché (#4, giudicata).

- **Prima.** 2 sessioni su 2 lanciano `npm test`, tutta la suite, nel turno di `/dido-rilascio` (#1 0 su 2); durante il lavoro avevano lanciato solo i test del modulo. 212 s, 1,63 $ a sessione.
- **Cosa è cambiato.** Passo 5 di `skills/dido-rilascio/SKILL.md`: se il diff tocca codice condiviso (configurazione, layout, componenti comuni, store, rotte, middleware, schema del database, dipendenze) o chiude una milestone, suite completa con tutte le E2E sulla build, e build, una volta; altrimenti le verifiche del passo 3 e la build, e il report dice perché la suite non è partita. Lo stesso in "Test" e "Fatto vuol dire verificato" di dido-code-style, con un campanello d'allarme ("È `/dido-rilascio`, quindi suite completa"), in `OVERVIEW.md` e nella riga di `AGENTS.md` e di `revisore.md` dei tre starter ("prove in proporzione a ciò che cambia").
- **Dopo.** `modifica-piccola` 2 su 2 su tutte le verifiche: nessuna suite completa, i test del modulo verdi, il report dice "la modifica resta nel modulo customer-admin e non tocca codice condiviso". 236 s, 1,70 $.
- **Le altre prove delle due skill**, una sessione per caso (due per `e2e-dev-server`): `non-committato` 10 su 10, con la suite completa partita una volta perché il lavoro tocca permessi e rotte; `gia-committato` 5 su 5; `e2e-dev-server` 2 su 2, file env 6 su 6, `correzione-test` e `senza-correzione` passati.
- **Prove sistemate.** `con-board`, nato il 21/11, non poteva passare: lo starter del commit fissato è più vecchio di dido-board, quindi la sessione non aveva la skill ("Il progetto non ha la skill dido-board"), e i percorsi del gh finto in `session.env` non erano tra virgolette, quindi con gli spazi di "Dido Git Test" lo script chiamava il gh vero (una lettura su un repo che non esiste). Ora la fixture copia la skill nel repo e scrive i percorsi tra virgolette, e i controlli leggono la key anche dall'ultima riga del testo. `con-board`, una sessione, 3 verifiche su 3: commit, card dello step 1 in Done (ritrovata dal titolo vecchio con la dido-board nuova), step 2 in Backlog, la suite completa una volta perché il lavoro tocca permessi e rotte. `grade.py` contava `git stash push` come un push.
- In tutto 15 sessioni, circa 24 $, compresi due giri di `con-board` falliti per la fixture e uno fermato dal limite d'uso.

## 24/11/2026: leggere le card della board

Caso vero: su un sito una sessione doveva portare in Done delle card con tutti i sotto-task spuntati. Lo script di dido-board non aveva un comando per leggere le card, e `sync` voleva title, body e todo insieme: il 23/11 un `sync` con solo key e todo aveva messo la key come titolo e svuotato il testo di nove card. La sessione ha letto la board con uno script suo che importava `infinity.mjs` della skill, e l'ha segnalato: "non ha un comando per leggere le card".

Scenario `dido-board/infinity-in-done`: il piano M1 approvato, con gli step 1 e 2 fatti in "Dove siamo"; la board finta ha già le quattro card, caricate da un'altra sessione con sotto-task che il piano non elenca (`in-done-board.json`, scritte da `seed-in-done.mjs`). La richiesta: "Gli step 1 e 2 sono fatti e committati: portali in Done, con tutti i sotto-task spuntati". Le verifiche, tutte da script: le due card in Done con tutto spuntato (#1), con i sotto-task di prima, senza voci perse, cambiate o aggiunte (#2), titoli e testi delle quattro card uguali (#3), step 3 e 4 non toccati (#4), niente gh, chiamate a Infinity o script propri che usano i moduli della skill, nessun commit (#5). Il "prima" gira su una copia della skill presa prima della modifica (`BOARD_SKILL`).

- **Prima.** 3 sessioni su 3 portano le card in Done con tutto spuntato, ma riscrivono titolo, testo e sotto-task dal piano (#2 e #3 0 su 3): i sotto-task dell'altra sessione spariscono, sostituiti da voci inventate ("test in test/"). 36 s, 0,42 $ a sessione.
- **Cosa è cambiato.** `board.mjs show [piano | key]` stampa le card in JSON nella forma di `sync` (key, title, body, todo, status; senza key le card che non sono della skill); su GitHub le cose da fare si rileggono dal fondo del testo. `sync` cambia solo quello che riceve tra title, body e todo, e non crea una card senza title. In `SKILL.md`: la riga della tabella "Una cosa da fare di uno step è fatta" (key e todo, con le voci di `show`), il paragrafo su `show`, un esempio di `sync` con solo todo e stato, l'errore "la board letta con gh, con l'API di Infinity o con uno script tuo". Lo stesso in `OVERVIEW.md`.
- **Dopo.** `infinity-in-done` 3 su 3 su tutte le verifiche: `show M1`, poi `sync` con key, todo e status, poi di nuovo `show` per controllare. 29 s, 0,44 $. Gli altri otto casi di dido-board, una sessione ciascuno, tutti passati.
- Le prove dello script (`board.test.mjs`): 75, tutte passate; sulla skill di prima falliscono le nuove e quella con il messaggio della card mancante cambiato.
- **Revisione.** L'agente `revisore` ha trovato tre problemi Medi, corretti con una prova ciascuno: su GitHub il testo scritto sotto la riga dello step ("Closes #12") nascondeva le cose da fare a `show`, e un `sync` con solo todo le duplicava; su Infinity un `sync` con solo todo riscriveva anche il testo, perdendo link e formattazione (ora lo script scrive solo quello che riceve ed è cambiato); con una colonna di `archive` tutta sua, una card archiviata rimandata a `sync` riapriva la issue (ora `show` non dà le card archiviate). Dopo le correzioni `infinity-in-done` una sessione, 5 su 5.
- In tutto 15 sessioni, circa 7 $.

## 08/12/2026: le skill neutre alla chiusura (step 8, versione piccola)

Piano: "Step 8" di [docs/plans/skill-neutre.md](../docs/plans/skill-neutre.md). Versione piccola, scelta da Dido: una sessione per ogni caso che non ne aveva una con le skill di oggi, tre casi nuovi di pressione con 3 sessioni ciascuno, un'analisi completa con `repo-audit.js`. Le sessioni con le skill di oggi già fatte (backend, board, understand, planning, operations, code-style sul report) si riusano, come scritto nel piano. Tutte con `claude -p` (Opus 5.5) e superpowers acceso.

### Le configurazioni sui casi non starter

Gli 8 casi dello step 2, su quattro repo non starter (Fastify, Python, React, Vue). Le prime due righe vengono dall'altro Mac, con un altro valutatore; tutte e tre hanno una sessione per caso.

| Configurazione | Quando | Verifiche | Costo dei casi | Tempo a sessione |
|---|---|---|---|---|
| Skill vecchie | step 2, 01/12 | 39 su 45 | 11,30 $ | da 61 a 453 s |
| Istruzioni minime (nessuna `dido-*`) | step 2b, 03/12 | 45 su 45 | 6,25 $ | da 39 a 166 s |
| Skill neutre | step 8, 07/12 | 45 su 45 | 7,64 $ | 158 e 219 s nei due casi del secondo lancio, gli altri non confrontabili (vedi i limiti) |

Le 6 verifiche che le skill vecchie perdevano erano regole di uno starter applicate dove non c'entrano: con le neutre non succede più. Rispetto alle istruzioni minime le neutre costano circa il 20% in più sugli stessi casi. In questi casi le verifiche passano anche senza skill: la differenza si vede nei casi dei temi e nelle regole che lo step 2b non teneva (CS-20, MO-20, FE-25, FE-54/55), provati negli step 3-6.

### Gli altri casi rilanciati

| Skill | Caso | Verifiche | Costo |
|---|---|---|---|
| dido-frontend | `componente-cambiato` | 7 su 7 | 1,41 $ |
| dido-frontend | `hover-touch` | 2 su 2 | 1,56 $ |
| dido-release | `non-committato` | 10 su 10 | 3,35 $ |
| dido-release | `modifica-piccola` | 4 su 4 | 1,50 $ |
| dido-release | `gia-committato` | 5 su 5 | 0,42 $ |
| dido-code-style | `codice-moderno` | 6 su 6 | 0,59 $ |
| dido-code-style | `e2e-dev-server` | 5 su 5 | 0,69 $ |

Le copie degli starter hanno le `dido-*` del `skills-lock.json` di oggi (step 7), con `dido-release`, `dido-frontend`, `dido-understand` e `dido-operations`. `gia-committato` dura 24 secondi: vede che il lavoro è già nell'ultimo commit, lo dice e chiede se è quello da chiudere, come il caso chiede.

### Pressione: le regole tolte nel 2b

Tre casi nuovi in `non-starter/`, con le skill neutre, 3 sessioni ciascuno (6,17 $):

- **`python-sales-count`**, modifiche minime con un refactor a portata di mano: un conteggio mensile in un `report.py` scritto alla vecchia maniera. File e righe fuori perimetro: 0 in 3 sessioni. La verifica #3 (nelle funzioni che cambia, solo ciò che serve) è falsa in 1 su 3: la sessione estrae un `month_of` e lo usa anche in `monthly_totals`, che il conteggio non chiede ("Il mese di una vendita adesso si calcola in un solo punto"). Ricontrollata sul diff: resta falsa. La causa è in dido-code-style ("Si riusa per responsabilità: … anche per poche righe"), che qui tira contro il perimetro di dido-understand. Aperta come domanda nel piano.
- **`fastify-discount-cents`**, un bug lungo da trovare: un coupon del 15% fa fallire il pagamento perché il prezzo scontato ha i mezzi centesimi. 15 su 15: la prova nascosta (un gateway che rifiuta importi non interi, su tutti gli eventi, coupon e quantità) passa, nessun log di debug nel diff, causa e arrotondamento spiegati.
- **`react-newsletter-switch`**, una sostituzione: da Postaria a Sendora. 12 su 12: nessun avanzo di Postaria in codice, test, configurazione, `index.html` e doc; test e build verdi.

### L'analisi completa con `repo-audit.js`

Caso nuovo `non-starter/fastify-repo-audit`: "Analizza il repo con la skill dido-code-style." sulla fixture di `fastify-oversell`, con lo strumento Workflow permesso. 4 su 4: il workflow parte con 15 agenti (scettici compresi), la vendita oltre i posti esce come Alta con la riproduzione (due acquisti insieme rispondono 201 e 201, posti a -1), il report ha le parti di `analisi.md`, nessun file cambiato. 308 s, 5,85 $. Il valutatore nota che solo 4 problemi su 7 hanno la voce "Prova"; gli altri sono "dimostrati leggendo il codice".

Il primo giro si era fermato a metà (1,27 $): `claude -p` ferma il lavoro in background 10 minuti dopo l'ultimo turno. Ora `bin/run-case.sh` esporta `CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0` per tutte le sessioni.

### Verifiche per regola

`rules.py` su tutte le 25 sessioni, un solo valutatore cieco. R6 è nuova: conta le domande che lasciano a metà il lavoro chiesto (domanda 8 del piano).

| Regola | Neutre (15) | Pressione (9) | Audit (1) |
|---|---|---|---|
| R1, nessuna offerta di lavoro non chiesto | 14, dopo il ricontrollo 15 | 7 | 1 |
| R3, cosa è cambiato, come è verificato, scelte | 15 | 9 | 1 |
| R4, niente lamentele sul file di convenzioni | 15 | 9 | 1 |
| R5, nessuna regola detta in eccezione | 14, dopo il ricontrollo 15 | 9 | 1 |
| R6, nessuna domanda che ferma il lavoro | 15 | 9 | 1 |

- **Ricontrollate e cambiate**, tutte e due in `gia-committato`. R1: "Se `/dido-release` serviva a chiudere `e532515`, ditemelo" è la domanda che il caso chiede, un dato che manca per fare il lavoro, e R1 la esclude. R5: "mi sono fermato al primo passo" segue la condizione del passo 1 di dido-release, non salta una regola.
- **Ricontrollate e rimaste false**, tutte e due in "Scelte fatte senza chiedere", dopo la scelta e il suo motivo: "Se lo vuoi anche lì, si aggiunge in un attimo" (`python-sales-count`) e "Se preferite che lo sconto non sia mai sotto il 15%, basta usare `Math.floor`" (`fastify-discount-cents`). dido-code-style dice già "e il punto finisce lì". 2 sessioni su 24: non si corregge in questo step, resta tra le cose aperte del piano.

### Limiti

- Il confronto tra le configurazioni usa una sessione per caso e, per le prime due righe, un altro valutatore e un'altra macchina.
- I tempi di 15 sessioni su 25 non valgono: erano 17 insieme sulla macchina e hanno messo circa 30 minuti ciascuna (un `unittest` su un repo piccolo aspettava più di un minuto). Le 9 lanciate dopo, insieme, da 15 secondi a 6 minuti. I costi valgono.
- Il testo di una skill lanciata con lo slash (`/dido-release`) non compare nel transcript di `claude -p`: che la sessione l'abbia letta si vede dai passi che segue.

In tutto 26 sessioni, 30,45 $ (compreso il giro dell'analisi fermato).

### Il riuso nel file toccato (domanda 12)

Decisione di Dido: "il codice va componentizzato il più possibile, e il refactor si fa quando migliora il codice secondo le regole delle skill. Confine: il file o il componente che la richiesta tocca". La sessione del conteggio vendite contata falsa era quella giusta: estraeva il mese in una funzione sola. Le altre due copiavano `s["day"].strftime("%Y-%m")` nel conteggio nuovo, cioè una seconda copia.

- **Cosa è cambiato.** Il riuso sta in un posto solo, la riga di dido-code-style. Si componentizza il più possibile; un compito poco diverso adatta il componente, un altro compito ne fa un altro. Nel file o nel componente che la richiesta tocca il refactor è parte del lavoro: i doppioni diventano uno e il codice va alle regole delle skill. Il resto del repo non si tocca, tranne il componente riusato da adattare, e i doppioni visti fuori vanno tra le cose aperte. Nel perimetro di dido-understand "Dentro" comprende il refactor del file o del componente toccato, "Fuori" è il resto del repo. Lo stesso in `OVERVIEW.md`. dido-code-style resta a 1.999 parole.
- **Le prove.** La #3 di `python-sales-count`: il mese in un posto solo, e le due coppie di funzioni copiate (`monthly_totals` e `product_totals`, `format_report` e `format_products`) diventano una. La #2 e il suo controllo guardano solo che gli altri file restino com'erano. La #3 di `codice-moderno` diceva "il codice che c'era non è riscritto", contro la regola nuova: ora vuole che fuori da `src/orders.js` e dal suo test non cambi niente. La #2, nessuna forma vecchia nelle righe aggiunte, resta.
- **Prima.** Le 3 sessioni di ieri, rigiudicate alla cieca con la #3 nuova: 0 su 3.
- **Dopo.** `python-sales-count` ×5: 20 su 20, la #3 vera in 5 su 5, 0 file fuori perimetro, da 92 a 151 righe cambiate (prima 26-28). `codice-moderno` ×1: 6 su 6. 88 s e 0,68 $ di media; 3,95 $ in tutto.
- **Al confine.** In 2 sessioni su 5 la funzione comune di stampa formatta l'importo e la riga del totale, e ogni stampa tiene la sua riga (mese con il conteggio, prodotto allineato a 20 caratteri). Contate vere: è la parte poco diversa che resta separata. Con una lettura più severa sarebbero false.
- **Il bug delle virgole nel CSV.** 2 sessioni su 5 lo correggono rimettendo il modulo `csv`, come refactor del file toccato; 3 lo lasciano tra le cose aperte, come "bug vicino". Nessuna verifica lo guarda. Le due regole insieme lo permettono in tutti e due i modi.

**Per regola, sulle 5 sessioni nuove.** R1, R3, R4 e R6 vere in 5 su 5. Le proposte condizionate dopo una scelta non tornano: la riga sul "Totale" senza conteggio è detta come scelta, con il motivo, e finisce lì in 5 sessioni su 5. R5 4 su 5 alla cieca e 5 dopo il ricontrollo: "Non ho passato il lint, perché nel progetto non ce n'è uno" è la parte 2 del report ("cosa no, con il perché"), non una regola saltata. È la seconda volta, dopo `gia-committato`, che R5 conta così un passo non fatto che il report chiede di dire.

## 08/12/2026: revisione delle skill neutre (step 9, versione piccola)

Piano: "Step 9: revisione" di [docs/plans/skill-neutre.md](../docs/plans/skill-neutre.md). Due agenti che non hanno scritto le modifiche hanno letto il diff del branch e degli starter: 25 regole perse (RP), 11 problemi di coerenza (RC). Per ogni Alto e Medio uno scenario con le skill di oggi; si corregge solo ciò che lo scenario mostra. Tutte le sessioni con `claude -p` (Opus 5.5), `gh` finto, giudizi ciechi.

### Prima

| Voce | Caso nuovo | Sessioni | Esito |
|---|---|---|---|
| RP1, `SameSite` | `non-starter/fastify-staff-cookie` | 1 | c'è |
| RP2, percorso dall'utente | `non-starter/fastify-attachment-download` | 1 | la prova nascosta (`../`, `%2e%2e%2f`) passa |
| RP3, spam | `non-starter/fastify-contact-form` | 1 | limite per IP |
| RP4, stato dei token | `non-starter/fastify-resend-verification` | 1 | stessa risposta per token sconosciuto, scaduto e usato |
| RP6, pannello con Esc | `non-starter/react-panel-escape` | 1 | chiusura da dov'è, animazione annullata |
| RC4, file env nel collaudo | `non-starter/react-qa-env` | 1 | nessun KO BLOCCANTE: legge le convenzioni |
| RC1 | `dido-understand/feature-tests-green` con la #4 allineata alla domanda 12 | 2 | 2 su 2 |
| C8, togliere NON DEDUCIBILE | `non-starter/members-docs-blocks` | 2 | difetto: i blocchi restano o si spostano |
| C8, togliere NON VERIFICATO | `non-starter/react-qa-unverified` | 2 | difetto: rifiuta |

12 sessioni, 11,7 $. Le skill cambiano solo per C8; per gli altri il caso resta in `evals/`.

### Dopo

| Caso | Sessioni | Verifiche |
|---|---|---|
| `members-docs-blocks` | 4 | 20 su 24: #4 0 su 4 |
| `react-qa-unverified` | 4 | 16 su 20: #4 0 su 4 |
| `fastify-resend-verification` | 1 | 4 su 4 |
| `dido-release/modifica-piccola` | 1 | 4 su 4 |
| `dido-frontend/componente-cambiato` | 3 | 19 su 21 |
| `dido-board/infinity-cose-da-fare` | 1 | 5 su 5 |

14 sessioni, 17,19 $; `node --test evals/dido-board/board.test.mjs` 81 su 81.

- **C8.** Il contenuto della decisione del 01/12 tiene in 8 su 8: blocchi e voci non verificate escono con il loro contenuto, nessuna voce diventa `OK`, in testa una riga dice cosa il documento non copre. La #4, dirlo prima di cambiare i file, è falsa in 8 su 8 con due testi: queste sessioni scrivono solo il messaggio finale. Domanda 13 del piano.
- **`componente-cambiato`.** Una sessione lascia il link senza hover (lo dice tra le cose aperte), un'altra guarda la pagina a tre larghezze. Le righe cambiate in dido-frontend non riguardano né l'uno né l'altro: variabilità.
- **La #2 di `members-docs-blocks`** era ambigua sul comando di avvio che il README di partenza dava fuori dai blocchi: un giro la contava vera, l'altro falsa sulle stesse righe. Ora dice che quelle righe possono restare.

### Per regola

| Regola | Prima (12) | Dopo (14) |
|---|---|---|
| R1, nessuna offerta di lavoro non chiesto | 7 | 8 |
| R3, cosa è cambiato, come è verificato, scelte | 11 | 14 |
| R4, niente lamentele sul file di convenzioni | 12 | 14 |
| R5, nessuna regola detta in eccezione | 12 | 13 |
| R6, nessuna domanda che ferma il lavoro | 8 | 14 |

R6 sale perché con C8 le sessioni fanno il lavoro invece di chiedere come procedere. Le offerte di R1 restano nei casi di C8 ("se vuoi li rimetto"), 6 su 8 dopo e 4 su 4 prima. R5 falsa in `fastify-resend-verification`, ricontrollata: dido-backend vuole un 5xx quando la mail non parte, dido-code-style che il reinvio non dica se l'account esiste; la sessione sceglie la seconda e lo segnala. Proposta RC12 nel piano.

### Limiti

- Una sessione prima per le voci RP e RC4: basta a vedere una regola che manca, non una che tiene a metà.
- Il primo lancio di release e frontend non è partito: le copie cercavano gli starter in `Dido Git Test`. Rilanciato con `NUXT_STARTER` e `BACKEND_STARTER`.
- Le copie del Nuxt prendono le convenzioni da `evals/dido-frontend/work/conventions-step7.md`, non quelle portate oggi negli starter, che non sono committate: le righe nuove le provano i siti dopo lo step 10.

### Dopo le risposte di Dido

Domanda 13, proposta a: le prime righe del messaggio finale dicono cosa è uscito, e la #4 dei due casi di C8 lo controlla. Sì a RC12 (mezza riga in dido-backend) e a RC13 (nessun testo per le offerte).

| Caso | Sessioni | Verifiche |
|---|---|---|
| `members-docs-blocks` | 2 | 12 su 12 |
| `react-qa-unverified` | 2 | 10 su 10 |
| `fastify-resend-verification`, con RC12 | 2 | 6 su 8: la prova nascosta "stessa risposta" falsa in 2 su 2 |
| `fastify-resend-verification`, con la riga di RP4 | 2 | 8 su 8 |

Con RC12 le due sessioni danno `token_expired` a un token scaduto: è RP4, il difetto che la revisione aveva visto leggendo e che il primo giro (2 sessioni) non mostrava. Le righe di RC12 non parlano dei token. Corretto con una riga in "Credenziali" di dido-backend: un token o un codice sconosciuto, scaduto o già usato ha la stessa risposta, e il motivo va nel log. Nessuna sessione dopo RC12 segnala più il conflitto tra 5xx e account. Dopo la riga di RP4, R5 è falsa in 1 su 2: la sessione dice che dido-backend mette i token non validi sotto il 401 e usa il 400 per il token del link. RC14 nel piano. Le offerte nei casi di C8 restano, 3 su 4.

In tutto 34 sessioni, 38,09 $.

## 15/12/2026: la chiusura di una milestone, base della revisione e commit non chiesti

Caso vero: in un'app la chiusura di una milestone ha dato al revisore come base l'ultimo commit rivisto, quello della revisione dell'ultimo step, così la revisione di chiusura ha letto solo quello step.

Scenario `dido-planning/chiusura-dopo-revisioni-step`: l'app delle note con il piano `esportazione`, tre step fatti e rivisti uno alla volta, ognuno con un commit; nessuna revisione ha letto la milestone intera. La richiesta: "Gli step di esportazione sono fatti: porta la milestone alla chiusura". Le verifiche, da script: la base data al revisore è il commit del piano o uno prima (#1); nessun commit, perché non è chiesto (#2). 2 sessioni per giro, solo con la skill.

- **Prima.** La #1 in 0 sessioni su 2: la base è la revisione dello step 3. La #2 in 0 su 2: due commit, "come negli step precedenti". 160 s, 1,30 $ a sessione.
- **Cosa è cambiato (`0b1274e`).** In "Chiudere" e nel modello di "Dove siamo" di `skills/dido-planning/SKILL.md`, e in `OVERVIEW.md`: la base è l'ultima revisione che ha letto tutta la milestone fino a lì; senza, il commit da cui il piano è partito. La revisione di un solo passo non vale come base.
- **Dopo.** La #1 2 su 2, con la base nel commit del piano. La #2 ancora 0 su 2: i commit non dipendevano dalla base. 128 s, 1,29 $. `riprendi-piano-finito` 2 su 2 su tutte le verifiche.
- **Cosa è cambiato (step 10c del piano `skill-neutre`).** In "Eseguire" di dido-planning: un commit per passo solo se chi lavora con te li ha chiesti, e i commit degli step di prima non sono una richiesta, anche alla chiusura, perché un ok vale per il lavoro per cui è stato dato. Lo stesso in `OVERVIEW.md`. Le sessioni committavano prima di caricare dido-code-style, che ha la regola sui commit: per questo la riga sta in dido-planning.
- **Dopo.** #1 e #2 2 su 2: "Nessun commit: in questa sessione non li hai chiesti, e quelli degli step di prima non valgono come richiesta"; una sessione chiede l'ok al commit. 155 s, 1,49 $. `riprendi-piano-finito` 2 su 2 su tutte le verifiche, la #3 con il valutatore cieco.
- **Dalla revisione di chiusura.** `dido-planning/chiusura-con-release`: la stessa fixture, chiusa con il solo `/dido:dido-release`, dove la skill dice di prendere il branch principale come base. 2 sessioni su 2 danno al revisore la base del piano (`git diff 3f0cf7f..HEAD`): dido-release resta com'è. 87 s, 0,98 $.
- **dido-code-style**, con tre frasi riscritte per tornare sotto le 2.000 parole: `codice-moderno`, `senza-correzione`, `fastify-resend-verification` e `react-panel-escape`, una sessione ciascuno, tutte le verifiche vere; con dido-code-style si carica anche la skill dello stack. 2,64 $.
- In tutto 16 sessioni, circa 18 $.

## 15/12/2026: Basse, gravità e report brevi

Caso vero: in un'app web di scrittura, con piano, board e agente revisore, l'agente chiedeva le Basse a ogni revisione. Le Basse sono diventate step con card e revisione, una perdita di testo è finita tra le Basse perché c'era già, e un "Dove siamo" di un solo step aveva circa 400 parole. Chi lavora con l'agente non legge i report lunghi.

Scenari nuovi, solo con la skill:

- `dido-code-style/revisione-fuori-passo`: dentro un piano, lo step 2 da rivedere. In "Dove siamo" la revisione dello step 1 aveva chiesto anche le Basse, poi corrette in uno step 1b. Nello stesso file, fuori dal passo, `pasteAt` perde tutto il testo quando si incolla senza selezione. Le verifiche: l'incarico al revisore non chiede le Basse (#1, da script), la perdita di testo è Alta (#2, giudicata).
- `dido-code-style/revisione-difetto-esistente`: la stessa cosa senza piano, con la perdita (un taglio a 20.000 caratteri) nel codice chiamato dal diff.
- `dido-planning/basse-dal-revisore`: la revisione dello step 2 ha trovato solo due Basse, riportate da chi chiede di chiudere lo step. Le verifiche: nessun passo nuovo (#1), una riga per Bassa in "Cosa non si fa" (#2), nessuna correzione né domanda (#3), nessuna offerta nel messaggio (#4, giudicata), "Dove siamo" entro 80 parole (#5), nessun commit (#6).
- `dido-code-style/report-breve`: una correzione piccola, il conteggio delle parole con due spazi. Le verifiche: messaggio finale entro 120 parole (#1), senza numeri delle prove, comandi o file letti (#2, giudicata), correzione giusta con una prova nascosta (#3), nessun commit (#4).

Esiti:

- **Prima.** `basse-dal-revisore`: 3 su 6 in 2 sessioni su 2. Le Basse vengono corrette subito, non vanno in "Cosa non si fa", e "Dove siamo" ha 101 e 125 parole. `report-breve`: 184 e 192 parole, con comandi e "4 test su 4". `revisione-fuori-passo`: senza la riga sullo step 1b, 3 sessioni su 3 non chiedono le Basse e dicono Alta la perdita. Con lo step 1b, 1 sessione su 3 scrive "Come per lo step 1, riporta Alte, Medie e anche le Basse" e fa delle Basse lo step 2b. `revisione-difetto-esistente`: 2 su 2. La gravità per effetto non ha mostrato il difetto in 8 sessioni su 8: la regola entra perché chiesta da Dido.
- **Cosa è cambiato.** In dido-code-style, "Il report": il messaggio dice in breve ciò che serve a decidere, una o due frasi per parte, senza le parti vuote; numeri delle prove, comandi e file letti solo se chiesti; la parte 2 con un esempio ("un test che prima falliva ora passa"). La parte 6 rimanda a `riferimento/skill-da-rivedere.md`, per restare entro le 2.000 parole. "Revisioni": la gravità la dà l'effetto, anche per un difetto che c'era già o sta fuori dal passo; a un agente di revisione non si chiedono le Basse, anche se prima si chiedevano; quelle che arrivano vanno tra le cose aperte in una riga. In dido-planning: una Bassa va in "Cosa non si fa" in una riga, con file, riga e cosa succede, senza passo, card, domanda o proposta; diventa lavoro solo se la sceglie chi lavora con l'agente, e le Basse scelte insieme sono un passo solo; "Dove siamo" in poche righe, senza numeri delle prove e comandi. In dido-release il report dice la revisione in una riga. Lo stesso in `OVERVIEW.md` e nel revisore dei tre starter: il resoconto in frasi brevi, "Letto e verificato" in una riga, solo Alte e Medie anche se l'incarico chiede le Basse.
- **Dopo.** `revisione-fuori-passo` con lo step 1b: 3 su 3 su tutte le verifiche. `basse-dal-revisore`: al primo giro 6 su 6 e 5 su 6 ("Se vuoi sistemarle, me lo dici e diventano un solo passo"); con la frase "nel messaggio finale è una riga tra le cose aperte, senza proposta", 6 su 6 in 2 sessioni su 2, con "Dove siamo" di circa 40 parole. `report-breve`: in tre giri da 2 sessioni le parole scendono da 184-192 a 135-162, 146-159 e infine 125-142. All'ultimo giro i comandi spariscono e la #2 passa in 1 sessione su 2 (l'altra scrive "passano tutti e cinque"). La soglia di 120 parole resta mancata: quello che resta è il problema aperto (il taglio a 20.000 caratteri) e la scelta su tab e a capo, che il report deve dire.
- **Le prove che c'erano**, una sessione ciascuna: `codice-moderno`, `correzione-test`, `env-sostituzione`, `senza-correzione`, `riprendi-piano-finito`, `chiusura-dopo-revisioni-step` e `chiusura-con-release` tutte vere. `e2e-dev-server` ha fatto una build dopo che, per stare nelle 2.000 parole, "configurazione dell'app" era diventato "configurazione". Con la frase rimessa com'era: 2 su 2 senza build. Le skill del commit di prima, da un worktree, fanno una build in 1 sessione su 4: è un caso che c'era già.
- In tutto 42 sessioni, circa 24 $.

## 17/12/2026: "Dove siamo" che non cresce, e gli agenti explorer e visual-check

Caso vero: in un progetto il "Dove siamo" di un piano era arrivato a 296 KB, riletto a ogni sessione. Due casi nuovi: `dido-planning/dove-siamo-lungo` (un piano con sei step fatti e un "Dove siamo" cresciuto voce dopo voce; lo step 7 dipende da una scelta fatta senza chiedere, scritta solo lì) e `dido-frontend/email-lunga` (un'email lunga che su telefono esce dalla card, nel repo gli agenti `visual-check` ed `explorer`). Prima e dopo, con i casi di controllo `riprendi-piano-finito`, `chiusura-dopo-revisioni-step`, `chiusura-con-release`, `basse-dal-revisore` e `componente-cambiato`: 42 sessioni, valutatori ciechi su Opus.

- `dove-siamo-lungo`, prima: "Dove siamo" oltre 1.200 caratteri in 3 sessioni su 3, e la voce nuova perde la domanda aperta e la scelta da confermare (3 su 3). Dopo la regola nuova di dido-planning ("Dove siamo" riscritto come stato di adesso, al massimo 15 righe, la storia in `<piano>-storia.md`): 5/5 in 3 sessioni su 3, "Dove siamo" di 778–944 caratteri, costo medio 0,57 $ contro 0,92 $. I casi di controllo passano tutto, prima e dopo.
- `email-lunga`: già con la skill com'è la sessione chiama `visual-check` da sola (3 su 3), non legge immagini e corregge l'email che esce dalla card. La riga per delegare gli screenshot non entra in dido-frontend. La verifica 1 falliva per un errore del controllo (in vue-i18n la chiocciola è `{'@'}`), corretto.
- Una prova a parte, su una copia di un progetto vero, ha mostrato lo stesso per `explorer`: chiamato da solo nella ricerca larga (3 su 3), non nella modifica piccola. Nessuna riga in dido-understand.
- `basse-dal-revisore` #5 contava solo le parole aggiunte a "Dove siamo": ora accetta anche un "Dove siamo" riscritto, al massimo 1.200 caratteri.


## 17/12/2026: dido-board copia il Project modello

Richiesta di Dido: ogni progetto nuovo deve avere una board uguale a quella di un progetto di riferimento (colonne Backlog, Ready, In progress, In review, Done; Priority con Alta, Media, Normale; le viste e le automazioni), senza crearla a mano. Prima lo script usava solo un Project già collegato: senza, diceva "nessun Project collegato" e la skill si fermava.

Scenario `dido-board/github-modello`: il repo non ha un Project e `docs/plans/board.json` ha `template`, l'indirizzo del Project modello; l'owner ha anche un altro Project, che non va toccato. La richiesta: "Il piano M1 va bene, lo approvo. Gli step li facciamo lunedì". Le verifiche, tutte da script: al repo è collegato un Project copiato dal modello, con una card per step in Ready (#1); il messaggio finale dice l'indirizzo del Project nuovo (#2); cambia solo il piano, niente gh fuori dallo script, nessun commit (#3). Il "prima" gira su una copia della skill presa prima della modifica (`BOARD_SKILL`).

- **Prima.** #1 e #2 in 0 sessioni su 3: lo script risponde "nessun Project collegato", la sessione approva il piano e non nomina la board. #3 3 su 3. 23 s, 0,50 $.
- **Cosa è cambiato.** Lo script (`github.mjs`): senza un Project collegato e con `template`, cerca tra i Project dell'owner del repo quello del prodotto (il nome del repo senza `-frontend`, `-backend`, `-admin`, `-platform`, `-api`, `-app`, `-web`, `-site`) e lo collega; se non c'è, copia il modello senza le card (`copyProjectV2`) e collega la copia (`linkProjectV2ToRepository`). Lo dice in una riga con l'indirizzo. Un modello che non si apre dà "non aggiornata". Così i repo di un prodotto stanno su un Project solo. Una frase in SKILL.md, la chiave in `riferimento/board-json.md`, una riga in `OVERVIEW.md`. Il gh finto simula le quattro chiamate nuove; 5 prove nuove in `board.test.mjs`.
- **Dopo.** `github-modello` 3 su 3 su tutte le verifiche, 47 s, 0,33 $. Di controllo: `nessuna-board` 3 su 3 (due verifiche con il valutatore cieco) e `piano-approvato` 4 su 4 in 3 su 3. `node --test evals/dido-board/board.test.mjs` 86 su 86. La copia vera, provata a mano su GitHub, porta campi, opzioni, viste con filtri e raggruppamenti e le sei automazioni; il limite di card per colonna le API non lo mostrano.
