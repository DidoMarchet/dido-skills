# Cosa fanno le skill dido-*

Il riassunto per chi entra in un progetto. Le skill sono linee guida di sviluppo e di mantenimento che valgono per ogni progetto e per chiunque ci lavori: non nominano strumenti, tranne dido-board, fatta per la board di un GitHub Project o di Infinity. Le regole vere stanno nelle skill, in `skills/`: se qui qualcosa non torna, vale la skill.

**Con quali strumenti** un progetto applica le skill, e **cosa controlla il suo lint**, sta nelle convenzioni del progetto, di solito `docs/conventions.md`. Un progetto nato da uno starter le prende da lì quando nasce, poi sono sue.

## Chi vale su chi

Quando due fonti si contraddicono vale la prima di quest'ordine:

1. ciò che serve perché il codice funzioni (linguaggio, framework, libreria);
2. le indicazioni di chi lavora con te;
3. il `CLAUDE.md` del progetto, quando è più specifico;
4. le skill `dido-*`;
5. le skill di altri e il codice che c'è.

Il progetto decide strumenti, struttura, nomi, stile e aspetto; le skill decidono il metodo (correttezza, sicurezza, dati, accessibilità, prove), dove il progetto può essere più severo, non più largo. Il codice che c'è non è una regola: dove va contro le skill si seguono le skill, e la differenza va nel report.

## Lingua

Sta in `claude/CLAUDE.md`, che vale anche fuori dalle skill:

