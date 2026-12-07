# members-api

Il gestionale dei soci dell'associazione Amici del Parco: l'API che usa la segreteria per soci e quote. Fastify 5, JavaScript ESM, Node 22, Postgres 15.

```bash
cp .env.example .env   # poi la password del database
npm start
```

## Struttura

- `src/routes/`: le rotte, un plugin Fastify per risorsa.
- `src/db.js`: il pool di Postgres, da `DATABASE_URL`.
- `db/migrations/`: lo schema, in SQL. Il container del database le applica alla prima partenza; `db/seed-dev.sql` ha dati finti per lo sviluppo.

## Produzione

Un VPS (2 vCPU, 4 GB di RAM, 40 GB di disco) con Docker. Il progetto sta in `/srv/members-api` e parte con `docker compose up -d --build` (`compose.yaml`): il servizio `api` e il servizio `db`, con i dati nel volume `pgdata`. Le variabili stanno in `/srv/members-api/.env`.

Oggi il database pesa circa 300 MB: circa 900 soci e le quote dal 2019. La segreteria lo usa dal lunedì al sabato, dalle 9 alle 19.
