# Report skill-neutre: skill dido-* valide per ogni tipo di progetto

> Stato al 15/12/2026: **chiusa da Dido il 15/12/2026**. Piano: [skill-neutre](../plans/skill-neutre.md). Gli esiti delle prove, giro per giro: [evals/REPORT.md](../../evals/REPORT.md).

## In breve

| Voce | Esito |
|---|---|
| Skill neutre e solide, riusabili su progetti diversi | Fatto. Le regole di uno stack o di uno starter sono uscite dalle skill (step 3-5); quelle che servono sono nelle convenzioni degli starter (step 7). Gli 8 casi su repo che non sono starter passano 45 su 45 (step 8). |
| Niente eccezioni né parti da ignorare | Fatto. Nessuna sessione dice di dover fare un'eccezione o di ignorare una regola: R5 25 su 25 dopo il ricontrollo (step 8). |
| Un percorso completo, dalla progettazione alla manutenzione | Fatto per la parte che gli scenari chiedono: entra `dido-operations`, per incidenti e avvisi (step 6b). Le altre fasi gli scenari le mostrano fatte bene senza regola: sono in "Cosa non si fa" del piano, e rientrano con un caso vero. |
| Non perdere ciò che c'è | Fatto. Ogni riga dell'inventario (516, step 1) ha una destinazione. La revisione dello step 9 ha cercato le regole perse: quella che uno scenario mostrava saltata è tornata (RP4, in dido-backend). |
| Skill semplici e pulite | Fatto. Ogni regola dice il suo perché; dido-code-style 1.999 parole, dido-frontend 1.816, dido-backend 1.794 (`wc -w`); il resto sta in riferimenti letti solo quando servono. |
| Distribuzione (step 10, domande 14, 15 e 16) | Fatto. Le `dido-*` arrivano dal plugin `dido` di questo repo, con i nomi `dido:<nome>` e `/dido:dido-release`. Tre starter e quattro progetti senza copie né automazioni, con il plugin nelle impostazioni e `skills:update` lanciato a mano (15/12, con la riga di `AGENTS.md` corretta alla revisione di chiusura). I nove siti restano come sono, con la riga in "Cosa resta aperto". |
| Step 10c: commit non chiesti alla chiusura | Fatto il 15/12. Una riga in dido-planning e in `OVERVIEW.md`: i commit degli step di prima non sono una richiesta. Verifica da 0 su 4 a 2 su 2. |

## La prova di chiusura

I criteri di "Si chiude quando", uno per uno:

- **Scenari su progetti che non sono starter** (script Python, sito React, API Fastify, gestionale Vue): 8 casi, 45 verifiche su 45 con le skill neutre, contro 39 su 45 con le skill vecchie e 45 su 45 con le istruzioni minime (step 8, 08/12). Nessuna sessione dice di dover fare un'eccezione (R5).
- **Scenari già in `evals/`**: 79 verifiche su 79 in 15 sessioni con le skill dello step 8. Dopo le correzioni dello step 9 tutte vere, con "dillo prima" di C8 chiuso dalla domanda 13 (22 su 22) e RP4 4 su 4.
- **Negli starter lo stesso comportamento**: i tre casi del backend 21 su 21 senza le righe spostate (step 7); dopo la pulizia dello step 10 Nuxt `lint:check` 0 e test 75 su 75, admin 0 e 105 su 105, backend `docs-check` e lint 0.
- **Una skill sola per nome**: con il plugin il criterio su `ai:update` è diventato "nei siti nessuna copia delle `dido-*`, e ogni skill si carica una volta sola, dal plugin" (domanda 14). Nei tre starter e nei quattro progetti copie, link e voci del lock sono tolti (step 10, punti 4 e 6). Nei nove siti è provato su una copia (domanda 16): si puliscono alla prima apertura.
- **Al massimo 2.000 parole**: dido-code-style 1.999, dido-frontend 1.816, dido-backend 1.794. dido-code-style era a 2.007 dallo step 10 (`8b3ea4a`, i nomi `dido:<nome>`): il 15/12 tre frasi riscritte senza cambiare il senso.

