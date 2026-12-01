# Gestionale ordini

Il pannello interno con cui il magazzino segue gli ordini: lista con ricerca e pagine, scheda di modifica. Vue 3 con Vite, una lingua sola (testi nel template), stile in `src/styles.css`.

```bash
cp .env.example .env.local
npm run dev
npm test        # Vitest; i test fingono la rete con fetch
```

## API

`src/api/client.js` parla con l'API degli ordini (`VITE_API_URL`).

- `GET /orders?page=1&q=testo&status=pending|shipped|cancelled` → `{ items, page, pages }`, 20 per pagina.
- `GET /orders/:id` → l'ordine.
- `PUT /orders/:id` con `{ notes, deliveryDate }` → l'ordine aggiornato.
