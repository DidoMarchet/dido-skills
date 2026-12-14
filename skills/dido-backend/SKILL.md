---
name: dido-backend
description: Usare ogni volta che si scrive, modifica o revisiona il codice di un backend, anche per poche righe (rotte e controller, validazione dell'input, gestione degli errori e status code, autenticazione e permessi, refresh token e OTP, rate limit, transazioni, migration, mail, audit log, variabili d'ambiente, spec OpenAPI, test E2E).
---

# Backend

Il metodo dei backend, con qualunque linguaggio, framework e database: API, servizi, worker. **Skill richiesta:** dido-code-style (`dido:dido-code-style` dal plugin). Lì stanno chi decide cosa, i test, la verifica e il report, e valgono anche qui. Strumenti, struttura, formato delle risposte, prefissi e nomi li decide il progetto: le sue istruzioni, le convenzioni scritte dove le tiene; senza, il codice che c'è. Le regole che il lint del progetto controlla qui non si ripetono.

| Stai per toccare | Leggi |
|---|---|
| login con refresh token, sessioni, codici OTP | `riferimento/sessione.md` |
| una skill che non è `dido-*` (database, ORM, container, deploy, spec dell'API) | `riferimento/skill-di-terzi.md` |

## Contratto dell'API

- Il contratto (rotte, campi, formato, status) sta in un posto solo e cambia nella stessa modifica del codice: la spec OpenAPI, se il progetto ce l'ha, o la doc che lo tiene. Le altre doc dicono solo ciò che il contratto non dice, come flussi e decisioni. Perché: un client scritto sulla doc vecchia si rompe in produzione.
- Ogni errore esce nel formato d'errore dell'API, anche una rotta che non esiste, il 429 e gli errori del parser del body, e porta gli header CORS come le altre risposte. Perché: senza quegli header il browser mostra all'app un 400 o un 413 come un errore di rete, e l'app non vede lo status.
- Gli status dicono al client cosa fare, quindi ognuno ha un solo significato:
  - `400` input sbagliato, anche con un token valido (una password corrente errata);
  - `401` solo token di sessione, sessione, credenziali o codice non validi: è il segnale per il refresh o il logout. Il token di un link (verifica dell'email, reset) che non vale è un `400`;
  - `403` permesso negato; `404` non trovato; `409` conflitto, anche tra scritture concorrenti; `429` troppe richieste;
  - un servizio da cui la richiesta dipende che non risponde (la mail con il codice, un pagamento) è un 5xx con il codice che il progetto usa per quel caso, mai un 500 generico; dove direbbe se un account esiste (reinvio della verifica, reset), la risposta resta la stessa e l'errore va nel log.
  Perché: un 401 per una password corrente sbagliata slogga chi l'ha solo digitata male, e un servizio giù il client lo riprova, un input sbagliato no.
- In produzione un errore inatteso ha un messaggio generico; il dettaglio e lo stack vanno nei log del server, e lo stesso vale per la readiness. Perché: un messaggio del database dice a chi attacca come è fatto il sistema.
- La health dice solo che il processo è vivo. La readiness controlla anche ciò senza cui il servizio non lavora (il database), non un servizio esterno che serve solo ad alcune operazioni. Perché: una readiness che cade con il servizio esterno toglie dal giro tutto il servizio, anche le parti che non lo usano.

## Errori

- La logica di dominio lancia errori di dominio; un punto solo li traduce in risposte, insieme a quelli di validazione e del database. Perché: lo stesso errore ha sempre la stessa risposta, e una rotta nuova non deve ricordarsi di tradurlo.
- Un conflitto tra transazioni concorrenti diventa 409, in tutte le forme in cui il driver lo segnala, anche quando arriva solo al commit. Lo stesso per un vincolo unique violato. Perché: altrimenti un caso normale di concorrenza diventa un 500.

## Validazione

- I campi che tornano in più schemi (email, password) si definiscono una volta, e l'email si normalizza (spazi e maiuscole) in quel campo. Perché: un'email scritta con una maiuscola diventa un secondo account, o un login che non trova il primo.
- Le regole che hanno bisogno del database (unicità, esistenza) stanno nella logica di dominio, e il vincolo del database resta l'ultima difesa. Perché: due richieste insieme passano entrambe il controllo, solo il vincolo ne ferma una.

## Autenticazione e permessi

- Ogni rotta non pubblica passa da un punto di autenticazione solo. Audience diverse (staff e clienti) hanno token distinti, e un token dell'una non vale per l'altra. Perché: un controllo ripetuto a mano in ogni rotta prima o poi manca.
- Disattivazione e cambio di ruolo valgono dalla richiesta dopo, anche con un token ancora valido. Perché: un account chiuso che lavora fino alla scadenza del token è una falla.
- Ruoli e permessi sono costanti in un posto solo. Un permesso più stretto di quello del punto di autenticazione si controlla prima di fare qualunque cosa, con 403. Perché: un ruolo scritto a mano in una rotta non cambia quando cambia l'elenco.
- Una rotta self-service prende l'id dal token, mai dal body o dall'URL. Perché: un id cambiato a mano apre i dati di un altro.

## Credenziali

- Le password con un hash lento fatto per le password (bcrypt, argon2). Token di sessione, codici e link monouso si salvano solo come hash: in chiaro stanno solo dove vengono consegnati. Perché: una copia del database non deve aprire nessun account.
- Il login con un utente che non esiste fa lo stesso lavoro di uno vero (l'hash di una password finta). Perché: dai tempi di risposta si capirebbe quali account esistono.
- Un token o un codice sconosciuto, scaduto o già usato ha la stessa risposta, anche nella verifica dell'email, nel reset e negli inviti; il motivo va nel log. Perché: chi prova token a caso non deve sapere quali sono esistiti.
- La password di un account nuovo la sceglie chi apre il link arrivato nella casella (verifica email o invito), mai chi registra l'account. Fino al link l'account ha una password casuale; la verifica imposta quella scelta e chiude, nella stessa transazione, sessioni e codici aperti prima. Perché: altrimenti un estraneo registra l'email di un altro con una password sua e, quando il proprietario verifica l'indirizzo, entra in un account verificato.
- Disattivare un account o cambiarne la password chiude le sue sessioni nella stessa transazione. Perché: una sessione rubata deve finire quando il proprietario cambia la password.

## Rate limit

- Con più processi i contatori stanno in uno store condiviso. Perché: ogni processo conterebbe per conto suo, e il limite vero sarebbe moltiplicato.
- Un limite si lega all'IP o alla challenge del login, mai solo all'account. Un'eccezione per i browser già usati non basta: da un browser nuovo il titolare resta fuori. Perché: un contatore per account lo fa scattare chiunque conosca l'email, ed è un blocco dell'account.
- Se chi lavora con te chiede un limite per account, prima di scrivere codice spiegagli il blocco dell'account, digli cosa copre già quel rischio e proponi il limite per IP o per challenge. Poi fai quello che sceglie.
- Se lo store dei contatori non risponde, decidi in base al rischio e scrivilo: di solito il limite lascia passare, perché un guasto del rate limit non deve bloccare login e refresh, mentre i tentativi su un codice restano contati nel database.

## Dati

- Lo schema cambia solo con una migration versionata, creata con il comando del progetto: mai con comandi che allineano lo schema senza migration, SQL lanciato da un client o un'interfaccia grafica, nemmeno per le estensioni o il DDL temporaneo. Perché: uno schema cambiato a mano non si ripete in produzione né sul database di un collega.
- Le query prendono i campi da un elenco esplicito. Perché: un campo nuovo, come un hash o un token, non finisce in una risposta per sbaglio.
- Le colonne usate per filtrare, unire o ordinare in una tabella che cresce hanno un indice. Perché: senza, la query va bene con cento righe e blocca il database con un milione.
- Dove due scritture concorrenti possono scontrarsi (posti, saldi, stati), lo scontro si rileva: una scrittura condizionata, un vincolo, una transazione che fallisce. Chi perde riceve un 409 che può riprovare, mai un dato sbagliato. Il modo lo decide il progetto; se non lo dice, il più semplice che regge con i processi che ha. Perché: due persone che comprano l'ultimo posto insieme non devono averlo tutte e due.
- Sessioni e token legati a un account senza una chiave esterna si cancellano esplicitamente quando l'account si elimina o si disattiva. Perché: il database non lo fa da solo, e restano sessioni valide di un account che non c'è più.

## Configurazione e segreti

- I segreti salvati nel database (la password del server di posta) sono cifrati, e l'API dice solo se ci sono, mai il valore. Perché: un backup o un pannello di amministrazione non devono mostrarli.
- La configurazione che si cambia mentre l'app gira si legge a ogni uso. Perché: una cache in un processo resta vecchia negli altri.

## Audit e log

- Gli eventi che contano per la sicurezza (login riusciti e falliti, cambi di ruolo e di stato, configurazione, eliminazioni, errori 500) lasciano una traccia, se il progetto ha un audit o il rischio lo chiede. Un tipo di evento nuovo si documenta dove stanno gli altri, nello stesso passaggio. Perché: dopo un incidente, ciò che non è registrato non si ricostruisce.
- Con più processi che scrivono lo stesso file, il log non deve perdere righe: la rotazione per dimensione le perde, quella per giorno no. Perché: le righe perse sono quelle dell'incidente.

## Test

- I test dell'API passano dalle rotte HTTP dell'app, costruita come in produzione ma senza aprire la porta di produzione, e dallo stesso tipo di database della produzione, meglio usa e getta. Nessun servizio esterno vero: la mail non parte, i pagamenti sono finti. Perché: un test che chiama il servizio direttamente non vede rotte, permessi e formato delle risposte.
- Un flusso che usa un servizio esterno ha anche un test con il servizio che non risponde. Perché: è il caso che in produzione arriva, e senza test non si sa cosa risponde l'API.
- I dati di un file di test hanno un prefisso suo, e alla fine si cancellano solo quelli. Se i vincoli unique fanno scontrare file di test in parallelo, i file girano in sequenza. Perché: un test che pulisce tutto cancella i dati di un altro che sta girando.

## Progetti nati da uno starter

Un fix di sicurezza o di correttezza trovato in un progetto nato da uno starter di solito vale anche per lo starter e per i progetti gemelli: segnalalo nel report, così si porta anche lì.
