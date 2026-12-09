# Piano ci-starter: la CI degli starter, in un posto solo e lanciabile in locale

> Stato: **bozza, da approvare**.
> Riguarda `starterkit-backend-platform-coolify`, `starter-kit-nuxt-webapp` e `starterkit-backend-admin`. Lo stato sta in "Dove siamo", in fondo a questo piano.
> Fonte: "How AI is changing CI/CD" (Refactoring, Luca Rossi, dicembre 2026), confrontato con skill e starter il 09/12/2026. Le skill restano come sono: la CI è configurazione degli starter.

## Cosa si chiede e cosa si fa

| Voce | Cosa si fa |
|---|---|
| Backend: i passi dei test stanno in due posti, la procedura di `AGENTS.md` (righe 49-67) e `.github/workflows/ci.yml` | un comando solo con i passi della CI (doc, schema, lint, migration, test su un Postgres usa e getta), che l'agente lancia in locale sulle modifiche non committate e che la CI usa. `AGENTS.md` rimanda al comando |
| Starter Nuxt (webapp e admin): nessuna CI, `pnpm test` gira solo in locale | una CI a ogni push su `main` e a ogni pull request, se la domanda 1 dice sì |
| Nessuno misura quanto dura la CI | la durata (P50 e P95) va nel report di chiusura, e la soglia che riapre cache e parallelo sta in "Misure" |

**Si chiude quando**: nel backend i passi della CI stanno in un posto solo e lo stesso comando passa in locale e in CI; gli starter Nuxt hanno la CI decisa nella domanda 1, verde; il report ha P50 e P95 della CI di ogni starter.

## Cosa c'è già

- Backend: un job solo, setup una volta, cache di npm legata al lockfile, nessun segreto e nessun deploy in CI. Al 09/12/2026, sulle ultime 30 esecuzioni: P50 88 s, P95 95 s, tutte verdi.
- Starter Nuxt: `lint:check`, `test` e `build`; `scripts/lint-gate.mjs` ferma `build` e `generate` solo con `"lintStrict": true` (oggi `false` in entrambi). La build e il deploy li fa Netlify a ogni push.
- Skill: dido-code-style chiede le prove prima di dire fatto, in proporzione a ciò che cambia; dido-release aspetta la CI dove c'è.

## Step

1. **Backend: comando unico della CI.** I passi di `ci.yml` in un comando, che in locale avvia e poi toglie il Postgres usa e getta e in CI usa il servizio del workflow. `ci.yml` lo lancia, `AGENTS.md` e `docs/conventions.md` rimandano a lui. Prova: in locale su una modifica non committata e in CI, con lo stesso esito; durata della CI non peggiorata.
2. **Webapp: CI**, come dice la risposta alla domanda 1. Prova: CI verde su una pull request di prova.
3. **Admin: CI**, uguale al passo 2. Prova: CI verde su una pull request di prova.
4. **Prove di chiusura**: CI verde nei tre starter; P50 e P95 delle esecuzioni dopo i passi 1-3.
5. **Revisione del codice** indipendente, con le correzioni.
6. **Chiusura**: report e "Dove siamo".

## Casi che i test non coprono

- Docker spento in locale: il comando del passo 1 si ferma con un messaggio che lo dice, senza lanciare i test sul database di sviluppo.
- Porta del Postgres usa e getta già occupata (un'altra sessione, un altro worktree): stesso comportamento, con un messaggio che lo dice.

## Misure

- Base al 09/12/2026: backend P50 88 s, P95 95 s (30 esecuzioni).
- Cache per contenuto, test scelti in base ai file toccati e job in parallelo solo se la CI di uno starter supera i 5 minuti al P95. Sotto, costano più di quanto fanno risparmiare.

## Dipendenze nuove

Nessuna.

## Cosa non si fa

- I progetti nati dagli starter non prendono queste modifiche: `ai:update` porta le skill, non il codice. Chi le vuole in un progetto le copia lì.
- La CI di `app-writing-software` (16-24 minuti, quasi tutti in `scripts/test-modules-off.mjs`, che rifà la suite per ognuno degli 8 moduli a ogni push) si sistema nel suo repo: l'ha decisa la sua roadmap (`docs/ROADMAP.md`, riga 117).
- Deploy in CI: resta a Coolify e a Netlify, solo con l'ok di chi lavora con te.
- Hook di pre-commit: esclusi in `guide-gate-guard.md`.
- Una regola nuova nelle skill sulla durata della CI: si scrive solo se uno scenario con `claude -p` mostra che l'agente aggiunge alla CI un controllo lungo senza dire quanto costa.

## Domande aperte

1. **Gli starter Nuxt hanno una CI, e cosa fa?** Proposta: sì, `lint:check` e `test` a ogni push su `main` e a ogni pull request. La build resta a Netlify, che la fa già a ogni push: rifarla in CI è lo stesso lavoro due volte.

## Dove siamo

- 09/12/2026: piano scritto, da approvare. Nessun commit, nessuna modifica agli starter.
