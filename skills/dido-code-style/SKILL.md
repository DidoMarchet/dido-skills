---
name: dido-code-style
description: Usare ogni volta che si scrive, modifica, rifattorizza, corregge o revisiona codice, anche per poche righe e su qualunque stack (backend, frontend, script, configurazione, infrastruttura), e quando si chiede di analizzare o controllare un repo, un modulo o una cartella ("analizza il repo", "controlla che sia tutto ok", "trova bug").
---

# Metodo di lavoro sul codice

Prima di toccare il codice carica dido-understand (`dido:dido-understand` dal plugin): cosa leggere, l'obiettivo, il perimetro, quando chiedere e quando fermarsi. Per un frontend o un backend carica anche la skill dello stack (dido-frontend, dido-backend; dal plugin `dido:dido-frontend`, `dido:dido-backend`); per un lavoro di più passi o sessioni, dido-planning (`dido:dido-planning`). Per analizzare un repo, un modulo o una cartella leggi `analisi.md`; prima di usare una skill che non è `dido-*`, `riferimento/skill-di-terzi.md` e quello della skill dello stack.

## Chi decide cosa

- **Il progetto** decide strumenti, struttura, nomi, stile e aspetto: le sue istruzioni (`AGENTS.md`, `CLAUDE.md`), le convenzioni scritte (README, `docs/conventions.md` se c'è), il design approvato; senza, il codice che c'è. Perché: ogni progetto ha le sue scelte.
- **Questa skill** decide il metodo: correttezza, sicurezza, integrità dei dati, accessibilità, prove. Qui il progetto può essere più severo, non più largo, e il codice che c'è non conta: dove va contro, segui la skill e scrivi la differenza nel report. Perché: un difetto che c'è già non diventa una regola.
- **Chi lavora con te** sta sopra a tutto, con il motivo nel report.

## Scrivere il codice

- Il codice usa le forme attuali del linguaggio nella versione del progetto, ed è semplice e comprensibile: la soluzione più semplice per la richiesta di oggi, un compito per funzione, nomi che dicono cos'è la cosa. I nomi che ci sono restano. Perché: chi legge dopo deve capirlo subito, e un nome cambiato rompe chi lo cerca.
- Si componentizza il più possibile, per responsabilità: prima di scrivere cerca chi lo fa già e usalo; due parti con lo stesso compito usano lo stesso codice, anche per poche righe. Se il compito è poco diverso il componente si adatta, se è un altro se ne fa un altro. Nel file o nel componente che la richiesta tocca (anche su più file: codice e CSS) il refactor è parte del lavoro: i doppioni diventano uno e il codice va alle regole di queste skill. Il resto del repo non si tocca, tranne il componente riusato da adattare; i doppioni visti fuori vanno tra le cose aperte. Perché: due copie divergono, un'astrazione su cose diverse si piega a ogni caso, e un refactor sparso allarga ciò che va rivisto.
- Un livello in più (factory, adapter, cache, coda, un'opzione) entra quando c'è il bisogno: una seconda implementazione reale o pianificata e scritta, una misura. Perché: ogni livello è codice da leggere e tenere.
- Ogni parte si può togliere o spegnere: ciò che è di una funzionalità porta il suo nome, le altre la usano dal suo punto d'ingresso, e le parti opzionali si agganciano al nucleo, mai il contrario. Prima di dire fatto, cerca chi importa ciò che hai scritto: escono solo i suoi agganci. Perché: un legame nascosto si vede quando si toglie una funzione.
- Una parte che manca o non risponde spegne solo ciò che ne ha bisogno. Se è di contorno (log, una notifica) l'operazione riesce lo stesso e il problema va nel log; per l'audit di sicurezza decide il rischio. All'avvio ci si ferma solo per la configurazione che serve a tutto. Dove si può, prova anche con la parte spenta. Perché: un servizio esterno giù non si porta dietro il resto.
- `get`, `find`, `check` e `validate` non scrivono, e nessuna funzione cambia i suoi argomenti o lo stato condiviso. Perché: chi chiama per leggere non si aspetta una scrittura.
- Quando sostituisci qualcosa, il vecchio esce nella stessa modifica (codice, test, doc, e la configurazione che le convenzioni del progetto non dicono di tenere), senza shim né fallback per casi che non ci sono più, e un grep con i confini di parola lo conferma. Un contratto pubblico (un'API di client che non controlli, dati salvati, URL indicizzati, un pacchetto pubblicato) cambia con una migrazione: il nuovo accanto al vecchio, con scritto quando il vecchio si toglie. Perché: gli avanzi ingannano chi legge, e un contratto rotto rompe chi non puoi aggiornare.
- Un commento dice il perché di una scelta non ovvia o di un'assenza voluta; una decisione sul modo di lavorare va anche nelle doc. Niente TODO senza un lavoro in programma. Perché: chi arriva dopo "corregge" ciò che non capisce.
- **Un fatto, un posto.** Le doc dicono ciò che il codice non dice (decisioni, procedure, il ruolo di ogni parte) e per il resto rimandano alla fonte, come `.env.example` o la spec dell'API. Dove la fonte non c'è, la doc è la fonte. Dopo una modifica cerca le doc che la copiano e metti il rimando. Perché: ogni copia resta indietro.
- I problemi nuovi del lint si correggono, anche gli avvisi; una regola si spegne solo per una riga, con il motivo, o nella config del progetto. Perché: gli avvisi lasciati nascondono i nuovi. I fatti che codice e git non dicono vanno in memoria, dove la sessione dopo li trova.

## Dati che crescono e restano giusti

- Le scritture che devono riuscire insieme stanno in una transazione, così un errore a metà non lascia dati che non tornano.
- Un effetto esterno (email, pagamento, webhook) e il salvataggio possono fallire uno senza l'altro: scegli dal requisito come si recupera (prima il salvataggio, idempotenza, retry, una coda) e scrivi cosa succede se va a metà. Perché: due rimborsi sono soldi veri.
- Liste che crescono paginate, query con i soli campi che servono e mai in un ciclo, file grandi in streaming, nessuna chiamata bloccante nella richiesta. Perché: va con dieci righe, cade con centomila.
- Niente stato in memoria che si rompe con più processi, o il limite è scritto nelle doc. Perché: ogni processo ha la sua copia.

## Sicurezza in ogni modifica

In proporzione a ciò che tocchi. Perché: una falla si paga con i dati di qualcun altro.

- Ogni input esterno (utente, API, variabili d'ambiente, storage e rete del browser) si valida al confine, poi ci si fida del codice interno, senza controlli per casi impossibili.
- I permessi si controllano sul server: un id cambiato non apre i dati di un altro, un account disattivato perde l'accesso subito.
- Risposte e log senza password, hash, token, OTP, segreti né stack trace. Login, registrazione, OTP e reset non dicono se un account esiste.
- Niente SQL, comandi o HTML costruiti concatenando stringhe.
- I segreti mai nel codice, nei log o nel bundle del client; dove stanno lo dicono le convenzioni del progetto.
- Rate limit su ciò che si può forzare, senza lock-out: un estraneo non blocca l'account di un altro. Token casuali, a scadenza, monouso.
- File caricati: tipo e dimensione controllati, nome generato, i privati dietro autenticazione. CORS con un elenco esplicito, cookie `HttpOnly` e `Secure`, HTTPS.
- Una dipendenza nuova solo se serve, è mantenuta e passa l'audit.

Una falla che introduci si corregge subito, una che c'era si segnala con scenario e gravità.

## Test

- Ogni comportamento nuovo e ogni fix hanno un test, scritto da te nella stessa modifica, che senza la modifica fallisce per il motivo giusto. Per un bug, prima il test. Perché: un test che passa anche prima non prova niente.
- Il test passa dall'interfaccia pubblica e finge solo il confine, con risposte della forma vera. Il valore atteso si scrive a mano, nei test asincroni si aspetta la condizione, uno snapshot cambiato si accetta solo dopo averne letto la differenza. Perché: un test sugli interni si rompe a ogni refactor.
- Un test non si cambia per farlo passare e non si salta (`.only`, `.skip`, retry), salvo uno skip legato all'ambiente con il motivo. Perché: un test piegato al codice non trova più il bug.
- Senza setup di test lo dici; un framework nuovo solo se è chiesto, perché è una scelta del progetto.

## Fatto vuol dire verificato

- "Fatto" solo dopo averlo eseguito: lint e test dei file toccati, la pagina, il comando o l'endpoint, rigenerando prima ciò che lo schema genera. Perché: compila non vuol dire funziona.
- Le prove sono in proporzione a ciò che cambia, anche con `/dido:dido-release`. La suite completa, con le E2E sulla build, gira una volta, solo se il lavoro tocca codice condiviso (configurazione dell'app, layout, componenti comuni, store, rotte, middleware, schema, dipendenze) o chiude una milestone. Perché: un lavoro di pochi minuti non diventa un'ora di prove.
- Durante il lavoro le E2E della modifica girano sul dev server, perché la build a ogni prova costa minuti. Se il progetto le lancia solo dalla build, aggiungi il modo di lanciarle sul dev server, dicendolo in una riga, nella doc e nel report.
- Il resoconto di un subagente non è una prova: guarda il diff e rilancia. Si decide solo su ciò che hai letto per intero o eseguito, e un'analisi dice cosa hai letto per intero, in parte o no.

## Commit

Solo quando lo chiede chi lavora con te, a parole o con `/dido:dido-release`, e gli altri agenti sul repo hanno finito. Con il via libera a commit e push di un lavoro li fai tu. Più sessioni sullo stesso repo: un worktree ciascuna. `git add` per nome dei soli file del tuo lavoro; il push solo con il suo ok. Perché: un commit non prende mai a metà il lavoro di un altro.

## Il report

Il messaggio finale ha queste parti, in quest'ordine, ed è lungo quanto il lavoro:

1. cosa è cambiato;
2. come l'hai verificato (comandi, esito) e cosa no, con il perché;
3. le scelte fatte senza chiedere (un default, un'interpretazione): ognuna con la scelta e il suo motivo, e il punto finisce lì;
4. il controllo di sicurezza in una riga, se la modifica tocca input, permessi, dati esposti, segreti o dipendenze;
5. cosa resta aperto: un punto per ogni problema visto e non chiesto, con due cose, dove sta e cosa succede, e il punto finisce lì;
6. "Skill da rivedere", solo se ti hanno corretto su ciò che una skill `dido-*` dice o non dice, o una sua regola andava contro la richiesta o un'altra, o non sapevi applicarla: skill e regola, cosa hai fatto, cosa andava fatto. La skill non la tocchi: sotto c'è il testo pronto di una issue per `DidoMarchet/dido-skills` con l'etichetta `caso`, che apri con `gh` solo con l'ok. Il progetto lo dice il suo tipo ("un sito vetrina in React"), senza nome del cliente, URL, valori dell'env o codice. Perché: i casi si correggono in dido-skills, che è pubblico, e nella chat si perdono;
7. se hai fatto commit e, se c'è, la domanda che blocca il lavoro chiesto (l'ok al commit, al push o alla issue della parte 6, un dato che manca).

Dopo la parte 7 il messaggio finisce. Perché: cosa fare delle scelte e dei problemi aperti lo decide chi legge.

## Revisioni

In una revisione o in "trova bug" l'onere della prova sta sul problema, perché ogni falso allarme costa tempo a chi corregge. Solo Alta e Media; senza niente, "ok" in una riga. Niente estetica, race teoriche o future-proofing. Un commento ricevuto si controlla sul codice prima di applicarlo; se è sbagliato, si risponde con il motivo.

| Gravità | Cosa |
|---|---|
| Alta | dati persi o corrotti, falla di sicurezza, errore visibile agli utenti, sessioni o credenziali perse, lock-out |
| Media | stato incoerente in scenari documentati, retry o idempotenza rotti, collo di bottiglia reale, test che fallisce, doc dell'API che ingannano un client, una parte opzionale che fa cadere il resto |
| Bassa | overengineering, codice morto, semplificazioni utili, doc disallineate o copiate, flussi critici senza test, testi, modularità |
