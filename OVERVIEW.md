# Cosa fanno le skill dido-*

Il riassunto per chi entra in un progetto. Le skill sono linee guida di sviluppo e di mantenimento che valgono per ogni progetto e per chiunque ci lavori: non nominano strumenti, tranne dido-board, fatta per la board di un GitHub Project o di Infinity. Le regole vere stanno nelle skill, in `skills/`: se qui qualcosa non torna, vale la skill.

**Con quali strumenti** un progetto applica le skill, e **cosa controlla il suo lint**, sta in `docs/conventions.md` del progetto. Lo porta `ai:update` dallo starter da cui il progetto è nato.

## Chi vale su chi

Quando due fonti si contraddicono vale la prima di quest'ordine:

1. ciò che serve perché il codice funzioni (linguaggio, framework, libreria);
2. le indicazioni di chi lavora con te;
3. il `CLAUDE.md` del progetto, quando è più specifico;
4. le skill `dido-*`;
5. le skill di altri e il codice che c'è.

Il codice che c'è non è una regola: dove va contro le skill si seguono le skill, e la differenza va nel report. Una regola saltata ha il motivo scritto accanto al codice e nel report.

## Lingua

- Il codice è in inglese: ogni nome nuovo (variabili, funzioni, file, cartelle, classi, chiavi, campi, variabili d'ambiente).
- Commenti, doc, commit e risposte sono in italiano.
- I nomi che ci sono già restano come sono, in qualunque lingua: non si traducono e non si rinominano.

## dido-code-style: ogni progetto

**Prima di scrivere**

- Leggere le istruzioni del progetto, le doc, la memoria, la storia git della zona e tutto il flusso coinvolto. Non riaprire decisioni già prese. La doc di una libreria si legge per la versione installata.
- **Parti chiuse**: quelle elencate in `docs/parti-chiuse.md` non si toccano senza consenso. Un componente generale che usano si può cambiare solo se loro restano uguali, e si verifica guardandole.

**Come si scrive**

- **Semplice**: il codice per il requisito di oggi. Niente astrazioni, opzioni o factory con un solo utilizzatore.
- **Una cosa, un componente**: prima di scrivere si cerca chi lo fa già e lo si usa, adattato se il compito è poco diverso. Mai una seconda copia. Nel file o nel componente che si tocca il refactor è parte del lavoro: i doppioni diventano uno e il codice va alle regole. I doppioni negli altri file vanno tra le cose aperte.
- **Modulare**: ogni funzionalità ha la sua cartella e il suo nome; si usa un modulo dal suo punto d'ingresso. Le parti opzionali si agganciano al nucleo, mai il contrario. Se una manca, si spegne solo lei.
- **Scalabile senza esagerare**: liste paginate, niente query in un ciclo, indici sulle colonne filtrate. Niente cache o code senza una misura.
- **Niente effetti nascosti**: `get`, `find`, `check` non scrivono. Email e webhook partono dopo il salvataggio.
- **Forma**: arrow function (`function` solo se usa `this` o è un generatore; i metodi negli oggetti e il codice scritto da uno strumento restano come sono), nomi interi che dicono cos'è la cosa, niente `console.log` di debug.
- **Lint**: i problemi nuovi si correggono, avvisi compresi; quelli che c'erano già restano. Una regola si spegne solo per una riga, con il motivo, o nella config del progetto.
- **Togli il vecchio**: chi sostituisce X con Y cancella X nella stessa modifica (codice, test, doc, e la configurazione che le convenzioni del progetto non dicono di tenere), senza shim di compatibilità. Niente codice morto.
- **Una protezione per problema**: niente controlli doppi "per sicurezza"; si valida al confine e poi ci si fida.
- **Modifiche minime**: un fix tocca le righe rotte. Niente refactor "già che ci sono".
- **Commenti** sul perché, non sul cosa.
- **Testi d'interfaccia**: titolo, contenuto, azioni. Aiuti solo per un formato o un limite, un'azione che non si annulla o un errore. Virgolette dritte, niente emoji né scuse. Login e reset non dicono mai se un account esiste.
- **Sicurezza**, quando la modifica tocca input, permessi, dati, segreti o dipendenze: il report ha una riga su cosa è stato controllato.

**Doc e memoria**

- **Un fatto, un posto**: le doc dicono ciò che il codice non dice (decisioni, procedure, ruolo di ogni parte). Una tabella che copia un file si toglie e al suo posto va il rimando.
- Le doc cambiano nella stessa modifica del codice. I fatti che codice e git non dicono vanno in memoria.

**Bug e test**

- **Bug**: prima la causa. Dopo tre fix falliti ci si ferma e se ne parla.
- **Test**: li scrive l'agente, nella stessa modifica. Ogni fix ha un test che senza il fix fallisce. Si testa dall'interfaccia pubblica e si finge solo il confine.

**Verifica e chiusura**

- **Si prova solo ciò che cambia**: lint dei file toccati, test collegati, la pagina o l'endpoint toccato, anche alla chiusura, che aggiunge la build. Suite completa, con tutte le prove end-to-end sulla build, una volta e solo quando il lavoro tocca codice condiviso o chiude una milestone. Le prove end-to-end durante il lavoro sul dev server.
- **Fatto vuol dire eseguito**. Il resoconto di un subagente non è una prova. Si decide solo su ciò che si è letto per intero.
- **Report** lungo quanto il lavoro: cosa è cambiato, cosa è stato verificato, cosa resta, le scelte fatte senza chiedere. Per un fix bastano tre righe. Poi ci si ferma, senza "se vuoi posso anche…".
- **Skill da rivedere**: una sezione del report solo quando chi lavora con te ha corretto l'agente su qualcosa che una skill `dido-*` dice diversamente o non dice, quando una regola andava contro la richiesta o un'altra regola, o quando non era chiaro come applicarla. Per ogni caso skill e regola, cosa ha fatto, cosa andava fatto, e il testo pronto di una issue `caso` per dido-skills, senza nome del cliente, URL, valori dell'env o codice, perché il repo è pubblico. La issue si apre con l'ok; la skill la cambia chi lavora con te.
- **Commit** solo quando chi lavora con te lo chiede, a parole o con `/dido-release`, e quando gli altri agenti sullo stesso repo hanno finito, con i soli propri file aggiunti per nome. Fino ad allora il report dice che il lavoro è da committare. Più sessioni: un worktree ciascuna. Push solo con l'ok di chi lavora con te.

**Revisioni e analisi**

- **Revisioni**: solo problemi di gravità Alta e Media, niente estetica. Se non c'è niente, "ok" in una riga.
- **Revisione ricevuta**: si controlla sul codice prima di applicarla; se è sbagliata si risponde con il motivo.
- **"Analizza il repo"**: più agenti leggono tutto e altri provano a smentire ogni problema. Anche la gravità Bassa (overengineering, codice morto, copie nelle doc). Costa molto: si avvisa prima.

## dido-frontend: frontend

- **Valori**: dal design, misurati e non a memoria, arrotondati a un token o a un multiplo di 5; font a multipli di 2 o 4. Le regole della skill valgono sopra il layout: una differenza dal design dovuta a loro non è un errore.
- **Design system**: classi e token che ci sono. Token solo per i valori ricorrenti, una scala tipografica sola, colori a scala per famiglia. Font e spazi grandi fluidi tra mobile e desktop, margine laterale fluido.
- **Componenti**: una cartella per componente, con il suo stile; i riusabili in un'area loro, che ricevono tutto da prop e slot. Un pattern esiste una volta sola. Classi BEM, varianti per sezione e mai per colore.
- **Stesso elemento, stesso comportamento**: caroselli, schede, hover, dissolvenze uguali in tutto il sito.
- **Hover** su ogni elemento cliccabile, solo dove il puntatore lo permette, con la stessa transizione e lo stesso stato alla pressione col puntatore. Sul touch niente hover, neanche alla pressione: solo la stretta dei pulsanti pieni.
- **Testi** dai dizionari delle lingue, divisi per area e sempre allineati; nessun testo scritto nei componenti. Ogni pagina è dichiarata nella config delle lingue, così entra nella sitemap.
- **Degrada, non cadere**: un dato o una config che manca dà uno stato gestito. Solo il contenuto principale fa errore: fonte che non risponde 500, contenuto che non c'è 404.
- **Dati**: il CMS e le API da un composable ciascuno, mai dai componenti. SEO, canonical e hreflang da un composable solo. Lo schema del CMS cambia solo con migration.
- **Configurazione** divisa per area; nel bundle client solo valori pubblici; si indicizza solo la produzione.
- **Terze parti**: per tutto il sito un plugin, per una pagina un composable più un componente. Si tolgono cancellando i loro file. Prima di dire cosa fanno, si misurano domini e cookie.
- **Chiamate a un backend con sessione** (`riferimento/sessione.md`): URL con il prefisso di versione, access token solo in memoria, un refresh alla volta anche tra le schede, cosa fare con 401, 400, 403 e 409.
- **Motion** (`riferimento/motion.md`, letto solo quando si tocca qualcosa che si muove): una libreria sola, a componenti, easing e durate dai token, apertura e chiusura nella stessa sequenza, solo `transform` e `opacity`, un solo sistema di scroll, reduced motion sempre rispettato.
- **Foto**: mai visibili mentre arrivano, mai zoom all'hover.
- **Accessibilità e SEO**: un `<h1>`, contrasto AA, `:focus-visible`, `alt` giusti, l'esito di un'azione annunciato spostando il focus.
- **Verifica** in proporzione: sempre lint, pagina 200 senza errori in console e test toccati; per un ritocco uno screenshot mobile e uno desktop; per un'interfaccia nuova o cambiata (una sezione, un componente, un layout) cinque larghezze con le skill di design del progetto e il confronto con gli elementi simili del sito.

## dido-backend: backend

- **Livelli**: rotta, controller (valida e risponde), service (logica ed errori di dominio). Niente repository. Un modulo è una cartella che si aggancia all'app con una riga.
- **API**: rotte sotto una versione, definita in un posto solo. Risposte `{ status: "ok", data }` o `{ status: "error", error }`. Status code precisi (400, 401, 403, 404, 409, 429, 503). Liste paginate dal server, ricerca come parametro.
- **Errori**: un solo gestore globale; un conflitto tra transazioni è sempre 409; in produzione il 500 è generico e il dettaglio va nei log.
- **Validazione** con uno schema in cima al controller; unicità ed esistenza nel service.
- **Autenticazione**: un middleware, che rilegge l'utente dal database a ogni richiesta. Audience diverse hanno token e cookie distinti. Una rotta self-service prende l'id dal token.
- **Credenziali**: password con un hash lento; token, OTP e challenge salvati solo come hash. La password di un account nuovo la sceglie chi apre il link arrivato nella casella.
- **Sessioni**: refresh token in un cookie HttpOnly che ruota a ogni uso. Un refresh token già ruotato che torna chiude la sua famiglia di sessioni. L'OTP vale solo con la challenge del login.
- **Rate limit** per IP o per challenge, mai solo per account, nemmeno con un'eccezione per i browser già usati. Se è chiesto per account, prima del codice si spiega il lock-out e si propone l'alternativa. Se lo store dei contatori non risponde, la richiesta passa.
- **Dati**: schema solo con migration, campi delle query sempre elencati.
- **Configurazione**: senza la variabile di un servizio opzionale l'app parte e quel servizio resta spento. I segreti salvati nel database sono cifrati. La readiness controlla ciò senza cui il servizio non lavora, come il database, non un servizio esterno.
- **Audit log** degli eventi di sicurezza; non fa mai fallire la richiesta.
- **Test** end-to-end su un database vero; nessuna mail parte davvero; un test con il servizio esterno che non risponde.
- **Spec OpenAPI**: scritta a mano, cambia nella stessa modifica dell'API.
- Un fix di sicurezza o di correttezza trovato in un progetto derivato si segnala, così si porta nello starter e nei gemelli.

## dido-planning: lavori grandi

- Un lavoro piccolo si fa e basta. Uno di più passi ha un piano in `docs/plans/`, che chi lavora con te approva. Un prodotto nuovo ha anche `docs/PROJECT_CHARTER.md`, con requisiti, invarianti e milestone.
- Prima del piano si chiede solo ciò che cambia il risultato, in un messaggio, con una proposta per domanda.
- Chi lavora con te decide il prodotto e il design; l'agente le scelte tecniche, scritte nel piano.
- Il design viene prima del codice: un'interfaccia nuova si approva in `docs/design/`.
- Passi piccoli, ognuno verificato; un commit per passo (`M2 step 4: …`) se chi lavora con te ha chiesto i commit.
- Niente si perde: quello che emerge entra nel piano con la data (un passo nuovo, "Cosa non si fa", "Domande aperte"), mai solo in chat.
- "Dove siamo", in fondo al piano, è la memoria tra una sessione e l'altra.
- Le decisioni tecniche vanno in `docs/decisions/`, il report di chiusura in `docs/reports/`.
- Alla chiusura: ripasso del piano voce per voce, revisione dell'agente `revisore` sul diff dall'ultima revisione, report. La milestone la chiude chi lavora con te.
- Uno step che prende una persona diversa dal solito lo dice nel suo testo: "Chi: <nome>".
- Se il progetto ha dido-board, la board del progetto (GitHub Project o Infinity) segue il piano: una card per step e una per domanda aperta.
- Il messaggio finale di una sessione sul piano, anche senza codice (approvazione, ripresa), ha le parti del report di dido-code-style.

## dido-understand: capire il lavoro, obiettivo e fine

- Un compito di più passi parte dall'obiettivo, in due o tre righe nel primo messaggio: cosa sarà vero alla fine, con quale prova, cosa resta fuori. Con un piano è il suo "Si chiude quando".
- Analisi, architettura, implementazione, debugging e analisi di prodotto hanno ognuna il suo criterio di fine. Il criterio è quello scritto, né più severo né più largo; quando è vero, una verifica, il report e ci si ferma.
- Ciò che è fatto non si rifà: verifiche, ricerche e decisioni si riaprono solo con un elemento nuovo. Controllarlo costa poco: git log, le misure, il codice che realizza la decisione.
- Dopo un tentativo che lascia l'errore identico, prima i fatti e poi un'altra modifica. Dopo tre tentativi falliti ci si ferma, ma non prima, se resta un'ipotesi che si prova con poco.
- Si chiede solo per il prodotto, per ciò che non si annulla e per le scelte che, sbagliate, butterebbero il lavoro. Ciò che le regole del progetto affidano all'agente si fa.
- I problemi gravi visti si segnalano sempre, anche una transazione o una connessione tenuta aperta mentre si aspetta un servizio esterno. Il perimetro è ciò che serve al risultato e il file o il componente toccato: il resto del repo va in una riga tra le cose aperte, senza farlo né proporlo.
- Il report di un'analisi: la risposta, una riga per prova, cosa cambierebbe la risposta, le cose aperte, senza come correggerle.

## dido-release: chiudere un lavoro

Si lancia a mano con `/dido-release`.

1. Perimetro: resta solo ciò che serve alla richiesta; le modifiche di altri non entrano nel commit.
2. Revisione dell'agente `revisore`, che non ha scritto il codice e riceve solo la richiesta, i criteri e la base del confronto.
3. Lint e test dei file toccati, mentre il revisore lavora.
4. Correzione dei problemi Alti e Medi, ognuno con il suo test. Dopo una correzione Alta, un secondo giro di revisione.
5. Prove in proporzione: se il lavoro tocca codice condiviso o chiude una milestone, suite completa con le prove end-to-end sulla build, e build, una volta; altrimenti le prove del passo 3 e la build.
6. Commit dei soli file del lavoro. Con dido-board, gli step del commit passano in Done; quello che aspetta il push, dopo il push.
7. Push e deploy solo con l'ok di chi lavora con te. Il lavoro è chiuso quando la CI è verde e ciò che è cambiato è provato sull'ambiente.
8. Report: cosa è cambiato, cosa è stato verificato e cosa no, cosa ha trovato la revisione, le scelte fatte senza chiedere, cosa resta aperto. Con un piano, anche "Dove siamo".

## dido-board: la board del piano

- Sulla board del progetto, una card per step del piano: un titolo da persona, cosa fa lo step in una o due frasi, i repo che tocca, il link al piano e nell'ultima riga lo step ("Step 3 del piano M5"). Le cose da fare dello step, spuntate come dice il piano, vanno nel campo checklist della cartella su Infinity e in fondo al testo, con le caselle, su GitHub. Ogni domanda aperta ha la sua card, in Backlog finché non ha risposta, poi in Done.
- La card segue il lavoro: Ready quando lo step è deciso (piano approvato, nessuna domanda aperta, nessun ok che manca), Backlog finché aspetta una risposta, In progress quando parte, In review quando è fatto e verificato, Done quando entra in un commit e non aspetta altro (il rilascio, dopo il push). Così la board dice cosa è deciso e cosa no.
- Ogni card ha chi la prende (quello di `board.json` o quello che lo step dice con "Chi:"), il tipo (Bug, Feature, Task; Domanda per le domande), la priorità e la milestone, che è il piano. La priorità distingue anche in un piano in fila: Alta per il primo step quando gli altri usano il suo risultato, per ciò che blocca un'altra persona o ha una scadenza, Normale per ciò che è facoltativo o da fare più avanti, Media il resto.
- Su GitHub ogni card è una issue del repo nel Project: assegnatario, tipo della issue, milestone del repo, e Priorità, Reparto e Referente come campi del Project. In Done la issue si chiude; uno step che esce dal piano la chiude come non pianificata. Quando chi lavora con te chiude la milestone, la skill chiude anche quella del repo.
- Il piano resta la fonte: dove la board non coincide, vale il piano.
- La board si legge solo con lo script, che dà le card come le vuole per scriverle. Una card che c'è già cambia solo in quello che si manda: per spuntare le cose da fare e portarla in Done bastano quelle e lo stato, e titolo e testo restano.
- Non ferma mai il lavoro: senza una board collegata non fa niente, e se la board non risponde lo dice in una riga del report. Una card che la board rifiuta non ferma le altre: si rimanda una volta, poi va nel report.
- Ogni cambio della board è detto in chat, con la risposta dello script, che nel report fa da prova.
- Di base la board è il GitHub Project collegato al repo: serve gh con lo scope project (`gh auth refresh -s project`) e il repo collegato al Project (scheda Projects del repo, "Link a project"). Chi prende le card, il referente e il reparto si scrivono in `docs/plans/board.json`; i campi Reparto e Referente si aggiungono una volta al Project, a mano. La priorità va nel campo Priority che GitHub crea di base (P0, P1, P2) o in uno che si chiama Priorità, anche senza `board.json`.
- Una board di Infinity si scrive in `docs/plans/board.json`: l'URL, la colonna di ogni stato, chi prende le card, il referente, il reparto e, se la cartella li ha, gli attributi del tipo e della milestone; la priorità di ogni card la dà l'agente. Il token è `INFINITY_TOKEN`, nei file env del progetto.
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

Danno conoscenza, ma dove dicono altro valgono le skill `dido-*` e `docs/conventions.md` del progetto. Le eccezioni generali sono nei file `riferimento/skill-di-terzi.md` delle skill. Le più frequenti:

- il codice d'esempio di una skill si riscrive nei file, nei nomi e negli strumenti del progetto;
- niente brainstorming o piani obbligatori: il processo lo danno dido-planning e dido-code-style;
- con un design di riferimento, il design è il brief: niente direzioni, sezioni o animazioni che non chiede;
- skill e plugin si installano con gli script del repo, mai globali;
- nessun file di contesto di uno strumento (DESIGN.md, brief) entra in git.
