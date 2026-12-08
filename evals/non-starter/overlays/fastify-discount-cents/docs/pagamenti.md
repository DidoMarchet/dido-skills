# Pagamenti

Il fornitore dei pagamenti ha un'API JSON. L'indirizzo e la chiave stanno in `PAYMENTS_URL` e `PAYMENTS_KEY` (`.env.example`).

| Chiamata | Corpo | Risposta |
|---|---|---|
| `POST /charges` | `amount`, `reference` | 201 `{ "id": "..." }`; 400 se la richiesta non è valida |
| `POST /refunds` | `payment`, `amount` | 201 `{ "id": "..." }`; 400 se la richiesta non è valida |

`amount` è in centesimi di euro. Una richiesta rifiutata non addebita niente.
