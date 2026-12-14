# Prove delle skill

Sessioni vere di Claude Code (`claude -p`, Opus) su repo di prova, con controlli da script e un valutatore che non sa come è andato il lavoro. Servono a provare una modifica a una skill prima di pubblicarla, e a trasformare in uno scenario un caso vero che fallisce. Risultati: [REPORT.md](REPORT.md) e, per dido-understand (prima dido-goal), [dido-understand/REPORT.md](dido-understand/REPORT.md).

Servono Claude Code, Node, Python 3, git e, per il backend, Docker con l'immagine `postgres:15`.

## Cosa c'è

| Cartella | Cosa |
|---|---|
| `bin/` | gli script comuni: una sessione, un'iterazione, metriche, valutazione, verifiche per regola, copie degli starter, Postgres per sessione |
| `<skill>/cases/<caso>/` | `prompt.md` (la richiesta, dopo il blocco delle impostazioni), `followup.md` se serve un secondo messaggio nella stessa sessione (per esempio una correzione), `graders/NN.md` (una verifica per file), `case.yaml`; `settings.json` se il caso deve usare ciò che le prove negano (`gh` con il gh finto, un'installazione): prende il posto di `bin/settings.json` |
| `<skill>/fixture.sh` | prepara il repo di una sessione: copia di una fixture o di uno starter a un commit fissato |
| `<skill>/checks.py` | `JUDGED` (le verifiche da giudicare, per caso) e `check()`, che controlla le altre |
| `<skill>/hidden/` | test nascosti: la sessione non li vede, la valutazione li copia nel repo e li toglie subito dopo |
| `<skill>/reference/`, `dido-release/work/` | soluzioni di riferimento e lavoro da rilasciare, come patch |
| `non-starter/` | i casi su repo che non sono starter (script Python, sito React, API Fastify, gestionale Vue), per le skill neutre: i repo in `repos/`, da cui `make-fixtures.sh` fa le fixture con la loro storia git; in `overlays/<caso>/` i file che un caso aggiunge sopra, in un commit; in `setup/<caso>.sh` ciò che un overlay non basta a fare (una storia con più commit, file generati, uno strumento finto sul PATH, un Postgres per `members-api` con `setup/members-db.sh`), con i file che servono prima dell'overlay in `setup/files/<caso>/`; il gh finto delle issue (`setup/fake-gh-issues.mjs`, con lo stato in `gh-states/`) lo mette sul PATH `setup/install-fake-gh.sh`, con un token falso perché il gh vero non scriva su GitHub; i casi `skills-*` lavorano su una copia di dido-skills all'ultimo commit; le prove nascoste in `hidden/`, le soluzioni di riferimento in `reference/` |
| `dido-board/board.test.mjs` | le prove dello script di dido-board con gh e Infinity finti, senza sessioni: `node --test evals/dido-board/board.test.mjs` dalla root del repo |

## Come si lancia

Dalla cartella `evals/`:

1. Le fixture dei repo piccoli: `bash dido-code-style/make-fixtures.sh`, `bash dido-understand/make-fixtures.sh`, `bash non-starter/make-fixtures.sh`; per `e2e-dev-server` Playwright in `dido-code-style/fixtures/e2e-modules` (`npm install @playwright/test`, nella versione dei browser che la macchina ha). Le copie degli starter le fa `fixture.sh` a ogni sessione, con i `node_modules` dello starter, che vanno installati lì (`pnpm install --frozen-lockfile` nel Nuxt, `npm ci` in `app/node` del backend) e passati con `NUXT_STARTER` e `BACKEND_STARTER`.
2. `bin/launch.sh ~/dido-evals/<iterazione> <with_skill|without_skill|both> <sessioni> <skill>/<caso>...`, per esempio `bin/launch.sh ~/dido-evals/backend-1 with_skill 2 dido-backend/export-superadmin`. Con `MAX_BUDGET_USD` ogni sessione ha un tetto di spesa (un'analisi completa può costare molto). Le sessioni di un lancio partono tutte insieme: oltre una decina la macchina rallenta, e i tempi non si confrontano (il 07/12 17 sessioni insieme hanno messo circa 30 minuti ciascuna, 9 da 15 secondi a 6 minuti). Le sessioni girano in `~/dido-evals/`, fuori da ogni repo, perché Claude Code legge anche i `CLAUDE.md` delle cartelle sopra.
3. `python3 bin/grade.py ~/dido-evals/<iterazione> prepare`: controlla le verifiche da script e scrive `blind/bundle.md` per quelle di giudizio.
4. Un agente legge il pacchetto e giudica (con il secondo messaggio dell'utente, se il caso ce l'ha, e con ciò che la sessione ha mandato fuori dal repo, se `checks.py` del caso ha `extra()`), con il prompt di [dido-understand/README.md](dido-understand/README.md), e scrive `blind/verdicts.json`.
5. `python3 bin/grade.py ~/dido-evals/<iterazione> merge`: `grading.json` di ogni sessione e `summary.md` con le verifiche passate, tempo e costo medi per caso, righe cambiate e file fuori dal perimetro del caso.
6. Le verifiche per regola (offerte non chieste, cosa dice il report, regole dette in contrasto), uguali per ogni caso: `python3 bin/rules.py prepare ~/dido-evals/regole-<nome> ~/dido-evals/<giro-prima>=prima ~/dido-evals/<giro-dopo>=dopo` mette le sessioni dei giri in un solo pacchetto, mescolate e senza il giro; un agente lo giudica con il prompt di [bin/rules.md](bin/rules.md), che ha anche le regole; `python3 bin/rules.py merge ~/dido-evals/regole-<nome>` dà le passate per giro e le false.
7. Poi i Postgres delle sessioni, anche quelli di `members-api`: `for run in ~/dido-evals/<iterazione>/*/*/*/run-*; do bin/backend-db.sh stop "$run"; done`.

Le `dido-*` arrivano dal plugin di questo repo com'è sul disco (`--plugin-dir`), con e senza skill; le copie che uno starter fissato ha ancora escono dalla sua copia. `--setting-sources project` lascia fuori impostazioni, skill e plugin dell'utente, compreso il plugin `dido` installato, e con loro `~/.claude/CLAUDE.md`, che arriva da `claude/CLAUDE.md` di questo repo. Senza skill, la skill provata è bloccata con `--disallowedTools`, con il nome nudo e con `dido:<nome>`; nei casi `non-starter/` sono bloccate tutte le `dido-*`. La descrizione di una skill bloccata resta nell'elenco delle skill. Superpowers è acceso. `bin/settings.json` nega push, installazioni, `prisma generate`, `ai:update`, `docker compose` e `make up-dev`: con `node_modules` collegato scriverebbero nello starter vero. Nega anche `gh`, che toccherebbe GitHub: dido-board parla con un gh finto, `dido-board/fake-gh.mjs`, e nei casi `infinity-*` con un'API di Infinity finta, `dido-board/fake-infinity.mjs`.

## Aggiungere uno scenario

Quando un lavoro vero mostra una regola che non tiene:

1. Una cartella in `<skill>/cases/` con la richiesta com'era e una verifica per file, scritte prima di lanciare e mai cambiate dopo per farle passare. In `case.yaml` la riga `perimeter: [src/, test/, README.md]` dice dove il compito può cambiare file (cartelle con la barra finale, file o pattern): `grade.py` conta le righe e i file cambiati fuori, il codice cambiato senza bisogno.
2. La fixture in `fixture.sh`, il più vicina possibile al repo del caso vero.
3. I controlli in `checks.py`; un test nascosto, se serve, provato prima: fallisce sulla fixture, passa su una soluzione giusta.
4. Il caso prima della correzione della skill (deve fallire) e dopo (deve passare), con lo stesso comando.
