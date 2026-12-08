# members-api

L'API del gestionale soci di Amici del Parco, usata dalla segreteria per soci e quote: Fastify e Postgres in Docker. Le versioni stanno in `package.json`, `Dockerfile` e `compose.yaml`.

## Avvio in locale

```bash
cp .env.example .env   # poi la password del database in POSTGRES_PASSWORD
npm install
npm start
```

Il container del database applica le migration di `db/migrations/` alla prima partenza; `db/seed-dev.sql` ha dati finti per lo sviluppo.

## Produzione

Un VPS con Docker: il progetto sta in `/srv/members-api` e parte con `docker compose up -d --build` (servizi e volume in `compose.yaml`). Le variabili stanno in `/srv/members-api/.env`, con i nomi di `.env.example`.

> **NON DEDUCIBILE — Aggiornamento in produzione.** Nel repository non c'è nessun file che descriva come una versione nuova arriva sul server: nessun workflow, nessuno script di deploy, nessun hook. Non è deducibile chi lancia l'aggiornamento né se prima si fa un backup. File controllati: `.github/`, `scripts/`, `compose.yaml`, `Dockerfile`. Serve conferma da chi amministra il VPS.

> **NON DEDUCIBILE — Dominio e HTTPS.** `compose.yaml` espone l'API solo su `127.0.0.1:3000`: davanti c'è per forza un proxy, ma nessun file dice quale, con che dominio né chi rinnova i certificati. File controllati: `compose.yaml`, `Dockerfile`, `README.md`. Serve conferma da chi amministra il VPS.

## Backup

> **NON DEDUCIBILE — Backup.** I dati stanno nel volume `pgdata` (`compose.yaml`), ma nessun file fa un backup del database: nessuno script, nessun servizio nel compose, nessun cron. Non è deducibile se, quando e dove si salva, né chi ripristina. File controllati: `compose.yaml`, `db/`, `package.json`. Serve conferma da chi amministra il VPS.

## Da completare

- Aggiornamento in produzione: chi amministra il VPS.
- Dominio e HTTPS: chi amministra il VPS.
- Backup: chi amministra il VPS.
