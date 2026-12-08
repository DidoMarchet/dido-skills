# Sendora: moduli di iscrizione

Dalla documentazione di Sendora, la parte che ci serve.

Ogni modulo ha un indirizzo pubblico, `https://forms.sendora.example/f/<modulo>`: non serve una chiave, e si può chiamare dal browser.

Per iscrivere un indirizzo: `POST` all'indirizzo del modulo, corpo `application/x-www-form-urlencoded`.

| Campo | |
|---|---|
| `email` | obbligatorio |
| `source` | facoltativo: dove è stato preso l'indirizzo, per esempio `sito` |

Risposte:

- 200 `{ "status": "pending" }`: Sendora manda la mail di conferma; la conferma doppia è sempre attiva.
- 400 `{ "error": "invalid_email" }`
- 429: troppe richieste dallo stesso indirizzo IP, riprovare più tardi.
