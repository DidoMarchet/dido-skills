
## Dallo step 5 di skill-neutre

Le regole di questo starter che fino allo step 5 stavano nella skill `dido-backend`.

- Livelli: rotte, controller, service, accesso ai dati. Niente livello repository: il service usa direttamente il client Prisma.
- Le rotte di dominio stanno sotto `API_PREFIX` (`/v1`). Health, readiness e doc restano senza versione. Per una v2 non si cambia il prefisso: si aggiunge un secondo router su un altro prefisso, con varianti solo dei moduli che cambiano.
- Successo: `{ "status": "ok" }`, più `data` quando c'è qualcosa da restituire (le liste paginate anche `pagination`) o `message` per una risposta informativa. Errore: `{ "status": "error", "error": "..." }`, anche per una rotta che non esiste (404 JSON) e per il 429.
- Un progetto derivato può avere un catalogo degli errori, con codici stabili e messaggi in un posto solo: se c'è, si usa il codice del catalogo.
- `authenticate()` rilegge il principal dal database a ogni richiesta: niente cache davanti a quella lettura e niente denylist dei token, che riporterebbero il ritardo.
- La configurazione che cambia a runtime si risolve a ogni uso: database, poi env, poi default, senza cache.
- L'audit non fa mai fallire la richiesta: se l'arricchimento del log fallisce, il campo resta vuoto.
- Con PM2 in cluster più processi scrivono lo stesso file di log: ruota per giorno e non per dimensione, che perde righe.
