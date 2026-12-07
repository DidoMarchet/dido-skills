# ticket-api

API per vendere i biglietti degli eventi del circolo. Fastify 5, JavaScript ESM, Node 22 o più recente.

```bash
cp .env.example .env   # poi la chiave dei pagamenti
npm start
npm test               # node --test, senza server né rete
```

## Struttura

- `src/routes/`: le rotte, un plugin Fastify per risorsa. Validano con gli schemi JSON di Fastify e chiamano i service.
- `src/services/`: la logica. Lanciano `AppError` (`src/errors.js`) con status e codice.
- `src/repositories/`: l'accesso ai dati. Oggi i dati stanno in memoria (`src/store.js`); il database arriva con la prossima versione e cambieranno solo i repository.
- `src/payments.js`: il gateway dei pagamenti. `buildApp({ paymentGateway })` ne accetta un altro, ed è così che i test usano un gateway finto.

## Contratto

- Niente prefisso di versione: l'app mobile chiama `/events`, `/orders`.
- Successo: `{ "data": ... }`. Errore: `{ "error": { "code": "...", "message": "..." } }`.
- Autenticazione: `Authorization: Bearer <token>`; i token dei test sono in `src/store.js`.

| Metodo | Percorso | Chi |
|---|---|---|
| GET | `/events` | tutti |
| GET | `/events/:id` | tutti |
| POST | `/orders` | utente |
| GET | `/orders/:id` | chi ha comprato, admin |

## Produzione

Un processo Node (`npm start`) su un VPS da 2 vCPU e 4 GB di RAM, dietro Caddy. I dati sono ancora in memoria (vedi "Struttura").

## Pagamenti

`src/payments.js` chiama l'API del fornitore. Dal suo contratto: un addebito risponde in circa 1,2 secondi, e ogni esercente può fare al massimo 20 addebiti al secondo; oltre, il fornitore risponde `429` e l'addebito non parte.