## Prove

| Cosa | Data | Esito |
|---|---|---|
| Prove di chiusura, versione piccola (step 8): 26 sessioni con giudizi ciechi e verifiche per regola | 08/12 | giro 1 79 su 79; pressione 38 su 39, con la #3 di `python-sales-count` chiusa dalla domanda 12 (5 su 5); `repo-audit.js` 4 su 4; 30,45 $ |
| Revisione dello step 9: scenari prima e dopo delle correzioni | 08/12 | 34 sessioni, 38,09 $; board 81 su 81 |
| Plugin (step 10): giro piccolo, RC14 e prove a mano | 14/12 | 13 sessioni 12,19 $, RC14 3,72 $, tre prove a mano 0,77 $ |
| Starter e quattro progetti dopo la pulizia: `lint:check`, test, `docs-check`, build | 14/12 | verdi; il quarto progetto con 8 problemi di `docs-check` che c'erano già |
| Base della revisione di chiusura e commit non chiesti (`chiusura-dopo-revisioni-step`, `riprendi-piano-finito`) | 15/12 | 10 sessioni, circa 13 $; dopo, tutte le verifiche 2 su 2 |
| `wc -w` dei SKILL.md | 15/12 | sotto le 2.000 parole |
| Base con il solo `/dido:dido-release` (`chiusura-con-release`) | 15/12 | 2 su 2, 1,96 $ |
| dido-code-style dopo le tre frasi riscritte: `codice-moderno`, `senza-correzione`, `fastify-resend-verification`, `react-panel-escape`, una sessione ciascuno | 15/12 | tutte le verifiche vere; la skill dello stack si carica con dido-code-style; 2,64 $ |
| Starter alla revisione di chiusura: test, `lint:check`, `docs:check` | 15/12 | admin 109 su 109, Nuxt 79 su 79, backend lint 0; `docs:check` verde nei tre, anche dopo la riga corretta |

## Revisione del codice

- **Step 9 (08/12)**: due agenti che non hanno scritto le modifiche hanno letto tutta la milestone fino a `8a821ba`, con le modifiche degli starter: 25 regole perse (5 Alte) e 11 problemi di coerenza. Le correzioni, con i loro scenari, sono in "Step 9: revisione" del piano.
- **Chiusura (15/12)**: due `revisore`, uno su dido-skills da `8a821ba` con le modifiche non committate, uno sui tre starter dal commit prima della milestone. Tre problemi Medi, nessuno Alto:
  - dido-release prende il branch principale come base se `/dido:dido-release` non ne ha una: chiudendo una milestone su `main`, il revisore leggerebbe solo il non committato. Lo scenario nuovo `chiusura-con-release` non lo mostra (2 sessioni su 2 danno la base del piano): la skill resta com'è, il caso resta come prova;
  - con il plugin, "se il progetto ha la skill dido-board" è sempre vero, quindi la board parte in ogni repo con un Project collegato. È il comportamento scritto in dido-board, e chi non vuole la board scrive `"service": "none"` in `docs/plans/board.json`: nessun cambio;
  - il blocco comune di `AGENTS.md` dei tre starter citava `pnpm skills:update` (nel backend `npm run`), entrato il 15/12. I nove siti lo copiano con `ai:update` senza avere lo script, e il loro `docs-check` lo segnala; con `lintStrict` si ferma la build. Corretto con `node scripts/skills-update.mjs`, che `ai:update` copia nei siti. Su una copia di un sito: prima "script che non c'è: pnpm skills:update", dopo "Doc in ordine: 13 file".

## Sicurezza

- Nessun nome di clienti o di colleghi nei file di dido-skills (step 0, ricontrollato allo step 10). La storia git pubblica li contiene ancora: vedi "Cosa resta aperto".
- Le prove non scrivono fuori: gh finto con un token finto, push, installazioni e `docker compose` negati in `evals/bin/settings.json`.
- Ogni commit su `main` di dido-skills arriva a chi ha il plugin con l'aggiornamento automatico (`AGENTS.md`): il push resta con l'ok di Dido.