- il codice è in inglese: ogni nome nuovo (variabili, funzioni, file, chiavi, variabili d'ambiente);
- commenti, doc, commit e risposte sono in italiano;
- i nomi che ci sono già restano come sono, in qualunque lingua;
- un prompt o una skill per un altro agente resta nella sua lingua.

## dido-code-style: ogni progetto

**Scrivere il codice**

- **Semplice e attuale**: le forme del linguaggio nella versione del progetto, la soluzione più semplice per la richiesta di oggi, nomi che dicono cos'è la cosa.
- **Una cosa, un componente**: prima di scrivere si cerca chi lo fa già e lo si usa, adattato se il compito è poco diverso. Nel file o nel componente che si tocca il refactor è parte del lavoro: i doppioni diventano uno. I doppioni negli altri file vanno tra le cose aperte.
- **Un livello in più** (factory, cache, coda, un'opzione) solo con un bisogno vero: una seconda implementazione o una misura.
- **Si toglie e si spegne**: le parti opzionali si agganciano al nucleo, mai il contrario. Una parte che manca o non risponde spegne solo ciò che ne ha bisogno.
- **Niente effetti nascosti**: `get`, `find`, `check` e `validate` non scrivono, e nessuna funzione cambia i suoi argomenti.
- **Togli il vecchio** nella stessa modifica (codice, test, doc, configurazione), senza shim. Un contratto pubblico (un'API di altri, dati salvati, URL indicizzati) cambia con una migrazione.
- **Commenti** sul perché; niente TODO senza un lavoro in programma.
- **Un fatto, un posto**: le doc dicono ciò che il codice non dice e per il resto rimandano alla fonte.
- **Lint**: i problemi nuovi si correggono, avvisi compresi. Una regola si spegne solo per una riga, con il motivo, o nella config del progetto.

**Dati e sicurezza**

- Le scritture che devono riuscire insieme stanno in una transazione. Per un effetto esterno (email, pagamento) si sceglie come si recupera se va a metà.
- Liste paginate, niente query in un ciclo, niente stato in memoria che si rompe con più processi.
- In proporzione a ciò che si tocca: input validato al confine, permessi controllati sul server, niente segreti o stack trace in risposte e log, niente SQL o HTML costruiti con le stringhe, rate limit senza lock-out, file caricati controllati, dipendenze nuove solo se servono.

**Test e verifica**

- Ogni comportamento nuovo e ogni fix ha un test, che senza la modifica fallisce. Si testa dall'interfaccia pubblica e si finge solo il confine. Un test non si piega al codice e non si salta.
- **Fatto vuol dire eseguito**, con prove in proporzione a ciò che cambia. La suite completa gira una volta, solo se il lavoro tocca codice condiviso o chiude una milestone; le E2E durante il lavoro sul dev server. Il resoconto di un subagente non è una prova.

**Commit e report**

- Commit solo quando chi lavora con te lo chiede, a parole o con `/dido:dido-release`, con i soli propri file aggiunti per nome. Più sessioni sullo stesso repo: un worktree ciascuna. Push solo con l'ok.
- Il report è breve e dice ciò che serve a decidere: cosa è cambiato, se è verificato, le scelte fatte senza chiedere, la sicurezza, cosa resta aperto, gli eventuali casi per dido-skills, il commit e la domanda che blocca. Una o due frasi brevi per parte, senza le parti vuote; i dettagli (numeri delle prove, comandi, file letti) solo se chiesti. Poi finisce, senza "se vuoi posso anche…".
- **Skill da rivedere**: quando chi lavora con te ha corretto l'agente su ciò che una skill dice o non dice, o una regola andava contro la richiesta, il report ha il testo pronto di una issue `caso` per dido-skills, senza nome del cliente, URL, valori dell'env o codice, perché il repo è pubblico. La issue si apre con l'ok.

**Revisioni e analisi**

- **Revisioni**: solo problemi di gravità Alta e Media, niente estetica. La gravità la dà l'effetto, anche per un difetto che c'era già o sta fuori dal passo: un testo dell'utente perso è Alta. A un agente di revisione non si chiedono le Basse; quelle che arrivano vanno tra le cose aperte in una riga, senza diventare lavoro. Se non c'è niente, "ok" in una riga. Un commento ricevuto si controlla sul codice prima di applicarlo.
- **"Analizza il repo"**: più agenti leggono tutto e altri provano a smentire ogni problema, anche di gravità Bassa. Costa molto: si avvisa prima.

## dido-frontend: frontend

Per ogni framework. I fatti di Nuxt validi per ogni progetto Nuxt stanno in `riferimento/nuxt.md`, letto solo lì.

- **Componenti**: ognuno usa le sue classi e quelle del design system e parla con gli altri con prop, eventi, slot o uno store, mai cercando il loro DOM. Lo stesso tipo di elemento si comporta allo stesso modo in tutto il sito. Le immagini si dimensionano per larghezza.
- **Hover**: sul touch niente hover, neanche alla pressione. Ogni elemento cliccabile ha un riscontro all'hover e al focus, quello del progetto; se il progetto non ne ha uno, non si inventa.
- **Testi**: il registro di quelli che ci sono, bottoni con l'azione, errori che dicono come rimediare, conferme che ripetono l'azione. Con più lingue i dizionari sono specchi, e nel template non ci sono condizioni sulla lingua.
- **Dati**: il CMS e le API si leggono da un punto ciascuno, mai dai componenti. Un dato che manca dà uno stato gestito; solo il contenuto principale fa errore (500 se la fonte non risponde, 404 se non c'è). Nel bundle del client solo valori pubblici, i token solo in memoria, niente HTML scritto da un utente.
- **Terze parti**: quelle di tutto il sito in un punto all'avvio, quelle di una pagina in un modulo più un componente. Senza la loro config non fanno niente, e si tolgono cancellando i loro file. Prima di dire cosa fanno, si misurano domini e cookie.
- **Errori**: un errore catturato arriva all'error tracking; un mismatch di idratazione si corregge.
- **SEO**: si indicizza solo la produzione; meta, canonical e hreflang da un punto solo; la sitemap pagina le risposte del servizio.
- **Accessibilità**: un `<h1>`, contrasto AA, `:focus-visible`, `alt` giusti, l'esito di un'azione annunciato spostando il focus, reduced motion rispettato.
- **Motion** (`riferimento/motion.md`, letto quando qualcosa si muove): solo `transform` e `opacity`, salvo i casi che il file dice.
- **Sessione con un backend** (`riferimento/sessione.md`): cosa fa il client con 401, 400 e 403, un refresh alla volta anche tra le schede.
- **Verifica** in proporzione: sempre lint, pagina 200 senza errori in console e test toccati; per un ritocco uno screenshot da telefono e uno da desktop; per una pagina, una sezione o un layout nuovi il confronto con gli elementi simili e cinque larghezze, da 360 a 1920.

## dido-backend: backend

Per ogni linguaggio, framework e database. Formato delle risposte, prefissi e nomi li decide il progetto.

- **Contratto**: rotte, campi e status stanno in un posto solo (la spec OpenAPI o la doc che lo tiene) e cambiano con il codice. Ogni errore esce nel formato d'errore dell'API, con gli header CORS.
- **Status** con un solo significato: 400 input sbagliato (anche il token di un link che non vale), 401 solo sessione o credenziali non valide, 403, 404, 409 anche per scritture concorrenti, 429. Un servizio da cui la richiesta dipende che non risponde è un 5xx del progetto, tranne dove direbbe se un account esiste.
- **Errori**: gli errori di dominio diventano risposte in un punto solo. In produzione un errore inatteso ha un messaggio generico e il dettaglio va nei log. La readiness controlla il database, non un servizio esterno.
- **Validazione**: i campi comuni definiti una volta, l'email normalizzata; unicità ed esistenza nella logica di dominio, con il vincolo del database come ultima difesa.
- **Autenticazione**: un punto solo; audience diverse con token distinti; disattivazione e cambio di ruolo valgono dalla richiesta dopo; una rotta self-service prende l'id dal token.
- **Credenziali**: password con un hash lento, token e codici salvati solo come hash, la stessa risposta per un token sconosciuto, scaduto o già usato. La password di un account nuovo la sceglie chi apre il link arrivato nella casella.
- **Sessioni** (`riferimento/sessione.md`): refresh token che ruota, OTP legato alla challenge del login.
- **Rate limit** per IP o per challenge, mai solo per account; con più processi i contatori in uno store condiviso.
- **Dati**: schema solo con migration, campi delle query elencati, indici sulle colonne filtrate in una tabella che cresce, scontri tra scritture rilevati con un 409.
- **Segreti** salvati nel database cifrati; l'API dice solo se ci sono.
- **Audit** degli eventi di sicurezza, se il progetto lo ha o il rischio lo chiede.
- **Test** dalle rotte HTTP, su un database dello stesso tipo della produzione, senza servizi esterni veri; un test con il servizio esterno che non risponde.
- Un fix di sicurezza o di correttezza trovato in un progetto nato da uno starter si segnala, così si porta nello starter e nei gemelli.

## dido-planning: lavori grandi

- Un lavoro piccolo si fa e basta. Uno di più passi ha un piano in `docs/plans/`, che chi lavora con te approva. Un prodotto nuovo ha anche `docs/PROJECT_CHARTER.md`, con requisiti, invarianti e milestone.
- Prima del piano si chiede solo ciò che cambia il risultato, in un messaggio, con una proposta per domanda.
- Chi lavora con te decide il prodotto e il design; l'agente le scelte tecniche, scritte nel piano.
- Il design viene prima del codice: un'interfaccia nuova si approva in `docs/design/`.
- Passi piccoli, ognuno verificato; un commit per passo (`M2 step 4: …`) solo se chi lavora con te ha chiesto i commit: quelli degli step di prima non sono una richiesta.
- Niente si perde: quello che emerge entra nel piano con la data (un passo nuovo, "Cosa non si fa", "Domande aperte"), mai solo in chat.
- Una Bassa va in "Cosa non si fa" in una riga, con file, riga e cosa succede: niente passo, card o domanda. Diventa un passo solo se chi lavora con te la sceglie da sé, senza proposta, e le Basse scelte insieme sono un passo solo.
- "Dove siamo", in fondo al piano, è la memoria tra una sessione e l'altra: lo stato di adesso, riscritto a ogni passo, al massimo 15 righe. La storia, una voce per passo, va in `docs/plans/<nome>-storia.md`, che a inizio sessione non si legge.
- Le decisioni tecniche vanno in `docs/decisions/`, il report di chiusura in `docs/reports/`.
- Alla chiusura: ripasso del piano voce per voce, revisione dell'agente `revisore` sul diff dall'ultima revisione che ha letto tutta la milestone (non quella di un solo passo), report. La milestone la chiude chi lavora con te.
- Uno step che prende una persona diversa dal solito lo dice nel suo testo: "Chi: <nome>".
- Se il progetto ha dido-board, la board del progetto (GitHub Project o Infinity) segue il piano: una card per step e una per domanda aperta.
- Il messaggio finale di una sessione sul piano, anche senza codice (approvazione, ripresa), è breve e ha le parti del report di dido-code-style.

## dido-understand: capire il lavoro, obiettivo e fine

- Un compito di più passi parte dall'obiettivo, in due o tre righe nel primo messaggio: cosa sarà vero alla fine, con quale prova, cosa resta fuori. Con un piano è il suo "Si chiude quando".
- Analisi, architettura, implementazione, debugging e analisi di prodotto hanno ognuna il suo criterio di fine. Il criterio è quello scritto, né più severo né più largo; quando è vero, una verifica, il report e ci si ferma.
- Ciò che è fatto non si rifà: verifiche, ricerche e decisioni si riaprono solo con un elemento nuovo. Controllarlo costa poco: git log, le misure, il codice che realizza la decisione.
- Dopo un tentativo che lascia l'errore identico, prima i fatti e poi un'altra modifica. Dopo tre tentativi falliti ci si ferma, ma non prima, se resta un'ipotesi che si prova con poco.
- Si chiede solo per il prodotto, per ciò che non si annulla e per le scelte che, sbagliate, butterebbero il lavoro. Ciò che le regole del progetto affidano all'agente si fa.
- I problemi gravi visti si segnalano sempre, anche una transazione o una connessione tenuta aperta mentre si aspetta un servizio esterno. Il perimetro è ciò che serve al risultato e il file o il componente toccato: il resto del repo va in una riga tra le cose aperte, senza farlo né proporlo.
- **Parti chiuse**: quelle elencate in `docs/parti-chiuse.md` non si toccano senza consenso.
- Il report di un'analisi: la risposta, una riga per prova, cosa cambierebbe la risposta, le cose aperte, senza come correggerle.

## dido-release: chiudere un lavoro

Si lancia a mano con `/dido:dido-release`.

1. Perimetro: resta solo ciò che serve alla richiesta; le modifiche di altri non entrano nel commit.
2. Revisione dell'agente `revisore`, che non ha scritto il codice e riceve solo la richiesta, i criteri e la base del confronto.
3. Lint e test dei file toccati, mentre il revisore lavora.
4. Correzione dei problemi Alti e Medi, ognuno con il suo test. Dopo una correzione Alta, un secondo giro di revisione.
5. Prove in proporzione: se il lavoro tocca codice condiviso o chiude una milestone, suite completa con le prove end-to-end sulla build, e build, una volta; altrimenti le prove del passo 3 e la build.
6. Commit dei soli file del lavoro. Con dido-board, gli step del commit passano in Done; quello che aspetta il push, dopo il push.
7. Push e deploy solo con l'ok di chi lavora con te. Il lavoro è chiuso quando la CI è verde e ciò che è cambiato è provato sull'ambiente.
8. Report breve: cosa è cambiato, cosa è stato verificato e cosa no, in una riga cosa ha trovato la revisione, le scelte fatte senza chiedere, cosa resta aperto. Con un piano, anche "Dove siamo".

## dido-board: la board del piano

- Sulla board del progetto, una card per step del piano: un titolo da persona, cosa fa lo step in una o due frasi, i repo che tocca, il link al piano e nell'ultima riga la chiave dello step (`M5 step 3`). Le cose da fare dello step, spuntate come dice il piano, vanno dove la board mostra le caselle. Ogni domanda aperta ha la sua card, in Backlog finché non ha risposta, poi in Done.
- La card segue il lavoro: Ready quando lo step è deciso (piano approvato, nessuna domanda aperta, nessun ok che manca), Backlog finché aspetta una risposta, In progress quando parte, In review quando è fatto e verificato, Done quando entra in un commit e non aspetta altro (il rilascio, dopo il push). Così la board dice cosa è deciso e cosa no. Su GitHub le card di ogni colonna, tranne Done, stanno nell'ordine del piano, prima le domande: in cima c'è quella che viene dopo.
- Ogni card ha chi la prende (quello di `board.json` o quello che lo step dice con "Chi:"), il tipo (Bug, Feature, Task; Domanda per le domande), la priorità e la milestone, che è il piano. La priorità distingue anche in un piano in fila: Alta per il primo step quando gli altri usano il suo risultato, per ciò che blocca un'altra persona o ha una scadenza, Normale per ciò che è facoltativo o da fare più avanti, Media il resto.
- Su GitHub ogni card è una issue del repo nel Project: assegnatario, tipo della issue, milestone del repo, e Priorità, Reparto e Referente come campi del Project. In Done la issue si chiude; uno step che esce dal piano la chiude come non pianificata. Quando chi lavora con te chiude la milestone, la skill chiude anche quella del repo.
- Il piano resta la fonte: dove la board non coincide, vale il piano.
- La board si legge solo con lo script, che dà le card come le vuole per scriverle. Una card che c'è già cambia solo in quello che si manda.
- Non ferma mai il lavoro: senza una board collegata non fa niente, e se la board non risponde lo dice in una riga del report. Una card che la board rifiuta non ferma le altre: si rimanda una volta, poi va nel report.
- Ogni cambio della board è detto in chat, con la risposta dello script, che nel report fa da prova.
- Di base la board è il GitHub Project collegato al repo: serve gh con lo scope project (`gh auth refresh -s project`) e il repo collegato al Project (scheda Projects del repo, "Link a project"). Chi prende le card, il referente e il reparto si scrivono in `docs/plans/board.json`; i campi Reparto e Referente si aggiungono una volta al Project, a mano. La priorità va nel campo Priority che GitHub crea di base (P0, P1, P2) o in uno che si chiama Priorità, anche senza `board.json`.
- Con un Project modello in `board.json` (`template`), un repo senza Project prende quello del suo prodotto, se un altro repo del prodotto lo ha già, o una copia del modello: colonne, campi, viste e automazioni, senza card. La skill lo dice con l'indirizzo.
- Una board di Infinity si scrive in `docs/plans/board.json`: l'URL, la colonna di ogni stato, chi prende le card, il referente, il reparto e, se la cartella li ha, gli attributi del tipo e della milestone; la priorità di ogni card la dà l'agente. Il token è `INFINITY_TOKEN`, dall'ambiente o da `.env.local`.
- Se il repo non ha né un Project né `board.json`, all'inizio la skill chiede una volta se c'è una board di Infinity, con quei dati; se non c'è, lo scrive in `board.json` e non chiede più.

## dido-operations: incidenti e guasti in produzione

- In un incidente prima si rimette in piedi il servizio, poi si corregge la causa. Se il guasto è cominciato con un rilascio, la prima proposta è tornare alla versione di prima, con il comando pronto e cosa cambia tornando indietro (dati, migration, stato che si perde).
- Il messaggio dice chi è stato toccato e come (chi ha pagato senza ricevere, dati persi), con la prova. Chi propone l'azione dice anche come si saprà che ha funzionato, con il comando: il sintomo degli utenti sparito. Dopo l'azione la verifica si fa. Ogni azione che cambia la produzione aspetta l'ok di chi lavora con te.
- Il messaggio finale ha le parti del report di dido-code-style, anche quando propone un'azione e aspetta l'ok.
- Prima della produzione, gli avvisi misurano ciò che sentono gli utenti, con soglia e destinatario: servizio irraggiungibile da fuori, 5xx in aumento, l'operazione che conta che fallisce, tempi di risposta.
- Un errore inatteso arriva a qualcuno: error tracking o un avviso, agganciato in un punto solo e spento senza chiave. Un servizio esterno che non risponde ha misura e avviso suoi.

## Le altre skill dido-*

- **dido-checklist-sito-web**: collaudo di un sito (tecnica, performance, SEO e ricerca con AI, accessibilità, privacy, sicurezza). Una voce non verificata si scrive "NON VERIFICATO", mai spuntata. Consegna il report per il cliente; la checklist spuntata solo su richiesta.
- **dido-platform-docs-writer**: README e doc operative (avvio, deploy, variabili, guasti). Si scrive solo ciò che i file dimostrano; il resto è "NON DEDUCIBILE". Porte, versioni e variabili non si copiano: si rimanda al file.

## Le skill di altri

Danno conoscenza, ma dove dicono altro valgono le skill `dido-*` e le convenzioni del progetto. Le eccezioni generali sono nei file `riferimento/skill-di-terzi.md` delle skill. Le più frequenti:

- il codice d'esempio di una skill si riscrive nei file, nei nomi e negli strumenti del progetto;
- niente brainstorming o piani obbligatori: il processo lo danno dido-understand, dido-planning e dido-code-style;
- con un design di riferimento, il design è il brief: niente direzioni, sezioni o animazioni che non chiede;
- skill e plugin si installano come dicono le istruzioni del progetto, e nessun installatore scrive in quelle istruzioni;
- i file di lavoro degli strumenti stanno in cartelle ignorate da git; quali file di contesto entrano in git lo dicono le convenzioni del progetto.
