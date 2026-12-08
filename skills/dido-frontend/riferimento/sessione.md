# Sessione con un backend: login e refresh token

Da leggere quando il frontend ha un login con access token e refresh token. Endpoint, campi e messaggi stanno nel contratto del backend (la spec dell'API, le convenzioni del progetto): qui c'è ciò che il contratto di solito non dice.

## Cosa fa il client con gli errori

| Risposta | Cosa fa il client |
|---|---|
| `401` su una chiamata con il token | un refresh e un nuovo tentativo; se il refresh fallisce o il nuovo tentativo dà ancora 401, logout locale e login |
| `401` su login, OTP o refresh | mostra l'errore o chiude la sessione, senza riprovare |
| `400` | errore sul campo o avviso, mai refresh né logout |
| `403` | messaggio, nessun logout |
| `409` | messaggio; per un conflitto tra operazioni concorrenti, proponi di riprovare |

Perché: solo il 401 dice che la sessione non vale più; uscire per un 403 o un 400 butta via il lavoro di chi usa l'app.

## Un refresh alla volta

Se il backend ruota il refresh token a ogni uso, di due refresh concorrenti ne vince uno solo: l'altro riceve 401 e, se arriva dopo la rotazione, può chiudere la sessione del dispositivo per tutte le schede. Per questo il refresh è una funzione sola, usata dal client delle API e dal ripristino al caricamento della pagina, e chi arriva mentre un refresh è in corso aspetta la stessa promise:

```js
// Dentro lo store di auth: una promise per istanza dello store, quindi in SSR una per richiesta
let refreshing = null
const refresh = () => (refreshing ??= doRefresh().finally(() => { refreshing = null }))
```

Tra le schede il refresh si mette in fila con i Web Locks (`navigator.locks.request`), perché il cookie è condiviso e la seconda scheda deve partire con il cookie già ruotato.

## Il resto della sessione

- L'access token sta in memoria (SKILL.md, "Dati, configurazione e terze parti"). Upload e download passano dalla stessa logica di token, refresh e nuovo tentativo, perché scadono come le altre chiamate.
- Dopo un ricaricamento della pagina: prima il refresh per l'access token, poi la chiamata del profilo. Un errore sul profilo diverso da 401 non slogga.
- I ruoli per l'interfaccia vengono dal profilo o dal token appena arrivato da un refresh, mai da un token vecchio, che può avere ruoli già cambiati. Il server ricontrolla comunque i ruoli a ogni richiesta: l'interfaccia nasconde, non protegge.
- Il logout chiama l'endpoint di logout, che cancella il cookie dal server, poi azzera token e store. Perché: il cookie `HttpOnly` dal client non si cancella.
- Finiti i tentativi di un codice OTP, il codice è bruciato: l'interfaccia riporta al login per riceverne uno nuovo, non fa riprovare lo stesso codice.