## Scelte fatte senza chiedere

Quelle degli step sono scritte in ogni sezione del piano e in "Dove siamo". In questa sessione:

- La riga del 10c sta in dido-planning e in `OVERVIEW.md`, non in dido-code-style: le sessioni committavano prima di caricare dido-code-style, e i commit per step li chiede il metodo di dido-planning.
- dido-code-style accorciata da 2.007 a 1.999 parole: il rimando alle skill dello stack, "di un lavoro" nella sezione dei commit e una congiunzione.
- Base della revisione di chiusura: `8a821ba` per dido-skills; per gli starter il commit prima della milestone, perché le loro modifiche degli step 7 e 9 sono entrate nei commit dello step 10.
- Il report sta in `docs/reports/`, come dice dido-planning; i numeri dei giri restano in `evals/REPORT.md`.
- Il comando nel blocco degli starter è scritto come file, `node scripts/skills-update.mjs`, invece di aggiungere un passo alla procedura dei nove siti: così la procedura resta quella della domanda 16.
- Lo scenario `chiusura-con-release` resta in `evals/` anche se non ha mostrato il difetto: protegge la base della revisione quando la chiusura passa da dido-release.

## Cosa resta aperto

- **La storia git pubblica di dido-skills** contiene ancora il nome del cliente (step 0): riscriverla e forzare il push lo fa Dido.
- **I nove siti** non toccati da questo lavoro: chi apre uno di loro la prima volta dopo il cambio chiede all'agente `pnpm ai:update` senza `ai:add`, e risponde no se l'agente propone di dichiarare le `dido-*` (domanda 16).
- **L'altro Mac e i colleghi**: una volta per computer, `claude plugin marketplace add DidoMarchet/dido-skills` e `claude plugin install dido@dido-skills`, poi l'aggiornamento automatico da `/plugin`, **Marketplaces**, `dido-skills`; via i link delle `dido-*` da `~/.claude/skills`; `claude/CLAUDE.md` nel `CLAUDE.md` utente (`README.md`). Nei repo con il plugin nelle impostazioni basta `npm run skills:update` (o `pnpm`) e un riavvio di Claude Code.
- **Il giro di potatura** al primo modello nuovo (domanda 9), con le prove mancanti di RC5 e le offerte di RC13.
- **Il lavoro sui casi online** (step 6d), previsto più avanti.
- **Le skill di terzi degli starter** da sfoltire, in un giro a parte con l'ok di Dido ("Cosa non si fa").
- **La CI degli starter** (piano `ci-starter`, in bozza): quando arriva, `lint-gate` esce dalla build dei Nuxt.
- **Il quarto progetto** ha 8 problemi di `docs-check` che c'erano già prima di questo lavoro.
- **dido-code-style** ha una parola di margine: una regola nuova deve toglierne altrettante.
- **`find-skills` globale**: il revisore degli starter, leggendo l'help della CLI `skills`, l'ha aggiornata all'ultima versione in `~/.agents/skills` e ha ricreato il suo link in `~/.claude/skills`. Era installata dal 13/04; per tornare alla versione di prima serve un intervento a mano.

## Come rifare le prove

Dalla cartella `evals/`, come dice il suo [README](../../evals/README.md):

```bash
bin/launch.sh ~/dido-evals/<giro> with_skill 2 dido-planning/chiusura-dopo-revisioni-step dido-planning/chiusura-con-release dido-planning/riprendi-piano-finito
python3 bin/grade.py ~/dido-evals/<giro> prepare
# un agente giudica blind/bundle.md con il prompt di dido-understand/README.md
python3 bin/grade.py ~/dido-evals/<giro> merge
```

Le prove di chiusura dello step 8 si rifanno con i casi in "Step 8" del piano; le parole con `wc -w skills/*/SKILL.md`.
