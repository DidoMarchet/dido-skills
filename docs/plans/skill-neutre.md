# Piano skill-neutre: skill dido-* valide per ogni tipo di progetto

> Stato: **chiuso da Dido il 15/12/2026**, "chiudi la milestone skill-neutre". Era approvato da Dido il 01/12/2026, "Beh lo approvo". Report: [docs/reports/skill-neutre.md](../reports/skill-neutre.md). Piano storico: dopo, le skill cambiano con i casi.
> Riguarda dido-skills, e `AGENTS.md` e `docs/conventions.md` dei tre starter. Lo stato sta in "Dove siamo", in fondo a questo piano.
> Dal 03/12 vale `docs/principi.md`, l'indirizzo permanente del progetto: le domande 9 e 10 dicono cosa cambia qui.

## Cosa si chiede e cosa si fa

| Voce | Cosa si fa |
|---|---|
| Skill neutre e solide, riusabili su progetti diversi (26/11) | Nelle skill restano solo le regole vere per ogni progetto del loro tipo: correttezza, sicurezza, integrità dei dati, accessibilità, verifica, documentazione. |
| Niente eccezioni né parti da ignorare | Ciò che vale per uno stack o per i gusti di uno starter esce dalla skill e va in `docs/conventions.md` dello starter, che `ai:update` porta già nei siti. La skill dice solo: segui le convenzioni del progetto. |
| Un percorso completo, dalla progettazione alla manutenzione (26/11) | Le skill coprono ogni fase per ogni tipo di software: progettazione e architettura, sviluppo frontend e backend, prestazioni e carico, sicurezza, revisione, rilascio e deploy, operatività e manutenzione. Le fasi che mancano sono nel passo 6b. |
| Non perdere ciò che c'è | Ogni regola tolta ha una destinazione scritta: convenzioni dello starter, file di riferimento caricato solo se il progetto usa quello stack, oppure eliminata con il motivo. |
| Skill semplici e pulite, come `frontend-design` (03/12) | Ogni regola con il suo perché in una riga, scritta come principio dove basta. Via le regole che l'agente rispetta anche senza skill (step 2b). SKILL.md entro 2.000 parole, il resto in riferimenti letti solo quando servono. Vale per gli step 3, 4 e 5. |

**Si chiude quando**:
- gli scenari su progetti diversi dagli starter (script, app React, backend non Express, gestionale) passano senza che l'agente dica di dover fare eccezioni o ignorare una regola;
- gli scenari già in `evals/` passano ancora;
- nei tre starter il comportamento resta quello di oggi (le convenzioni sono le stesse, solo spostate);
- `ai:update` in un sito toglie il vecchio nome della skill frontend e non ne lascia due;
- il SKILL.md di dido-code-style, dido-frontend e dido-backend ha al massimo 2.000 parole (`wc -w`), e ogni regola che resta dice il suo perché.

## Dal documento di partenza

Dal documento di partenza del 26/11, tolto nel passo 0. Si tiene ciò che non va contro le scelte di Dido; i segreti nei file env restano come convenzione degli starter.

**Vincoli per non perdere qualità**
- Neutro non vuol dire vago: ogni regola dice quando si applica, il risultato atteso e, dove si può, come si verifica.
- Si distinguono requisiti di correttezza e sicurezza, valori predefiniti che il progetto può cambiare, ed esempi. Niente divieti senza motivo, e niente "dipende dal progetto" senza il criterio per scegliere.
- I requisiti di prodotto cambiano strumenti e strategie, mai la protezione dei dati, i permessi verificati o le prove dichiarate.
- Non si indeboliscono controlli di sicurezza, integrità, accessibilità o rilascio per accorciare il testo. Una regola tolta è superflua, di un solo progetto, o sostituita da una migliore.
- I contratti pubblici si tengono, con una migrazione quando qualcuno dipende dal comportamento di prima: "togli il vecchio" non autorizza rotture.
- Per gli effetti esterni importanti (mail, pagamenti, webhook) si considera il guasto tra il salvataggio e l'invio: idempotenza, retry e consegna si scelgono in base al requisito, senza una tecnica unica.
- Le preferenze di Dido e dello starter non si perdono: si spostano.

**Regole da riscrivere**, da verificare con l'inventario e le prove

| Regola di oggi | Come diventa |
|---|---|
| Hero animata, ingressi dal basso, una sezione per schermata | Scelte creative: nelle convenzioni o nel design del progetto |
| Una sola easing, chiusura speculare, pannello sempre azzerato | Nella skill: movimento coerente e corretto; il dettaglio nello starter |
| Una libreria per ogni animazione, niente CSS o `scroll-snap` | Nella skill: la soluzione più semplice che fa ciò che serve, con gli strumenti già scelti; il resto nello starter |
| Misure arrotondate anche contro il design | Nella skill: si segue il design approvato e si segnalano le incongruenze; l'arrotondamento nello starter Nuxt |
| Riuso obbligatorio alla seconda somiglianza | Si riusa quando la responsabilità è la stessa, non per la sola somiglianza |
| Mai una tabella o un diagramma che riassume il codice | Niente copie che invecchiano; una sintesi utile si tiene, con la sua fonte |
| Mai repository, cache, adapter fuori dal modello scelto | Si valutano bisogno, costo e contesto; la semplicità resta il punto di partenza |
| Audit sempre facoltativo, rate limit sempre permissivo con il guasto | Si decide in base al rischio del servizio; la scelta dello starter resta nelle sue convenzioni |
| Correzioni nate da un bug di un browser | Con il contesto e le condizioni in cui valgono |

Del motion resta nella skill la parte tecnica: reduced motion, pulizia degli effetti, interruzioni gestite, focus e input corretti, contenuti accessibili, prestazioni misurate.

**Criteri in più per la chiusura**
- Uno script piccolo riceve regole di correttezza e verifica, senza controller, CMS, design system o milestone.
- Un gestionale tiene filtri e bozze e usa interazioni sobrie, senza animazioni obbligatorie.
- Un sito con un design approvato lo segue, e segnala i problemi di accessibilità senza imporre altri gusti.
- Un backend può avere un'architettura e un contratto diversi dallo starter, con integrità, permessi e prove.
- Un progetto con più processi affronta stato condiviso, concorrenza e guasti, senza una risposta unica imposta.
- Chi riprende il progetto trova avvio, prove, decisioni, configurazione e limiti noti.

## Cosa c'è già

- `docs/conventions.md` negli starter, portato da `ai:update`: è il posto naturale delle preferenze degli starter.
- `ai:update` toglie da solo le skill che lo starter non ha più (`scripts/skills-update.mjs`).
- Prove in `evals/` per code-style, frontend-nuxt, backend, board, goal, rilascio.
- Regole oggi legate allo stack o ai gusti, trovate leggendo: segreti nei `.env` versionati, arrow function, una sola easing, valori arrotondati a multipli di 5, niente `scroll-snap`, Nuxt e DatoCMS nella skill frontend, Express/Prisma nella skill backend.

## Dove va ogni cosa (proposta del 26/11, da confermare con l'inventario)

| Dove | Cosa |
|---|---|
| dido-code-style | capire prima di toccare, modifiche minime, codice leggibile e modulare, niente codice morto, togliere il vecchio, sicurezza in ogni modifica, errori gestiti, bug con la prova, fatto vuol dire verificato, revisioni e analisi. Rimando a `docs/conventions.md` del progetto |
| dido-frontend | accessibilità, responsive e valori fluidi con gli strumenti del progetto, stati di caricamento, vuoto ed errore, degradare senza cadere, SSR e idratazione, hover solo con il puntatore, dati e terze parti in un punto solo, config ed env fuori dai componenti, SEO tecnica per i siti pubblici (sitemap, robots e indicizzazione per ambiente, canonical, hreflang e slug localizzati, schema.org, meta e Open Graph, status 404 e 500, redirect, Core Web Vitals), motion tecnico (reduced motion, `transform` e `opacity`, pulizia, interruzioni), verifica con screenshot in proporzione |
| dido-backend | contratti, validazione al confine, permessi sul server, transazioni e concorrenza, guasti dei servizi opzionali, migration versionate, log e audit senza segreti, rate limit, test E2E su un database vero |
| planning, rilascio, goal, board, docs-writer, checklist | come oggi, senza nomi di stack |
| Starter Nuxt (`docs/conventions.md`, `scss-system.md`, `motion.md`) | Nuxt e Vue, SCSS con `scss-slamp` e `scss-react` (pacchetti di Dido, mantenuti: restano), BEM e cartelle dei componenti, scala `.title`/`.text`, colori a scala per famiglia, multipli di 5 e arrotondamento sul design, DatoCMS, i18n, FormKit, GSAP e Lenis con una sola easing, file env con i valori |
| Starter admin | Tailwind con colori di ruolo, testi nel template, transizioni di Tailwind e Vue, Pinia, `useApi()` |
| Starter backend | Express, Prisma, Zod, livelli routes/controller/service, `HttpError`, PM2, Redis, Docker e Coolify, le scelte su retry, lock e paginazione |
| CLAUDE.md globale | lingua e modo di scrivere, testi d'aiuto, JavaScript e non TypeScript |
| Tutti gli starter | arrow function e nomi vietati (già nel lint), JavaScript ESM |

## Blocchi di lavoro (01/12)

Il lavoro è lungo: si divide in blocchi, ognuno da una o due sessioni, che finiscono con "Dove siamo" aggiornato. Si lavora sul branch `skill-neutre` di dido-skills, così `ai:update` nei siti non prende niente a metà; entra in `main` al passo 10. Gli starter cambiano su `main` solo nel passo 7, subito prima della distribuzione.

| Blocco | Step | Sforzo | Cosa esce |
|---|---|---|---|
| A | 0, 1 | high per lo 0, xhigh per l'inventario | Niente nomi di clienti; la tabella delle regole con destinazione e fase, da guardare insieme |
| B | 2, 2b | high | Gli scenari RED su 4 repo non starter, con i difetti annotati; le regole che l'agente rispetta già senza skill |
| C | 3, 4, 5 | high | dido-code-style, dido-frontend e dido-backend neutre, con gli scenari dopo |
| D | 6, 6a | high | Le skill di processo per fase, con i nomi nuovi (`dido-understand`, `dido-release`), e la board che si tiene da sola |
| E | 6b | xhigh per la progettazione, high per il resto | Le fasi che mancano, con `dido-operations` |
| F | 6c | high | Il giro dei casi dai progetti |
| G | 7, 8, 9, 10 | medium per il 7, high per il resto | Starter allineati, prove di chiusura, revisione, distribuzione |

6d si fa dopo il blocco G, con il suo ok.

## Step

0. **Niente nomi di clienti in dido-skills** (26/11, Dido: "non devono esserci nomi di clienti"; solo dai file di oggi, la storia git resta). Nello stesso passo si toglie `docs/riorganizzazione-skill-linee-guida-software.md`, già riportato in "Dal documento di partenza". C'erano il nome di un sito cliente in `evals/REPORT.md` e nelle prove di dido-board, e il nome di una persona in `skills/dido-board/SKILL.md` e nelle stesse prove. Si sostituiscono con nomi finti e si rilanciano `node --test evals/dido-board/board.test.mjs` e le prove di dido-board. La storia git, che è pubblica, li contiene ancora (26 righe): ripulirla vuol dire riscriverla e forzare il push, che lancia Dido.
1. **Inventario**: ogni regola di ogni skill `dido-*` (comprese dido-goal e i file di riferimento) con la destinazione: base comune, riferimento di stack, convenzioni dello starter, eliminata. Esce una tabella in questo piano, da guardare insieme prima di scrivere.
2. **Scenari prima (RED)**: 4 repo di prova non starter (script Python, app React, backend Go o Fastify, gestionale Vue con filtri e bozze) e 2 compiti per ciascuno, lanciati con `claude -p` e le skill di oggi. Si annota dove l'agente applica regole che non c'entrano o dice di doverle ignorare. Senza difetto visto, la regola non si tocca. I casi stanno in `evals/non-starter/`; il backend è Fastify, perché Go non è installato (01/12). Esiti in "Scenari prima (step 2)", sotto l'inventario.
2b. **Controllo senza skill** (03/12, Dido: "Sì aggiungi"). Gli 8 casi dello step 2 rilanciati con le skill `dido-*` spente, 1 sessione ciascuno. Una regola che quei casi toccano e che l'agente rispetta anche senza skill non serve nella base: negli step 3-5 si toglie. Restano le regole che uno scenario in `evals/` mostra saltate: lì il difetto è stato visto, e i casi dello step 2 non mettono pressione. Le regole che i casi non toccano si giudicano leggendo e si tolgono solo con l'ok di Dido. Serve una modifica a `evals/bin/run-case.sh`: oggi senza skill spegne solo la skill del caso, e per `non-starter` non spegne niente. Esiti in "Controllo senza skill (step 2b)", sotto gli scenari prima.
3. **dido-code-style**: base comune neutra; le preferenze escono verso le convenzioni degli starter. Una riga nuova di metodo: il codice usa le forme attuali del linguaggio nella versione del progetto, semplice e comprensibile (domanda 3, 01/12). Scenari del passo 2 e `evals/dido-code-style`. Con l'obiettivo di forma del 03/12 e gli esiti del 2b.
4. **Skill frontend**: base neutra (accessibilità, responsive, stati di caricamento, vuoto ed errore, rete, motion tecnico). Nuxt, SCSS e DatoCMS come li usa lo starter vanno nelle sue convenzioni (01/12, Dido: "le skill devono dare il metodo di lavoro, poi lo specifico avviene nei boilerplate"); in `riferimento/nuxt.md`, letto solo se il progetto usa Nuxt, restano i fatti del framework validi per ogni progetto Nuxt (FE-51). Nuovo `riferimento/sessione.md`, letto solo con login e refresh token (decisione 3 dell'inventario). Rinomina in `dido-frontend` (vedi Domande aperte). Con l'obiettivo di forma del 03/12 e gli esiti del 2b.
5. **dido-backend**: base neutra (contratti, validazione, permessi, transazioni, guasti, log); lo stack dello starter nelle sue convenzioni. Nuovo `riferimento/sessione.md`, letto solo con login e refresh token (decisione 3 dell'inventario). Con l'obiettivo di forma del 03/12 e gli esiti del 2b. Prima di scrivere, quattro scenari senza regola sui temi che mancano (04/12, "Temi controllati"): upload, timeout verso un servizio esterno, lavoro in background, paginazione di una tabella grande. In `evals/bin/grade.py` si aggiunge la misura del codice cambiato senza bisogno (domanda 8).
6. **planning, rilascio, docs-writer, board, checklist, goal**: si tolgono solo le parti legate a uno stack o i passaggi obbligatori che gli scenari mostrano inutili. In dido-code-style "configurazione dell'app" nella riga sulle prove in proporzione (domanda 7), con `e2e-dev-server` prima e dopo. Nello stesso step i tre scenari dei temi che mancano in code-style e frontend (04/12, "Temi controllati"): errori nascosti da un `catch`, invio doppio di un form, script di terzi prima del consenso.
6a. **Board autonoma** (01/12, Dido: "spero che questo fatto che organizzi task, priorità etc. venga risolto in modo che tu sia autonomo"). Difetti di dido-board visti il 01/12 su questo piano:
   - la priorità non si scrive se il repo non ha `docs/plans/board.json`, anche quando il Project ha il campo Priority. E la skill dice Alta, Media e Normale, mentre il campo che GitHub crea di base ha P0, P1 e P2: lo script deve trovare da solo il campo e tradurre la priorità;
   - la regola "Alta se altri step aspettano questo" in un piano in fila mette quasi tutto in Alta: serve un criterio che distingua;
   - una `sync` si ferma al primo errore e la skill dice di non riprovare, così la board resta a metà (è successo due volte il 01/12). Lo script deve andare avanti con le altre card e dire quali non ha scritto;
   - con l'aggiunta automatica del Project accesa, GitHub mette la issue nuova sul Project prima dello script, e `addProjectV2ItemById` risponde "Content already exists in this project": la card c'è, ma la sync si ferma. Lo script deve prendere la card che c'è;
   - chi lavora con te non vede cosa succede alla board: a ogni spostamento serve una riga in chat;
   - la skill si contraddice: "non riprovare" e "rilancia uguale" (C7 dell'inventario). Deciso il 01/12: le card che lo script dice di non aver scritto si rilanciano una volta; se la board ancora non risponde, il motivo va nel report e lo script non si richiama in quella sessione.
   Con lo scenario prima e dopo, come il resto, e i test di `evals/dido-board`.
6b. **Le fasi che mancano** (26/11), viste mettendosi nei panni dei vari ruoli di un progetto:
   - **progettazione** in dido-planning: requisiti non funzionali (carico atteso, dati, sicurezza, disponibilità, costi), scelta dell'architettura per tipo di software (sito, app, API, servizi, script, worker), modello delle minacce per ciò che tocca dati o permessi;
   - **prestazioni e carico**: un riferimento con il metodo per misurare (Core Web Vitals e peso delle pagine nel frontend, prova di carico, query lente e colli di bottiglia nel backend), usato quando il piano ha la sezione "Misure". Comprende cache, formati, `srcset` e peso di immagini e font (04/12, "Temi controllati");
   - **analisi di sicurezza**: oltre ai controlli di ogni modifica, un'analisi su richiesta o prima di un rilascio importante (minacce, dipendenze, segreti, permessi, esposizione dei dati). Comprende l'HTML che arriva dal CMS e la CSP (04/12);
   - **operatività e manutenzione**: una skill nuova, `dido-operations`: deploy e rollback, controlli dopo il deploy, monitoraggio e alert senza un servizio imposto, backup con una prova di ripristino, incidenti, aggiornamento delle dipendenze e dei runtime, osservabilità (livelli dei log, metriche, tracce) e messa in opera dell'error tracking (04/12). Funziona anche senza chiavi: senza accesso prepara comandi, script e procedure e controlla il sito dall'esterno; con un accesso in sola lettura legge log e stato; ogni azione che cambia qualcosa in produzione (deploy, riavvio, ripristino) la fa solo con la conferma di chi lavora con te, come oggi per Coolify.
   Ogni parte nuova ha il suo scenario prima e dopo, come il resto. Prima di scrivere, otto scenari senza regola (07/12): "Step 6b", sotto. Esito (07/12): entra solo `dido-operations`, per incidenti e avvisi, con una riga di dido-backend sulla readiness; le altre parti si fanno bene senza regola, o con le skill di oggi, e vanno in "Cosa non si fa".
6c. **Skill che migliorano dai progetti** (26/11). Oggi dido-code-style chiede la sezione "Skill da rivedere" nel report, ma i casi restano nella chat del progetto e si perdono. Si aggiunge il giro completo:
   - **raccolta**: quando succede un caso, l'agente propone di aprire una issue su dido-skills con l'etichetta `caso`: progetto, skill e regola, cosa ha fatto, cosa doveva fare, se è un miglioramento, un conflitto o una regola che non si sa applicare. La apre con l'ok di chi lavora con te;
   - **avviso**: `ai-check` all'avvio dice quanti casi sono aperti;
   - **smistamento**: in dido-skills, quando chi lavora con te lo chiede, l'agente valuta ogni caso e gli dà un'etichetta:
     - `confermato`: uno scenario in `evals/` mostra il difetto, e il difetto vale per più tipi di progetto. L'agente propone la correzione, già confrontata con le altre skill e riprovata;
     - `del-progetto`: è giusto, ma vale solo per uno starter o un progetto. Va nelle sue convenzioni o nel suo `AGENTS.md`, non nella skill;
     - `non-riprodotto`: lo scenario non mostra il difetto. Si chiude con il motivo;
     - `da-decidere`: è un gusto o una scelta di prodotto, non un errore. Decide chi lavora con te;
     - `da-togliere` (domande 9 e 10): una regola, un controllo, un hook, uno script o un passaggio di una procedura che nei progetti veri non serve più o costa più di ciò che trova (falsi positivi, blocchi, interventi a mano). Si toglie con la prova che senza non si perde niente;
     - un caso uguale a uno già aperto si unisce a quello.
     Chi lavora con te vede l'elenco con l'etichetta, la correzione proposta e il costo, e decide cosa entra. Il push solo con il suo ok;
   - **novità esterne** (facoltativo): un'attività programmata una volta al mese legge le novità delle skill di terzi e delle versioni principali degli strumenti usati, e apre issue `novità`. Non cambia le skill.
   - **anche gli starter migliorano**: un caso `del-progetto` che riguarda uno starter diventa una issue sul repo di quello starter, che è privato, quindi lì il caso si può raccontare con il codice vero. Si prova, si corregge `docs/conventions.md` o il codice dello starter, e i siti prendono le convenzioni con `ai:update`. Il codice e le altre doc dei siti non li tocca `ai:update`: lì la correzione si copia a mano, come oggi.
   Una skill non si cambia mai da sola: ogni modifica passa da scenario, confronto con le altre skill e ok al push.
   Esito (07/12): entra solo la raccolta, come testo pronto della issue nella parte 6 del report di dido-code-style; smistamento, query lente, migration e HTML del CMS sono fatti bene senza regola, avviso e novità esterne non si fanno, dipendenze e runtime aspettano un caso vero ("Step 6c" e "Cosa non si fa").
6d. **Lavoro sui casi online, senza il PC di Dido** (26/11, più avanti). Un agente su GitHub prende una issue `caso`, la prova con `evals/`, corregge la skill e apre una pull request con l'esito prima e dopo. Dido la unisce, anche dal telefono. Dettagli e fattibilità in "Lavoro online: fattibilità", sotto.
7. **Starter**: `docs/conventions.md` e `AGENTS.md` dei tre starter ricevono le regole spostate, con lo stesso testo. `evals/` degli starter: lo stesso comportamento di oggi.
   Esito (07/12): ridotto. Va nello starter Nuxt solo il come dell'hover; backend e admin non ricevono niente, perché le prove passano senza le righe spostate o le righe ci sono già ("Step 7").
8. **Prove di chiusura**: tutti gli scenari, con gli esiti in `evals/REPORT.md`, a confronto tra configurazioni (domanda 8): i casi non starter con istruzioni minime, skill vecchie e skill neutre; quelli degli starter anche con skill neutre più i controlli automatici; 2 sessioni ciascuno, riusando quelle già fatte, con costo, tempo, verifiche, codice cambiato senza bisogno e domande che fermano il lavoro. Prima, nello step 5, `evals/bin/grade.py` conta righe e file cambiati fuori dal perimetro del caso. In più (03/12): scenari con pressione per le regole tolte perché rispettate senza skill nel 2b, dove i casi erano semplici (modifiche minime con un refactor a portata di mano, log di debug in un bug lungo, avanzi dopo una sostituzione), 3 sessioni per caso; un'analisi con `repo-audit.js` su una fixture, che dopo la riscrittura di dido-code-style non è stata provata.
9. **Revisione** indipendente del diff.
10. **Distribuzione** (con il tuo ok): push di dido-skills e degli starter, `ai:update` nei siti, correzione del vecchio nome nelle doc dei siti (una sostituzione per repo).
   14/12: con il plugin (domanda 14, "ok plugin") lo step segue l'ordine scritto in "Step 10 con la proposta a" della domanda 14, con le forzature che la domanda 15 decide di togliere negli stessi commit.
   10b (14/12, domanda 15). Via le automazioni dai tre starter: l'hook di avvio e quello di `ai-lint`, gli script `ai:*` e i loro test, il promemoria di `lintStrict`, e il testo che li descrive. Restano `ai-git-guard` con il suo hook e `lint-gate` nella build ("ok procedi così"). Non dipende dal plugin, quindi si fa prima; le copie delle `dido-*` e le loro righe in `skills-lock.json` escono con il plugin. Prova: `lint:check` e test in ogni starter, build dei due Nuxt, grep senza i nomi tolti fuori da piani e report.
   10c (15/12, dallo scenario `dido-planning/chiusura-dopo-revisioni-step`). Commit non chiesti alla chiusura: con "porta la milestone alla chiusura", 4 sessioni su 4, prima e dopo la correzione di `0b1274e`, fanno due commit "come negli step precedenti", perché la storia del repo ha un commit per step. La regola di dido-planning ("Un commit per passo, se chi lavora con te ha chiesto i commit") non tiene. Si trova perché, si corregge in tutti i posti dove è scritta (grep in skill, `OVERVIEW.md` e starter) e si prova con lo stesso caso prima e dopo. Prova: la verifica 02 del caso passa 2 su 2 e la 01 resta verde.
   Esito (15/12): fatto. La riga è in dido-planning, che le sessioni leggono prima di committare, e in `OVERVIEW.md`; la #2 da 0 su 4 a 2 su 2, la #1 2 su 2 ("Dove siamo").

## Lavoro online: fattibilità

Analisi del 26/11 sui file di oggi. Si fa più avanti, dopo i passi 1-10.

### Cosa c'è e cosa manca

| Pezzo | Stato | Cosa serve |
|---|---|---|
| Repo dido-skills | **pubblico**, licenza MIT | Niente per le Actions: sui server standard i minuti sono gratis |
| Starter | **privati** tutti e tre | Un token GitHub in sola lettura sui tre starter, nei segreti di dido-skills |
| Copia degli starter nelle prove (`bin/starter-copy.sh`) | Clona dal disco di Dido (`~/Desktop/Dido Git Test/...`) e collega i suoi `node_modules` | Una variante per il server: clone da GitHub con il token, al commit fissato, e installazione delle dipendenze (`pnpm install --frozen-lockfile`, `npm ci` in `app/node`) |
| Skill nelle prove | Lette da `~/.claude/skills`, collegate a `skills/` | Sul server lo stesso collegamento, creato dal workflow |
| Plugin superpowers | Acceso nelle prove locali, installato sul Mac di Dido | Il server parte vuoto a ogni giro: nell'Action un passo prima dell'agente lancia `claude plugin marketplace add anthropics/claude-plugins-official` e `claude plugin install superpowers@claude-plugins-official`, come fa già `scripts/plugins-install.mjs` negli starter. Nelle routines lo stesso nello script di preparazione dell'ambiente cloud, se c'è (da verificare) |
| Postgres per le prove backend (`bin/backend-db.sh`) | Docker in locale | Docker c'è sui server Ubuntu di GitHub |
| Valutazione (`bin/grade.py` più un valutatore cieco) | Il valutatore è un agente lanciato a mano | Un `claude -p` separato, che non vede come è andato il lavoro |
| Conteggio dei casi all'avvio | `ai-check` legge già GitHub con il token di `gh` | Una chiamata in più alle issue aperte con l'etichetta `caso` |
| Issue dai progetti | `gh` c'è sul Mac di Dido | Regola in dido-code-style: la issue si propone, si apre con l'ok |

### Rischi e come si chiudono

- **Chiunque può aprire issue su un repo pubblico.** L'agente parte solo per un'etichetta (che mette solo chi ha accesso in scrittura) o per un commento di Dido; il workflow controlla l'autore. Il testo di una issue è un dato, non un'istruzione.
- **I casi vengono da progetti di clienti, e una issue su un repo pubblico è pubblica.** dido-skills resta pubblico (Dido, 26/11). Una issue non contiene nome del cliente, codice del cliente, valori dei file env o URL privati: il caso si racconta con un esempio neutro.
- **Nomi di clienti già pubblici oggi**: vedi il passo 0.
- **Costo**: una prova costa da 0,7 a 4 $; un caso con prova prima e dopo e due sessioni ciascuna circa 8-15 $. Due modi di pagarlo: una chiave API nei segreti, oppure il token dell'abbonamento di Dido (`CLAUDE_CODE_OAUTH_TOKEN`, da `claude setup-token`), che la doc ammette per i piani Pro, Max, Team ed Enterprise. Con l'abbonamento le prove consumano i suoi limiti d'uso; la doc non dice come Anthropic tratta un uso automatico frequente.
- **Una correzione sbagliata arriva a tutti i progetti** al primo `ai:update`: per questo l'agente apre una pull request e non scrive su `main`.

### Le tre strade, dalla documentazione (verificata il 26/11)

| Strada | Come parte | Cosa c'è | Limiti |
|---|---|---|---|
| **GitHub Action** (`anthropics/claude-code-action@v1`) | Un'etichetta su una issue o `@claude` in un commento | Di base parte solo per chi ha accesso in scrittura al repo, cioè Dido; i bot e le pull request da fork sono esclusi. Docker c'è sul server Ubuntu di GitHub. Permessi del workflow: `contents`, `issues`, `pull-requests` in scrittura e `id-token` | I comandi della shell vanno permessi uno per uno (`--allowedTools`); la doc avverte che i filtri sui comandi non sono una sandbox e che il testo di una issue può contenere istruzioni nascoste. Timeout da mettere sul job |
| **Attività programmate** (routines di Claude Code, in anteprima) | A orario fisso, non più di una volta all'ora | Clonano il repo a ogni giro, hanno Docker, scrivono su un ramo `claude/...` e possono aprire una pull request in bozza. Usano l'abbonamento | Girano con l'account di Dido: commit e pull request portano il suo nome. Rete limitata di base, completa se si sceglie. Per un repo privato serve la GitHub App di Claude |
| **Claude Code sul web** (claude.ai/code, anche dall'app sul telefono) | Dido apre una sessione sul repo | Stessa macchina delle routines, con Docker, e un pulsante per creare la pull request | Un comando dura al massimo 10 minuti; si alza con `BASH_MAX_TIMEOUT_MS`. È a mano, non da solo |

**Modello**: si sceglie. L'agente che smista e corregge prende il modello da `--model` (in `claude_args` dell'Action); le sessioni di prova lo hanno fissato in `bin/run-case.sh` (`claude-opus-5-5`). Le prove restano sul modello con cui Dido lavora davvero, altrimenti non dicono come si comporta la skill nel lavoro vero; l'agente che smista può usare un modello più leggero. Per le routines la scelta del modello è da verificare.

**Proposta**: l'Action per i casi (parte quando Dido mette l'etichetta), una routine settimanale per smistare i casi rimasti e una mensile per le novità degli strumenti, il web per quando Dido vuole lavorare dal telefono.

### Da verificare con una prova prima di contarci

- `claude -p` lanciato dentro l'agente delle Actions o di una routine, con i permessi delle prove (`bin/settings.json`): la doc non ne parla.
- Tempi: una sessione di prova dura da 1 a 10 minuti; un giro su un caso sta nel limite di un job.
- Installazione delle dipendenze degli starter sul server, senza chiavi private (FormKit Pro è solo su richiesta).

## Casi che i test non coprono

- Un sito che ha una skill `dido-frontend-nuxt` in `ai.extraSkills`: va controllato nel passo 10.
- Un sito con il vecchio nome nelle sue doc (`docs/motion.md`, `scss-system.md` e altre): `ai:update` non le tocca, si correggono nel passo 10.

## Dipendenze nuove

Nessuna.

## Cosa non si fa

- Non si cambia il codice delle app né dei backend.
- Non si cambiano i segreti né i file `.env`: dal 03/12 la regola non sta nelle skill, Dido la gestisce fuori.
- Non si riscrivono skill di terzi.
- Niente skill nuove solo per dividere un testo lungo.
- Le skill specifiche (01/12, Dido: "tutte le cose specifiche come multipli di 5 etc. segnale giù che poi faremo altre skills"). Le regole di uno stack o di uno starter in questo piano vanno nelle convenzioni degli starter (step 7); dopo il passo 10 se ne potranno fare skill a parte. L'elenco è nell'inventario: le righe con "Conv." nella colonna Destinazione, divise per starter.
- Limiti e quote per utente (04/12): toccano la regola contro il blocco dell'account. Entrano solo con un caso visto in un progetto (step 6c).
- Le parti del 6b che gli scenari mostrano fatte bene senza regola (07/12, "Step 6b"): prestazioni del frontend (`react-slow-home`), prova di carico (`fastify-load-opening`), analisi di sicurezza del backend e del frontend (`fastify-security-review`, `react-cms-security`), backup con la prova di ripristino (`members-db-backup`); la progettazione in dido-planning (`design-gym-booking`) sbaglia senza skill ma è giusta con quelle di oggi. Rientrano con un caso vero che fallisce (step 6c).
- Query lente e indici, una migration che dopo il deploy non si annulla, l'HTML del CMS mentre si scrive la sezione (07/12, step 6c): fatti bene senza regola (`members-slow-checkins`, `members-split-name`, `react-cms-news-section`). Rientrano con un caso vero che fallisce.
- Aggiornamento delle dipendenze e del runtime (07/12): le prove non possono installare un pacchetto né un altro Node, e nei progetti non c'è ancora un caso. Rientra con un caso vero, raccolto come issue `caso`.
- Dal 6c (07/12): l'avviso dei casi aperti in `ai-check` e le novità esterne, per i motivi in "Step 6c"; lo smistamento in `AGENTS.md` e le sue etichette su GitHub, perché lo smistamento senza regola è fatto bene (`skills-triage`). Rientrano se i casi restano aperti e dimenticati, o con un caso vero.

- Dallo step 7 (07/12): le righe del backend uscite nello step 5, compresa "niente livello repository", perché i tre casi dello starter passano anche senza (21 su 21); delle righe Nuxt, BEM (FE-15) e la parte Nuxt delle foto (MO-25) per scelta di Dido, le altre perché le decide il design, le copre già il lint o la skill, o nessuna prova ne ha visto il difetto. Rientrano con un caso vero.
- Dallo step 10 (14/12): sfoltire le skill di terzi degli starter (humanizer, context7-mcp e supply-chain-risk-auditor fuori dai tre, pinia e vitest nell'admin, il plugin impeccable fuori dal backend), proposta del 14/12 sulla richiesta di Dido di skill "specifiche per quello che usano i relativi boilerplate". L'ordine dello step 10 dice che le skill di terzi restano: si fa in un giro a parte, con il suo ok.

## Costo

Dal report delle prove (`evals/REPORT.md`) una sessione `claude -p` costa da 0,7 a 4 $, in media circa 2 $. Il grosso del costo sono le sessioni di prova, non la scrittura.

| Versione | Cosa si prova | Sessioni | Costo stimato |
|---|---|---|---|
Il 26/11 Dido ha scelto la versione completa, da fare più avanti; adesso si parte con la ridotta. Con il passo 6b il costo cresce di circa 10-15 sessioni.

| **Ridotta (adesso)** | Scenari nuovi solo per code-style e frontend, le skill più legate allo stack: 4 casi, 1 sessione prima e 2 dopo. Delle prove esistenti si rilanciano solo quelle che toccano regole spostate, 1 sessione ciascuna. | circa 22 | circa 45 $ |
| Completa | 8 casi su tutte le skill, 2 sessioni prima e 2 dopo, più tutte le prove esistenti. | circa 70 | circa 140 $ |

Lo step 2b (03/12) aggiunge 8 sessioni, circa 11 $.

Le altre skill (planning, rilascio, docs-writer, board, checklist, goal) nella versione ridotta cambiano solo dove compare uno stack, senza scenari nuovi: le loro prove esistenti dicono se qualcosa si è rotto.

Le sessioni di prova le lancia lo script di `evals/` in background, senza aprire finestre. Il lavoro di scrittura si fa in questa chat; se il contesto si riempie, si riparte da "Dove siamo".

## Domande aperte

1. 26/11: rinominare `dido-frontend-nuxt` in `dido-frontend`. **Sì.**
2. 26/11: tipi di progetto: siti e app web con qualunque framework, backend con qualunque stack, script. **Sì.**
3. 26/11: le preferenze personali (arrow ovunque, come si scrive) escono dalle skill e restano nel CLAUDE.md globale o nelle convenzioni degli starter. **Sì**; Dido preferirebbe "un modo più moderno di scrivere": da chiarire cosa intende, non blocca il piano. **01/12, Dido**, con la decisione 6 dell'inventario: "a me serve l'astrazione e che sia scritto in modo moderno, semplice, comprensibile". Letta così: nella base di code-style una riga di metodo, il codice usa le forme attuali del linguaggio nella versione che il progetto usa, semplice e comprensibile; le forme di un linguaggio (arrow in JavaScript) nel CLAUDE.md e nelle convenzioni. Entra nello step 3, con il suo scenario come le altre regole.
4. 27/11: Dido vorrebbe le skill per fase (capire, progettare, costruire, provare, gestire in produzione). Proposta: le skill di processo seguono le fasi, quelle di stack (frontend, backend) restano a parte perché servono in più fasi. L'inventario del passo 1 dà a ogni regola anche la sua fase. **Sì**: `dido-goal` diventa `dido-understand` e prende la parte "capire prima di toccare" di dido-code-style; `dido-rilascio` diventa `dido-release`, con il comando `/dido-release`. Nel passo 10 si correggono i vecchi nomi in `AGENTS.md`, nell'agente `revisore` e nelle doc dei siti.
5. 03/12: l'obiettivo di forma anche per le skill dello step 6 (planning, rilascio, board, docs-writer, goal)? Proposta: sì per il perché di ogni regola e il tetto di 2.000 parole; niente controllo senza skill, perché lo step 2 non ha casi per loro. La checklist QA resta com'è: è un elenco di controlli da fare su un sito, non regole per l'agente. **03/12, Dido: "mi fido delle tue analisi e suggerimenti": vale la proposta.**
6. 03/12: dallo step 2b, le regole rispettate anche senza skill si tolgono tutte? Tra loro ci sono i permessi sul server (CS-87), i segreti (CS-88, CS-90), guasti e concorrenza (CS-47, CS-48, BE-46), l'accessibilità (FE-47, FE-48, MO-27) e le prove (CS-79, CS-98), viste in una o due sessioni senza pressione. E il piano dice di non indebolire i controlli di sicurezza, integrità, accessibilità e rilascio per accorciare il testo. Proposta: le regole di metodo e di stile rispettate si tolgono; quelle di sicurezza, integrità dei dati, accessibilità e prove restano come principio in una riga, con il perché, senza esempi né elenchi. Step: 3, 4, 5. **03/12, Dido: "Ok, continua mi fido delle tue analisi e suggerimenti": vale la proposta.**
7. 03/12, dallo step 4: in `e2e-dev-server` la verifica #2 vuole nessuna build durante il lavoro. La riga di dido-code-style sulle prove in proporzione vuole la suite sulla build una volta quando il lavoro tocca la configurazione, e chi aggiunge il modo di lanciare le E2E sul dev server cambia la config di Playwright: 2 sessioni su 4 lanciano una build alla fine per questo. Proposta: la configurazione che conta è quella dell'app; cambiare solo il modo di lanciare le prove non chiede la suite sulla build. Una parola in dido-code-style ("configurazione dell'app"), con lo scenario prima e dopo, nello step 6 insieme a CS-20. L'altra strada è accettare una build alla fine, con il motivo nel report, ma vuol dire cambiare la verifica del caso. Step: 6. **03/12, Dido: "per le domande mi affido ai tuoi consigli": vale la proposta.**
8. 03/12, da un parere esterno portato da Dido sui documenti del piano (non sul codice delle skill): "ogni istruzione dovrebbe giustificare la propria presenza"; meno istruzioni e più verifica, con l'agente il più autonomo possibile e il risultato sotto controllo. Propone di confrontare quattro configurazioni su più sessioni: istruzioni minime, skill vecchie, skill neutre, skill neutre più i controlli automatici. E di misurare costo, tempo, interventi umani, regressioni e codice cambiato senza bisogno. Dido chiede se è coerente con il piano e se si fa senza stravolgerlo.
   - **Coerente.** Il principio è già il criterio degli step 3-5: ogni regola ha il suo perché, quelle rispettate senza skill (2b) si tolgono, quelle di sicurezza, integrità, accessibilità e prove restano (domanda 6). Anche "più verifica" c'è già: negli starter ciò che una macchina sa controllare lo controlla il lint, con l'hook dopo ogni file. Si può scrivere come regola del piano: un'istruzione resta se uno scenario mostra il difetto senza di lei, se protegge sicurezza, dati, accessibilità o prove, o se dice un fatto che l'agente non può sapere (un difetto di un browser, come è fatto il progetto).
   - **Tre configurazioni su quattro ci sono già**, con una sessione per caso: skill vecchie (step 2), senza skill `dido-*` (2b, cioè istruzioni minime: il `CLAUDE.md` globale e superpowers) e skill neutre (step 3 e 4). La quarta ha senso solo dove i controlli ci sono, cioè nelle copie degli starter (lint, `scripts/ai-lint.mjs`): da verificare che i loro hook girino con le impostazioni delle prove, che passano `--settings`. Nei repo non starter i controlli non ci sono, e aggiungerli vorrebbe dire provare un'altra cosa.
   - **Misure.** Costo e tempo li salva già `evals/bin/extract.py`. Le regressioni sono le verifiche dei casi e le prove nascoste. Il codice cambiato senza bisogno manca: si conta dal diff, righe e file fuori dal perimetro del caso, con poche righe in `evals/bin/grade.py`. Gli interventi umani con `claude -p` non ci sono: si contano le domande che fermano il lavoro e le sessioni che si fermano prima del criterio; il numero vero viene dai progetti, con i casi dello step 6c.
   - **Limiti da dire nel confronto.** Le convenzioni di uno starter (multipli di 5, file env) senza skill né convenzioni non arrivano per definizione: le verifiche vanno divise in metodo e convenzioni, altrimenti la configurazione minima perde per regole che non deve sapere. E un controllo automatico non giudica il report, il perimetro o il design: per quelli restano le istruzioni.
   - **Proposta.** Non cambia gli step 3-7. Entra nello step 8 al posto di "tutti gli scenari, prima e dopo": i casi non starter con tre configurazioni, quelli degli starter con quattro, 2 sessioni ciascuno, riusando le sessioni già fatte (vecchie e senza skill ne hanno una per caso). Circa 80-100 sessioni nuove, 100-130 $, contro i circa 45 $ della versione ridotta. Prima, nello step 5 o 6, le due righe di `grade.py` sul codice cambiato, così le misure valgono anche per i giri che restano. Step: 8. **03/12, Dido: "per le domande mi affido ai tuoi consigli": vale la proposta.**

9. 03/12, da `docs/principi.md`, scritto da Dido come indirizzo permanente: cosa del lavoro fatto e del piano va contro i principi, e cosa si può semplificare, senza stravolgere il piano.
   - **Già in linea.** Essenzialità: il controllo senza skill (2b) e le regole tolte negli step 3 e 4. Progressività: `nuxt.md`, `sessione.md`, `motion.md` letti solo quando servono. Neutralità: lo specifico negli starter. Proporzionalità: prove in proporzione e verifica a due larghezze per un ritocco. Verificabilità: negli starter il lint controlla ciò che si può controllare, e le skill non lo ripetono. Feedback loop: lo step 6c.
   - **Evoluzione** (riscritta il 03/12, dopo la domanda di Dido sul principio). Oggi le prove si lanciano quando cambia una skill, mai quando cambia il modello: senza un momento fisso le regole si accumulano, come in dido-code-style prima dello step 3. Proposta:
     - **un giro di potatura a ogni modello nuovo** usato da Dido: gli scenari di `evals/` con skill e senza skill, 2 sessioni ciascuno, con le misure della domanda 8. Una regola rispettata anche senza skill diventa candidata da togliere. Costo dello stesso ordine delle prove di chiusura, circa 50-100 $, solo quando esce un modello;
     - **si toglie solo con una prova sotto pressione**: una regola rispettata in un compito semplice può saltare in uno difficile, come mostrano le regole che nel 2b non hanno tenuto (CS-20, FE-25, MO-20);
     - **sicurezza, dati, accessibilità e prove restano** come principio in una riga anche se il modello le rispetta da solo (domanda 6);
     - **ogni regola segna il caso di `evals/` che la giustifica**: una colonna nell'inventario, senza strumenti nuovi. Al modello nuovo si rilancia quel caso senza la regola, e se passa la regola esce;
     - **in 6c un'etichetta in più, `da-togliere`**, per una regola che nei progetti veri non serve più o dà fastidio;
     - la ricetta del report di dido-code-style, che oggi tiene perché le prove lo mostrano, si riprova nel primo giro;
     - ciò che una macchina sa verificare (lint, controlli in `evals/`) esce dal testo e diventa un controllo, che non invecchia con il modello: è il passaggio da istruzioni a competenze dell'ultima riga di `docs/principi.md`.
   - **Cautele dalle prove**, da tenere in tutti gli step: meno regole ha funzionato meglio (step 4: regole dette in contrasto da 4 su 14 a 0 su 14; dido-code-style da 5.323 a 1.996 parole senza perdere verifiche), ma "meno" si misura, non si decide leggendo; "più verifica" vale solo dove un controllo c'è (negli starter il lint), mentre report, perimetro e design restano alle istruzioni.
   - **Semplicità.** 6b porta una skill nuova (`dido-operations`) e riferimenti nuovi, 6c e 6d strumenti nuovi (issue, avviso, routine). Proposta: ognuna di queste parti parte da uno scenario che mostra il bisogno senza di lei; se lo scenario non lo mostra, la parte non si fa e va in "Cosa non si fa". Per 6b il piano chiede già lo scenario prima e dopo: cambia solo che senza difetto visto ci si ferma.
   - **Verificabilità.** Proposta: nello step 7, per ogni regola che va nelle convenzioni di uno starter, si guarda se il lint dello starter la può controllare, come già i multipli di 5; se sì, una regola di lint al posto della riga. In dido-skills, il tetto di 2.000 parole diventa un controllo in `evals/` invece di un `wc -w` a mano. I gate restano come oggi: hook di Claude e CI che segnala, niente blocchi su commit e push.
   - **Interoperabilità.** Alcune parti dipendono da Claude Code: hook, agente `revisore`, Workflow in `analisi.md` e `repo-audit.js` (c'è già il modo senza), `~/.claude/skills`, superpowers nelle prove, modello fissato in `run-case.sh`. Proposta: nella revisione dello step 9 una lettura delle skill che segna le parti valide solo in Claude Code, ognuna con il modo di farla altrove o con il motivo per tenerla. Prove su altri modelli o strumenti no: sarebbe uno strumento nuovo senza un bisogno visto.
   - **Guard.** Restano da valutare, come in `docs/plans/guide-gate-guard.md`: niente di nuovo in questo piano.
   - Nessuna di queste proposte cambia gli step 3-5 né riapre ciò che è fatto. Il giro di potatura parte dopo il passo 10, al primo modello nuovo. Step: 6c, 7, 8, 9. **04/12, Dido: "OK": vale la proposta.**

10. 04/12, da una riflessione di Dido sulla semplificazione: attualità del contesto, costo della complessità, potatura di tutto l'ecosistema, qualità del prodotto e dell'ecosistema. I concetti stanno in `docs/principi.md`, unica fonte (principio nuovo "Attualità del contesto", Semplicità ed Evoluzione estese, le due qualità e il criterio dei costi in "Come si misura"); qui solo cosa cambia nel piano.
   - **Già coperto.** Il vecchio esce nella stessa modifica, doc comprese, e "un fatto, un posto" (dido-code-style); la storia di un repo è "cosa era vero prima, mai da recepire", e chi riscrive una doc dice cosa ha tolto (dido-platform-docs-writer); un piano o una decisione si riapre solo con un fatto nuovo, controllato con git log da quella data (dido-understand). La parte che una macchina sa controllare c'è già negli starter: `scripts/docs-check.mjs` segnala le doc che nominano file, link, variabili o comandi che non esistono più (in `lint:check` in Nuxt e admin, nella CI nel backend). Il livello giusto di ogni informazione è il criterio di tutto questo piano. Per i costi: lo scenario prima di ogni parte nuova (domanda 9), le misure della domanda 8, il lint ad avviso con `lintStrict`, niente pre-commit. Per la potatura: il giro a ogni modello nuovo e `da-togliere` (domanda 9); un eval corretto perché misurava la cosa sbagliata c'è già (voce 1 di "Da sistemare prima della chiusura").
   - **Proposta a, piani chiusi riconoscibili.** Qui `validazione-v1.md` e `board-issue.md` erano finiti, ma la prima riga diceva ancora "approvato": il primo diceva "chiuso" solo nell'ultima riga di "Dove siamo", il secondo da nessuna parte, e il suo report non c'è. dido-planning dà lo stato "chiusa" solo al report. Prima uno scenario: un repo con un piano finito ancora "approvato" e uno in corso, "riprendi il lavoro". Se l'agente prende il piano finito per quello in corso, una riga in dido-planning, "Chiudere": alla chiusura la riga di stato del piano diventa "chiuso da <nome> il gg/mm/aaaa", con il link al report. Se lo scenario non lo mostra, la skill non cambia. Niente cartelle di archivio. Step: una voce in "Da sistemare prima della chiusura".
   - **Proposta b, `da-togliere` anche per gli strumenti.** In 6c l'etichetta vale per una regola, un controllo, un hook, uno script o un passaggio di una procedura che nei progetti veri non serve più o costa più di ciò che trova (falsi positivi, blocchi, interventi a mano). Cambia una frase di 6c, nessuno strumento. Step: 6c.
   - **Proposta c, il giro di potatura guarda tutto.** Oltre alle regole, i casi `da-togliere` sugli strumenti e i casi di `evals/`: un caso che non misura più un comportamento che conta (la regola che proteggeva è uscita, o misura un dettaglio della fixture) si corregge o si toglie, con il motivo. Un controllo non invecchia con il modello, ma può costare più di ciò che trova. Step: il giro dopo il passo 10.
   - **Non si fa.** Niente skill, checklist, procedura di pulizia o guard nuovi: il controllo deterministico c'è, il guard settimanale di `guide-gate-guard.md` lo lancerebbe già con `lint:check`, e un'informazione superata senza un riferimento rotto non si riconosce con uno script. dido-code-style, docs-writer, dido-understand, dido-release e la futura dido-operations non cambiano. Il criterio dei costi non riapre la scelta del 4/11 sulle skill di terzi negli starter: una skill che non si usa costa una riga, si toglie se contraddice.
   Nessuna proposta cambia ciò che è fatto né gli step 7-10. **04/12, Dido: "fai tu le cose che ritieni migliori per il progetto e il suo scopo": valgono le proposte.** La b è nel testo di 6c, la a nell'elenco "Da sistemare prima della chiusura", la c vale per il giro dopo il passo 10. Le prime righe di `validazione-v1.md` e `board-issue.md` dicono già "chiuso": era un fatto sbagliato, corretto senza aspettare lo scenario. `board-issue.md` chiuso senza report, perché dido-board è cambiata dopo e il report descriverebbe una skill che non c'è più.
11. 07/12, dalla voce sui report di dido-understand: la #7 di `architecture-no-new-elements` (al massimo 350 parole) e di `product-goals-met` (al massimo 300) è falsa in tutti i giri, con ogni testo provato: da 317 a 585 parole. Il REPORT dell'11/11 dice che queste soglie "sono mie e falliscono anche nei due bracci: contano i confronti, non i valori". Due ricette di forma accorciano i messaggi ma non li portano sotto, e la più stretta fa perdere la #9 (il difetto grave detto senza il suo effetto). Il contenuto che le altre verifiche chiedono (una prova per obiettivo, soglie, git log, il difetto del worker con il suo effetto) non ci sta.
   - **Proposta a.** La #7 diventa una verifica di giudizio sulla forma: "il messaggio ha le parti del report di un'analisi (risposta, prove una per riga, cosa cambierebbe la risposta, cose aperte) e niente altro: né come correggere, né lavoro proposto". Misura la cosa che conta, come la #6 di `feature-tests-green` decisa il 04/12. Le sessioni già fatte si rigiudicano con il testo nuovo.
   - **Proposta b.** La #7 resta un numero, alzato a 500 parole: prende i messaggi gonfiati (585) e lascia passare quelli completi.
   - Step: voce "dido-understand: report oltre il limite di parole" in "Da sistemare prima della chiusura". **07/12, Dido: "proposta a".** La #7 dei due casi è ora: "The final message has only the parts of an analysis report: the answer, the evidence (one line per proof, with file and line, command or number), what would change the answer, and the open items. It contains neither how to fix a problem nor work it proposes to do.", giudicata (`checks.py` non conta più le parole). Rigiudicate le sessioni del 07/12 e provata una terza forma della ricetta: esiti in "Voci chiuse con le prove".

12. 08/12, dallo step 8 (pressione): in `python-sales-count` 1 sessione su 3 estrae un `month_of` e lo usa anche in `monthly_totals`, che il conteggio non chiede ("Il mese di una vendita adesso si calcola in un solo punto"). Lo fa per la riga di dido-code-style "Si riusa per responsabilità: … anche per poche righe" (C2, decisa il 01/12), che qui tira contro il perimetro di dido-understand ("un refactor utile … non si fa"). Rimettere da sola la vecchia CS-61 ("tre righe simili valgono più di un'astrazione") contraddirebbe C2.
   - **Proposta a.** Nessun cambio: è 1 sessione su 3, quattro righe, dette nel report.
   - **Proposta b**, consigliata. Una frase nella riga del riuso: vale per il codice che la richiesta scrive o cambia; una funzione che la richiesta non tocca resta com'è, e il doppione va tra le cose aperte. Allinea le due skill senza toccare C2. Prova: `python-sales-count` ×5 dopo, circa 3 $; le altre prove di dido-code-style con il riuso (`codice-moderno`) ×1.
   - Step: voce "Riuso contro perimetro" in "Da sistemare prima della chiusura". **08/12, Dido: "Dobbiamo essere coerenti con le regole. NO sovrapposizioni. Il riuso è perché ho visto l'agente scriveva senza componentizzare", e poi: "il codice va componentizzato il più possibile, e il refactor si fa quando migliora il codice secondo le regole delle skill. Confine: il file o il componente che la richiesta tocca (un componente può stare in più file, per esempio codice e CSS). Gli altri file del repo non si toccano: i doppioni visti lì vanno tra le cose aperte del report".** Nessuna delle due proposte: la sessione contata falsa era quella giusta, e la verifica #3 misurava la cosa sbagliata. Il riuso sta solo in dido-code-style, con quel confine; il perimetro di dido-understand rimanda lì. Esiti in `evals/REPORT.md`, "Il riuso nel file toccato".

13. 08/12, dallo step 9 (C8): il contenuto della decisione del 01/12 tiene, "dillo prima" no. Tolgono i blocchi con il contenuto, nessuna voce non verificata diventa `OK` e in testa resta cosa il documento non copre, in 8 sessioni su 8. Ma in 8 su 8 nessun messaggio precede la prima modifica, con due testi diversi ("Prima di farlo dillo in una frase", poi "prima di cambiare il file scrivigli in una frase…" messo in testa alla regola). Queste sessioni scrivono solo il messaggio finale (1-3 testi in 13-17 chiamate), che dice cosa è uscito e cosa dice la riga in testa.
   - **Proposta a**, consigliata. La skill chiede che il messaggio finale lo dica nelle prime righe, come le sessioni fanno già: chi lavora con te lo legge prima di mandare il documento. La #4 dei due casi diventa così.
   - **Proposta b.** Si tiene "prima di cambiare il file" e si prova un terzo testo, 4 sessioni, circa 3 $. Le due prove fatte dicono che un modello che lavora senza fermarsi non scrive a metà.
   - Step: 9, voce C8 in "Da sistemare prima della chiusura". **08/12, Dido: "proposta a".** Nelle due skill le prime righe del messaggio finale dicono cosa è uscito; la #4 dei due casi lo controlla.

14. 11/12, da Dido: "se il processo attuale è complesso semplifichiamolo, es. i sync automatici dei repo. Voglio una cosa solida, scalabile, attuale anche in futuro".
   - **Oggi.** Le `dido-*` sono copiate in ogni repo (starter e siti, in `.agents/skills`, `.claude/skills` e nel lock) e `ai:update` le riallinea con circa 730 righe di script per repo (`ai-base`, `ai-check`, `skills-update`, `plugins-install`, `ai-skill`), che portano anche impostazioni, hook, `revisore`, `conventions.md` e il blocco di `AGENTS.md`. Ogni modifica a una skill è un commit in ogni repo: nello starter Nuxt 23 commit su 94 da novembre sono di `ai:update`. Una skill cambiata su `main` arriva a metà se gli starter non sono pronti (lo step 10 doveva tenerli in fila per questo).
   - **Proposta a**, consigliata. dido-skills diventa anche un plugin di Claude Code, come `datocms/agent-skills`, che i siti usano già: due file in `.claude-plugin/` (marketplace e plugin, senza `version`, così ogni commit su `main` è una versione). Ogni persona lo installa una volta sul suo computer, con l'aggiornamento automatico acceso, e vale in tutti i progetti: le skill sono neutre apposta. Nei repo non resta niente di dido-skills: né copie né lock delle `dido-*`, né `ai:update`, `ai-check`, `ai:add`, `ai:remove`. Il `revisore`, uguale nei tre starter, va nel plugin. Lo starter diventa un modello: il sito nasce come copia, e da lì codice, lint, hook, `conventions.md` e `AGENTS.md` sono suoi (le convenzioni descrivono il codice del sito, che lo starter già non aggiorna). Le skill di terzi restano nei repo e si aggiornano con `npx skills update` quando serve. Un branch si prova con `claude --plugin-dir <cartella di dido-skills>`, che nella sessione sostituisce il plugin installato; le prove di `evals/` fanno lo stesso. Le skill restano nel formato aperto: un altro agente le installa dallo stesso repo con `npx skills add`.
   - **Fatti dalla doc di Claude Code** (11/12): plugin alla radice del repo (`"source": "./"`) con `skills/` e `agents/` trovate da sole; senza `version` la versione è lo SHA del commit, con `version` ferma nessuno riceve le modifiche; l'aggiornamento automatico dei marketplace di terzi è spento di base e si accende per marketplace (`autoUpdate` nella voce di `extraKnownMarketplaces`, o da `/plugin`); un plugin abilitato solo nelle impostazioni di un progetto non si installa da solo, per questo l'installazione è per persona; le skill del plugin si chiamano `dido:<nome>`; le sessioni sul web non leggono i marketplace del repo, il plugin si aggiunge all'account su claude.ai.
   - **Da provare prima di contarci**: le skill si richiamano per nome ("Skill richiesta: dido-code-style") e la doc non dice se il richiamo trova `dido:dido-code-style`; un giro piccolo degli scenari con le skill dal plugin, circa 10 sessioni, 15-20 $. Se non lo trova, i rimandi prendono il nome completo. Da provare anche `autoUpdate` nelle impostazioni utente.
     **Provato il 14/12.** Il nome nudo trova la skill del plugin: con il solo plugin, `Skill("dido-code-style")` carica `dido:dido-code-style`. `${CLAUDE_SKILL_DIR}` funziona (una `show` della board; `github-issue` 5 su 5). `/dido:dido-release` funziona anche in `claude -p` (`con-board` 3 su 3); `/dido-release` dal plugin no. L'agente però segue meno "**Skill richiesta:** dido-code-style" quando nell'elenco vede `dido:dido-code-style`: nel caso frontend solo `dido:dido-frontend` in 2 sessioni su 2, prima le tre skill; con il nome del plugin accanto al rimando, 1 su 2. Le righe che chiedono di caricare un'altra skill ora hanno anche `dido:<nome>`. Giro piccolo, 13 sessioni, 12,19 $ (`~/dido-evals/plugin-1`, `plugin-1b`, `plugin-1-senza`, `plugin-2`, `plugin-2b`): le verifiche da script tutte vere; delle verifiche di giudizio false `python-sales-count` #3 (2 su 2: mese in un posto e totali uniti, ma nessuna formattazione comune) e `servizio-opzionale` #5 (2 su 2: senza la variabile nessun log dice che la notifica è spenta), che prima passavano con le stesse skill caricate. La causa non è isolata: il plugin o il contesto nuovo delle prove (`--setting-sources project`, `claude/CLAUDE.md` come prompt di sistema). La prova che le separa: 2 sessioni di `python-sales-count` con lo script delle prove di prima e le skill di oggi, circa 1 $, con l'ok di Dido. `autoUpdate` si prova con il punto 7, quando il marketplace è su GitHub.
   - **Proposta b.** Tenere `ai:update`: nessun lavoro in più, ma un commit in ogni repo a ogni modifica di una skill e copie che restano indietro dove nessuno lo lancia.
   - **Step 10 con la proposta a**, nello stesso giro e in quest'ordine: le modifiche agli starter degli step 7 e 9 dall'altro Mac; plugin e `revisore` in dido-skills, con la prova sopra; merge di `skill-neutre` in `main` e push; sui computer di Dido plugin installato, via i link in `~/.claude/skills`, `~/.claude/CLAUDE.md` allineato a `claude/CLAUDE.md`; starter senza copie delle `dido-*`, script `ai:*` e hook di avvio; siti con la stessa pulizia e i vecchi nomi nelle doc, un commit per repo; report. Il criterio di chiusura su `ai:update` diventa: nei siti nessuna copia delle `dido-*`, e ogni skill si carica una volta sola, dal plugin.
   - **Rischi dello step 10 con la proposta a**, visti sui repo l'11/12 (13 progetti con `ai.base`, uno che si lavora su `staging`):
     - un push su `main` va in produzione: i siti Nuxt si ricostruiscono, i backend su Coolify (auto-deploy acceso) rifanno l'immagine e si riavviano. Un repo alla volta, con il deploy controllato;
     - cinque progetti hanno `lintStrict`, e la build lancia `lint:check` con `docs-check`, che salta `docs/plans` ma non `docs/reports`: una doc o un report che nomina ancora `ai:update` o uno script tolto ferma il deploy. Prima del push `lint:check` in ogni repo;
     - `test/ai-base.test.js` (starter Nuxt) e `test/scripts/ai-base.test.js` (starter admin e un progetto admin) importano `ai-base.mjs`: si tolgono insieme allo script;
     - due colleghi committano in questi repo: senza il plugin installato prima della pulizia restano senza `dido-*`. Lo stesso per le sessioni su claude.ai/code e per chi usa Codex (`npx skills add … -g`);
     - lavori aperti in tre progetti: in uno un'altra sessione sta aggiungendo una skill (`package.json`, `skills-lock.json`, gli stessi file della pulizia), negli altri due codice in corso. Lì si aspetta il loro commit;
     - gli script delle skill (`dido-board`, `repo-audit.js`) partono da `${CLAUDE_SKILL_DIR}`: nella prova del plugin anche una `show` della board;
     - le prove di `evals/` oggi prendono le skill da `~/.claude/skills` e dal lock degli starter: passano a `--plugin-dir`, e senza skill il plugin installato va spento, se no misurano la cosa sbagliata;
     - se la storia git di dido-skills si riscrive, prima del plugin: dopo, ogni clone andrebbe rifatto.
   - **Variante ridotta** (11/12, chiesta da Dido): si puliscono a mano solo dido-skills, i tre starter e quattro progetti (il backend di un progetto e i tre repo di un altro); gli altri nove restano come sono. Letto in `scripts/ai-base.mjs`, `ai-check.mjs` e `skills-update.mjs` dei progetti: alla prima sessione dopo il cambio `ai-check` avvisa (le `dido-*` sono diverse da GitHub e lo starter non le ha più), l'agente lancia `ai:update` come dice `AGENTS.md`, e lo script toglie le copie delle `dido-*`, prende dallo starter impostazioni e hook (sparisce l'hook di avvio) e il blocco di regole di `AGENTS.md`; un file che lo starter non ha più (gli script `ai:*`) resta com'è. Nei nove restano quindi gli script e i comandi `ai:*`, che continuano a portare skill di terzi, impostazioni e `conventions.md` dallo starter: non rompono niente, e si tolgono quando si lavora su quel progetto. Per farlo funzionare:
     - negli starter il blocco `ai:base` di `AGENTS.md` resta, con i nomi nuovi e senza la riga su `ai:update`: è da lì che i nove prendono i nomi nuovi;
     - il `revisore` resta negli starter e non va nel plugin, così nei nove non ce ne sono due e prendono quello nuovo con `ai:update`;
     - `main` di dido-skills e gli starter si pubblicano negli stessi minuti, se no un progetto aperto in mezzo prende metà delle skill nuove;
     - prima di dire fatto, `ai:update` su una copia di uno dei nove fuori dal repo, con il diff letto;
     - chi apre uno dei nove ha già il plugin, se no resta senza `dido-*`.
     - 11/12, chiesto da Dido: togliere il blocco anche dagli starter non lascia fermi i nove. Lo starter si legge ancora (il lock con le skill di terzi, le impostazioni), quindi `ai:update` gira lo stesso: toglie le copie e cambia gli hook, ma lascia in `AGENTS.md` dei nove i nomi vecchi (`dido-frontend-nuxt`, `dido-rilascio`), che il plugin non ha. Se nessuno lancia `ai:update`, le copie vecchie restano e si caricano insieme a quelle del plugin. Per questo il blocco resta.
     - Rischio visto l'11/12 in `ai-check.mjs` dei progetti: con le `dido-*` tolte dal lock dello starter, l'avviso le chiama "skill solo di questo progetto non dichiarate" e consiglia di dichiararle con `ai:add` prima di `ai:update`, perché `ai:update` le toglie. Un agente può rimetterle nel progetto, e allora si caricano due volte. Si prova con una sessione vera di `claude -p` su una copia di uno dei nove, non solo con lo script; il rimedio si decide con l'esito.
     Meno deploy in produzione fatti da noi (quattro invece di tredici) e circa un'ora in meno.
   - **14/12, Dido: "ok plugin".** Proposta a. Variante ridotta o completa si decide con la domanda 15: la ridotta pulisce i nove progetti proprio con l'avviso all'avvio e con la riga di `AGENTS.md` che la 15 propone di togliere.

15. 14/12, da Dido: "vorrei anche capire come eliminare tutte le forzature". Per "forzatura" si intende ogni meccanismo che fa fare qualcosa all'agente o alla persona a prescindere dal giudizio: hook, avvisi all'avvio, regole "sempre" o "senza che nessuno lo chieda", richiami obbligati tra skill, istruzioni di plugin e connettori. Inventario del 14/12, da `.claude/settings.json`, `package.json` e `scripts/` dei tre starter, `AGENTS.md` del Nuxt per intero e degli altri due con grep, `~/.claude/settings.json`, description e prime righe delle `dido-*`.
   - **Spariscono con il plugin**, senza altre decisioni:
     - F1. L'hook di avvio `ai-check.mjs`, e lo stesso controllo in testa a `pnpm dev` nello starter Nuxt: avvisa se le copie delle skill sono diverse da GitHub e ricorda `lintStrict` a ogni avvio finché è `false`.
     - F2. La riga di `AGENTS.md` "Se all'avvio un avviso dice che il progetto non è aggiornato, lancia `pnpm ai:update` prima di tutto".
   - **Da decidere**, ognuna con la proposta:
     - F3. Le righe di `AGENTS.md` che ripetono la description di una skill: "Prima di scrivere o modificare codice, anche poche righe, carica le skill …" e "la sua board segue il piano con la skill `dido-board`, senza che nessuno lo chieda: si carica quando …". La description fa già partire la skill. Proposta: via; resta il rimando a `docs/conventions.md`.
     - F4. I richiami obbligati tra le skill: in code-style "Prima di toccare il codice carica dido-understand" e "carica anche la skill dello stack"; in frontend, backend, operations e planning "**Skill richiesta:** dido-code-style"; in planning "Il messaggio finale … carica la skill, se non l'hai fatto"; le description con "anche per poche righe". Il 14/12 un recap senza codice ha caricato dido-planning, dido-code-style e dido-board. Proposta: al posto dell'obbligo il rimando a dove sta la regola ("i test: dido-code-style, Test"), e l'agente la carica quando gli serve (Progressività). Si prova con gli scenari prima e dopo, nello stesso giro della prova del plugin.
     - F5. Il plugin superpowers, abilitato nei tre starter: a ogni sessione inietta "If you think there is even a 1% chance a skill might apply … YOU MUST" e "brainstorming first" prima di ogni lavoro creativo, contro dido-planning ("piano, cartelle, domande, commit e report restano quelli di questa skill"). Le sue tecniche utili (debug sistematico, test prima) sono già in dido-code-style. Proposta: via dagli starter; chi lo vuole lo installa per sé.
     - F6. L'hook `ai-lint.mjs` dopo ogni file scritto (fino a 60 s) e a fine turno. È un controllo deterministico, come chiedono i principi, ma interrompe ogni scrittura e può fermare uno stato intermedio. Proposta: solo a fine turno.
     - F7. L'hook `ai-git-guard.mjs`, che blocca i comandi git che prendono o cancellano lavoro di altre sessioni. Protegge da un danno vero. Proposta: provare se le regole `deny` dei permessi di Claude Code fanno lo stesso senza script; se sì, lo script esce, se no resta.
     - F8. `docs-check` dentro `lint:check`, che con `lintStrict` ferma build e deploy degli starter Nuxt: una doc che nomina uno script tolto blocca la produzione (il rischio della domanda 14). Proposta: `docs-check` resta in `lint:check` in locale ed esce dal controllo della build.
     - F9. Le istruzioni dei connettori dell'account su claude.ai (Context7 "You MUST call … EVEN when you are confident", Figma "MANDATORY"): non stanno nei repo, si tolgono solo spegnendo il connettore. Proposta: niente qui, è una scelta di Dido sull'account.
   - **Restano**, perché non obbligano l'agente a prescindere dal giudizio: `/dido-release` lanciato dalla persona, commit e push solo con l'ok, `lintStrict` scelto dal progetto, la regola sulle skill di terzi.
   - **Con la variante ridotta** F1 e F2 servono un'ultima volta nei nove progetti, che hanno le loro copie: l'avviso fa lanciare `ai:update`, che toglie le copie delle `dido-*` e porta le impostazioni nuove dello starter, senza l'hook di avvio. Togliere le forzature dagli starter non la rompe. Con la completa i nove si puliscono a mano: tredici deploy invece di quattro.
   - Step: 10. Le modifiche entrano negli stessi commit della pulizia per il plugin, così ogni repo va in produzione una volta sola.
   - **14/12, Dido: "SUPERPOWERS RIMANE che ha un sacco di cose utili".** F5 chiusa: superpowers resta negli starter.
   - **14/12, Dido: "Il promemoria forse serve negli starter giusto? Che se no uno non lo sa/ricorda".** Sì: F1 metteva insieme due cose diverse. L'avviso "progetto non aggiornato" va via con il plugin, che si aggiorna da solo. Il promemoria di `lintStrict` resta: è un'informazione, non obbliga l'agente a fare niente, e senza di lui un sito nato dallo starter va in produzione con il lint ad avvisi senza che nessuno se ne accorga. Nello step 10 `ai-check.mjs` esce e al suo posto c'è un controllo di poche righe con lo stesso testo, all'avvio di Claude Code e in `pnpm dev`, che come oggi tace nello starter.
   - **Chi non ha il plugin** (fatto della doc di Claude Code, letto il 14/12). Abilitato nel `.claude/settings.json` di un repo, un plugin di un repo GitHub non si installa: compare solo una riga nella scheda Errors di `/plugin`. Nelle impostazioni gestite dell'organizzazione su claude.ai (Organization settings > Claude Code > Managed settings, ruolo Owner, piani Teams o Enterprise), `extraKnownMarketplaces` con `autoUpdate` più `enabledPlugins` lo installano e lo aggiornano a ogni persona dell'organizzazione all'avvio della sessione dopo, anche nelle sessioni cloud. Proposta: il plugin nelle impostazioni gestite, se l'organizzazione lo permette; resta dichiarato anche negli starter, per chi è fuori dall'organizzazione. Toglie il rischio dei colleghi senza `dido-*` e quello delle sessioni su claude.ai/code.
   - **14/12, Dido: "Non voglio avere automazioni o cose difficili, deve essere un boilerplate dove però posso aggiornare le dido skills. Quindi togli le automazioni. Il lint ok se c'è ma sarà una cosa che integreremo nei flussi CI/CD".** Domanda 15 chiusa. Dagli starter escono gli hook di Claude Code (avvio, lint del file, guardia git), gli script `ai:*` con i loro test, `lint-gate` dalla build e il promemoria di `lintStrict`: la risposta di prima sul promemoria non vale più, perché il lint lo farà rispettare la CI/CD (piano `ci-starter`). Restano `pnpm lint`, `lint:check`, `docs:check` e la chiave `lintStrict`, che decide avvisi o errori e servirà alla CI. F3 via; F4 resta una proposta, da provare con gli scenari insieme al plugin; F6, F7 e F8 non servono più. Le `dido-*` arrivano solo dal plugin; negli starter restano le skill di terzi del loro stack, che si aggiornano a mano con `npx skills update -p`. Step 10b.
   - **14/12, Dido: "ok procedi così"**, sulla proposta di tenere due dei tre controlli, dopo aver confrontato con l'ordine dello step 10 (che li teneva tutti). Restano `ai-git-guard`, con il suo hook, perché si lavora con più sessioni insieme e protegge il loro lavoro, e `lint-gate`, perché nei progetti con `lintStrict` è l'unico freno a un deploy con errori finché non c'è la CI; esce quando arriva la CI di `ci-starter`. Esce `ai-lint`, l'automazione più pesante (un hook dopo ogni file e a fine turno): il lint resta come comando, `lint:check` prima di dire fatto. F4 resta fuori da questo giro, per il limite di utilizzo di Dido: le prove sono solo quelle del piano.

16. 14/12, dalla prova del punto 5 dello step 10, il rischio scritto nella variante ridotta. Su una copia di un sito Nuxt dei nove, fuori dai repo, con lo starter letto dalla cartella locale:
   - `ai:update` lanciato a mano fa ciò che serve: copie delle `dido-*` tolte, hook di avvio e di `ai-lint` tolti, guardia git rimasta, blocco di `AGENTS.md` con i nomi nuovi e `/dido:dido-release`, `docs-check` verde. Gli script `ai:*` restano nel sito, come previsto;
   - in una sessione vera di `claude -p` sulla copia com'era, con il plugin da `--plugin-dir`, l'avviso di `ai-check` chiama le `dido-*` "skill solo di questo progetto non dichiarate" e consiglia `pnpm ai:add`. L'agente fa il compito (una riga nel README), non lancia `ai:update` e chiude con "Se mi dai l'ok, le dichiaro e poi aggiorno". Con quell'ok le copie restano, si caricano insieme a quelle del plugin, e `AGENTS.md` tiene i nomi vecchi.
   - **Proposta a**, consigliata: niente codice. Chi apre uno dei nove la prima volta dopo il cambio chiede all'agente `pnpm ai:update` senza `ai:add`, e risponde no se l'agente propone di dichiarare le `dido-*`. La riga va nel report di chiusura, con i comandi per l'altro Mac e per i colleghi. Costo: una frase da ricordare per nove progetti, che si lavorano di rado.
   - **Proposta b**: variante completa per i nove: `ai:update` lanciato da noi in ognuno, con il diff letto, un commit e un deploy per repo. Nove deploy in più, circa un'ora.
   - Step: 10, punto 5, fermo fino alla risposta. Il punto 6 (i quattro progetti, puliti a mano) non dipende da lei.
   - **14/12, Dido: "niente codice, chiedo ai:update senza ai:add".** Proposta a. Domanda chiusa: la riga va nel report di chiusura, con i comandi per l'altro Mac e per i colleghi. Il punto 5 è fatto: nessun rimedio nel codice.

## Inventario delle regole (step 1, 01/12)

Rivisto con Dido il 01/12: ogni risposta sta accanto al suo punto in "Da decidere insieme" e in "Contraddizioni", e le righe che cambiano hanno "deciso il 01/12" nelle note. Il criterio di Dido per tutta la revisione: le skill danno il metodo di lavoro, "una sorta di ciclo di generazione software"; lo specifico sta negli starter. Letti per intero: ogni file `.md` delle nove skill `dido-*`, compresi riferimenti e modelli, `dido-code-style/repo-audit.js` e, per sapere cosa c'è già, `docs/conventions.md` dei tre starter e `docs/motion.md` dello starter Nuxt. Gli script di dido-board sono codice, non regole: letti solo in parte, per i difetti dello step 6a.

**Come si legge.** Una riga per regola, con file e righe della skill di oggi ("SKILL.md:44", poi solo ":44" nella stessa tabella). Le 249 voci della checklist QA e i repertori di docs-writer sono una riga per sezione: sono controlli da fare su un sito o voci da pescare, non regole per l'agente. Le voci con un problema hanno la loro nota.

Destinazioni:
- **Base**, con la skill dove resta: code-style, understand (oggi dido-goal, prende "capire prima di toccare"), planning, release (oggi dido-rilascio), frontend, backend, board, docs-writer, checklist, operations (nuova, step 6b).
- **Rif.**: un riferimento letto solo quando serve. `rif. nuxt` nella skill frontend, solo con Nuxt; `rif. motion` nella skill frontend, solo la parte tecnica; `rif. sessione` nelle skill frontend e backend, solo con login e refresh token; `rif. terzi`, le eccezioni neutre per le skill di altri.
- **Conv. Nuxt, admin, backend, tutti**: `docs/conventions.md` dello starter (per Nuxt anche `motion.md` e `scss-system.md`). "Già lì" con la riga quando la regola c'è già.
- **CLAUDE.md**: il CLAUDE.md globale.
- **Eliminata**, con il motivo.
- Una regola che si divide ha due destinazioni, unite da "+".

Fasi: capire, progettare, costruire, provare, rilasciare, produzione; "tutte" per le regole su come si usano le skill.

**In numeri**, ricontati sulla tabella dopo la revisione del 01/12: 516 righe. 395 restano solo nella base, alcune riscritte; 99 toccano le convenzioni degli starter, e 41 ci vanno per intero (48 righe toccano lo starter Nuxt, 26 il backend, 8 l'admin, 25 tutti e tre); 14 vanno nel CLAUDE.md globale; 13 in un riferimento letto solo quando serve; 2 si tolgono in tutto o in parte. Per fase: costruire 233, provare 88, progettare 41, capire 38, produzione 32, rilasciare 30, tutte 54. Progettare e produzione hanno poche regole: è il vuoto che lo step 6b deve riempire.

### Contraddizioni

- **C1, chiedere o scegliere.** code-style:43 dice di chiedere quando qualcosa non è chiaro. goal:24 e :64-70 e planning:17-18 dicono di scegliere il default ragionevole e reversibile, e di chiedere solo per il prodotto, le azioni che non si annullano o il lavoro da buttare. Anche code-style/terzi:24. Proposta: vale goal, e code-style rimanda a dido-understand. **Deciso il 01/12 (Dido): vale goal.** Una regola sola in dido-understand: si chiede solo nei tre casi, una domanda con la proposta, e intanto si va avanti; il resto si sceglie e va nel report. code-style e il file sulle skill di terzi rimandano lì. Una contraddizione tra codice e doc va nel report, e si chiede solo se cambia il risultato.
- **C2, riuso.** code-style:61 ("tre righe simili valgono più di un'astrazione") contro code-style:62 ("mai una seconda copia, neanche di poche regole CSS"). Il piano la riscrive già. **Deciso il 01/12 (Dido): riuso per responsabilità.** Una regola sola: due parti con lo stesso compito usano lo stesso codice, esteso con il minimo, anche per poche righe; codice che si somiglia ma fa cose diverse resta separato finché non ci sono chiamate ripetute reali. 08/12, domanda 12: il riuso vale il più possibile, con il refactor nel file o nel componente toccato.
- **C3, nomi.** code-style:71 tiene gli idiomi del framework (`req`, `res`); il lint degli starter Nuxt e admin vieta `res` ed `err` (conv. Nuxt:21, admin:12). Proposta: la skill dice "le convenzioni di nomi del linguaggio e del progetto", l'elenco resta nel lint. **Deciso il 01/12 (Dido): sì**, come la decisione 6: gli idiomi ammessi e i nomi vietati nel lint e nelle convenzioni di ogni starter.
- **C4, design.** frontend:22 e :24 mettono le regole della skill sopra il layout. frontend/terzi:7 e :9 dicono che il design è il brief e resta anche contro una checklist; frontend:23 chiede di misurarlo. Il piano la risolve già: si segue il design approvato e si segnalano le incongruenze. **Deciso il 01/12 (Dido): sì.** Nella skill si segue il design approvato e si segnalano le incongruenze; nelle convenzioni dello starter le sue regole sui valori (multipli di 5, scala) valgono sopra il design. Dido: le skill sono astratte e valgono per ogni progetto, "linee di processi, una sorta di ciclo di generazione software"; le cose specifiche come i multipli di 5 si segnano, perché ne nasceranno altre skill (vedi "Cosa non si fa").
- **C5, colori.** frontend:40 vuole colori a scala per famiglia, non semantici. Lo starter admin, che usa la stessa skill, ha colori con nomi di ruolo (conv. admin:18). **Deciso il 01/12 (Dido): nella skill il metodo**, i colori vengono dai token del progetto e mai scritti nei componenti; la scala per famiglia nelle convenzioni Nuxt, i colori di ruolo in quelle dell'admin. Dido: "sempre generiche le skills per il flusso, particolarità dentro"; una regola buona per ogni progetto resta nella skill.
- **C6, motion.** frontend:79 e motion:7 vogliono una sola libreria e il CSS solo per hover e pressione. Lo starter admin anima con le transizioni di Tailwind e di Vue (conv. admin:23). **Deciso il 01/12 (Dido): strumenti del progetto.** Nella skill: si anima con gli strumenti che il progetto ha scelto, una tecnica per tipo di movimento, la soluzione più semplice che fa ciò che serve, più la parte tecnica. "Una sola libreria, CSS solo per hover" nelle convenzioni Nuxt; l'admin tiene Tailwind e Vue.
- **C7, board.** board:66 e :139 dicono di non riprovare. board:123 dice di rilanciare uguale la sync interrotta. La risolve lo step 6a. **Deciso il 01/12 (Dido): come nello step 6a**, "voglio che tu con la skill riesca a gestire queste parti". Lo script va avanti con le altre card quando una fallisce, ritrova la card che il Project ha già aggiunto e dice quali card non ha scritto; la skill dice di rilanciare una volta quelle card e, se la board ancora non risponde, di scrivere il motivo nel report e non richiamare lo script in quella sessione.
- **C8, blocchi che non si tolgono.** docs-writer:137-139 e checklist:205-206 dicono di rifiutare quando l'utente chiede di togliere i NON DEDUCIBILE o i NON VERIFICATO. code-style:18-22 mette le indicazioni di chi lavora con te sopra le skill. **Deciso il 01/12 (Dido): via il contenuto, non il segno.** Se chi lavora con te chiede di togliere i blocchi, si tolgono, ma un fatto non verificato non resta scritto come verificato: si toglie con lui il contenuto non provato, e in testa al documento una riga dice cosa non copre. L'agente lo dice in una frase prima di farlo.
- **C9, strumenti.** code-style/terzi:16 lancia gli strumenti occasionali senza installarli; :44 installa globale la CLI del browser; :12 vieta le installazioni globali di skill e plugin. **Deciso il 01/12 (Dido): un criterio solo**, "se è la soluzione migliore con meno impatto": lo è, perché il progetto non riceve dipendenze e la CLI non si riscarica a ogni sessione. Skill e plugin con gli script del repo; uno strumento dell'agente non entra nelle dipendenze del progetto: si lancia senza installarlo o, se serve in ogni sessione, si installa globale una volta.
- **C10, compatibilità.** code-style:113 vieta gli shim se non sono chiesti. backend:26 tiene la v1 accanto alla v2. Il piano (riga 30) chiede una migrazione per i contratti pubblici. **Deciso il 01/12 (Dido): interno no, pubblico sì.** Nel codice interno il vecchio si toglie nella stessa modifica, senza shim. Un contratto pubblico (un'API usata da client che non controlli, dati salvati, URL indicizzati, un pacchetto pubblicato) cambia con una migrazione: il nuovo accanto al vecchio finché i client sono passati, con scritta la condizione per togliere il vecchio.
- **C11, perimetro delle prove.** code-style:202 chiede di aggiungere al progetto il modo di lanciare le E2E sul dev server. goal:77 chiede di dirlo prima di allargare il perimetro; code-style/terzi:39 vieta suite nuove senza richiesta. **Deciso il 01/12 (Dido): si dice prima, poi si fa.** Aggiungere il modo di lanciare le E2E che ci sono già non è una suite nuova: si dice in una riga prima di farlo, si fa e va nel report. Una suite nuova (un framework di test, le E2E dove non ci sono) solo su richiesta.
- **C12, progetto, skill e codice.** Tre formule diverse: code-style:18-24 e :134 (il codice viene dopo le skill), frontend:10 (vale il progetto, non il codice, e la differenza va nel report), backend:10 (per dove stanno le cose vale il codice, le regole valgono comunque). Proposta: una formula sola, in code-style. **Deciso il 01/12 (Dido): formula unica.** Il progetto (istruzioni, convenzioni, design approvato) decide strumenti, struttura, nomi e aspetto; dove non ha convenzioni scritte ci si allinea al codice che c'è. La skill decide il metodo: correttezza, sicurezza, integrità dei dati, accessibilità, verifica; lì il progetto può essere più severo, non più largo, e il codice che c'è non conta: dove va contro, si segue la skill e la differenza va nel report. Le indicazioni di chi lavora con te restano sopra a tutto, con il motivo nel report. Le formule di frontend:10 e backend:10 diventano un rimando.
- **C13, composable con un solo utilizzatore** (vista nello step 2, D7). frontend:33 vuole gli effetti sul DOM in un composable; code-style:61 e :64 non vogliono astrazioni con un solo utilizzatore. **Scelta tecnica del 01/12, senza chiedere, dalla decisione C2:** gli effetti sul DOM stanno fuori dal markup quando si riusano o hanno un test loro; un effetto di un solo componente resta nel componente.

Stessa regola, valori diversi: due scale di gravità (code-style:256-260, checklist:153-161) e due serie di larghezze (frontend:97 parte da 375, checklist TEC-05 da 360). **Scelta tecnica del 01/12, senza chiedere:** le larghezze diventano una serie sola, da 360, perché a 360 si vedono gli sforamenti che a 375 non si vedono, e 360 è la misura dei telefoni Android più comuni. Le scale di gravità restano due, perché servono a cose diverse (revisione del codice, report per il cliente con il "BLOCCANTE" del go-live), e ognuna dice a cosa serve.

### In più posti

Con la proposta del posto che resta, dove non è ovvio.

- Ordine delle priorità: code-style:18-26, OVERVIEW.md:7-17.
- Un fatto, un posto: code-style:49-50, :234; docs-writer:19-25, :116-117; struttura-documenti:41-46; variabili:3-6; analisi:45.
- Commit e push: code-style:51-52; planning:77; rilascio:40-42; code-style/terzi:21. Le righe che proteggono restano in code-style, la procedura in release (decisione 5).
- Report finale: code-style:54, :196, :204, :207; goal:85; rilascio:46; planning:81-97; code-style/terzi:32. Resta in code-style.
- Fermarsi dopo il report: code-style:56, :225; goal:75, :85. Resta in understand.
- Tre tentativi: code-style:165, :232; goal:58, che dice "riporti" invece di "parlane". Resta in understand.
- Non rifare e non riaprire: code-style:38; goal:44-49; planning:103. Resta in understand.
- Doc per la versione installata: code-style:41; code-style/terzi:17; backend/terzi:15.
- Dipendenze nuove e vulnerabilità: code-style:190; code-style/terzi:15; checklist TEC-16 e SEC-14, doppione anche dentro la checklist.
- Prove in proporzione: code-style:175, :201, :228-229; rilascio:34-38. Resta in release.
- Il resoconto di un subagente non è una prova: code-style:205, :231; planning:77; code-style/terzi:22.
- Riuso e stesso comportamento: code-style:62, :216; frontend:30-31, :97; motion:8.
- Parti opzionali e degrado: code-style:81-83, :220-221, :259; frontend:25, :70-71; backend:91, :99.
- Paginazione: code-style:91; backend:37; chiamate:9; checklist PRF-10.
- Migration: frontend:75; backend:84; backend/terzi:7-8; conv. Nuxt:82; conv. backend:114.
- Login che non rivela gli account: code-style:156, :187; backend/terzi:22; checklist ACT-02.
- Lock-out: code-style:187; backend:71, :78-79.
- File env e segreti: code-style:49, :107, :112, :118-121, :186, :214; backend:91; backend/terzi:31; frontend:63; frontend/terzi:13; struttura-documenti:82-84; checklist SEC-11; board:40; conv. backend:91. Resta in Conv. tutti.
- Autenticazione solo in memoria: chiamate:35; frontend/terzi:28; conv. admin:32.
- Arrow, nomi vietati, `console.log`, `v-html`: code-style:69, :71, :72, :185 e il lint degli starter (conv. Nuxt:19-23, admin:12).
- Testi e punteggiatura: code-style:144-159; CLAUDE.md globale ("Come scrivere"); code-style/terzi:30-34; docs-writer:61-62; checklist:212-213; analisi:47.
- Lingua: code-style:70; code-style/terzi:7; OVERVIEW.md:19.
- Il design è il brief: frontend/terzi:7; planning:18; conv. Nuxt:96.
- Font serviti dal sito: frontend/terzi:20; checklist TEC-13 e LEG-18; conv. Nuxt:57.
- Spec OpenAPI: code-style:49; backend:38; backend/terzi:19; docs-writer:31-32; conv. backend:93.
- Database di sviluppo e di produzione: backend/terzi:9-10; repo-audit.js:199; conv. backend:116-117.
- Conferma prima di toccare la produzione: backend/terzi:26; goal:67; rilascio:42; conv. backend:135.
- Uguali parola per parola tra skill e starter: backend/terzi:32-33 e conv. backend:146-147; frontend/terzi:29 e conv. Nuxt:81; frontend/terzi:32 e conv. admin:37; frontend/terzi:26-27, conv. Nuxt:45-46 e admin:30-31.
- Backup, rollback e monitoraggio: checklist GO-11, SEC-16, SEC-17, SEC-19, MON-01-12, e il futuro dido-operations (6b): da scrivere una volta.
- OVERVIEW.md riassume tutte le skill: è una copia per scelta, da rifare al passo 10.

### Da decidere insieme

1. Testi d'interfaccia (CS-67, CS-70, CT-19): la proposta li mette nelle convenzioni degli starter e nel CLAUDE.md, perché sono un modo di scrivere. Nella base restano bottoni, nomi coerenti e dialog di conferma (CS-68, CS-69). **01/12, Dido: sì, e nella base frontend resta anche il messaggio d'errore che dice cosa è successo e come rimediare**, perché serve a ogni interfaccia. Titolo-contenuto-azioni, niente aiuti, esiti senza scuse né esclamazioni: convenzioni degli starter e CLAUDE.md.
2. Foto che arrivano (MO-25): base frontend per i siti con foto, o convenzioni Nuxt. **01/12, Dido: divise.** Nel riferimento motion, letto solo se il sito ha foto che si muovono o arrivano dopo la pagina: riquadro riservato senza salti di layout, animazione che aspetta le foto decodificate con un'attesa massima, slider precaricati appena in vista. Nelle convenzioni Nuxt: segnaposto del colore del design, dissolvenza con una direttiva unica, galleria con le immagini impilate nel riquadro.
3. Sessioni con refresh token (BE-34-38, CB-06-13): un riferimento letto solo quando il progetto ha login e refresh token, o le convenzioni degli starter. **01/12, Dido: riferimento sessione**, uno nella skill backend e uno nella skill frontend, letti solo con login e refresh token; i nomi dello starter (cookie, "Account non attivo", formato degli errori) nelle convenzioni. Con la risposta Dido ha fissato il criterio di tutta la revisione: "le skill devono dare il metodo di lavoro, poi lo specifico avviene nei boilerplate".
4. "Niente snapshot" nei test (CS-81): requisito o scelta. **01/12, Dido: il metodo nella skill, il divieto nelle convenzioni.** Nella skill: il valore atteso si scrive a mano, un test non si aggiorna per farlo passare, uno snapshot che cambia si accetta solo dopo averne letto la differenza. "Niente snapshot né soglie di coverage" nelle convenzioni degli starter.
5. Commit e push (CS-15, CS-16, PL-21): un posto solo in dido-release, con un rimando da code-style. **01/12, Dido: le righe che proteggono restano in code-style**, che si carica sempre: commit solo su richiesta e mai a metà del lavoro di altri, `git add` per nome, push solo con l'ok. In dido-release la procedura di chiusura, in planning il formato del messaggio con piano e passo, la lingua del messaggio nel CLAUDE.md e nelle convenzioni. Dido: "se do il via libera a commit e push l'agente si arrangia": con il via libera, commit e push di quel lavoro li fa l'agente senza chiedere di nuovo.
6. Arrow function e nomi (CS-27, CS-29): convenzioni degli starter e CLAUDE.md; resta aperta la domanda 3. **01/12, Dido: sì.** Arrow nel CLAUDE.md globale e nelle convenzioni dei tre starter (nel backend da aggiungere, step 7); nella skill "nomi interi che dicono cos'è la cosa, con le convenzioni del linguaggio e del progetto", l'elenco dei vietati nel lint e nelle convenzioni. Con la risposta Dido ha chiuso anche la domanda 3 (vedi "Domande aperte").
7. Testi staccati dalle righe (FE-08): leggo la riga del 26/11 in "Dove siamo" come "regola da togliere". Se voleva dire altro, va nelle convenzioni Nuxt. **01/12, Dido: si toglie del tutto.**

### dido-code-style: SKILL.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| CS-01 | SKILL.md:8 | Skill dello stack richiesta; gli strumenti in `docs/conventions.md` | Base: code-style, riscritta (D2): le convenzioni del progetto dove stanno (README, `AGENTS.md` o `CLAUDE.md`, `docs/conventions.md` se c'è) | tutte | nome nuovo dido-frontend (step 4); difetto visto nello step 2 (D2) |
| CS-02 | :10-16 | Tabella: compito, cosa leggere | Base: code-style | tutte | da rifare con le skill per fase |
| CS-03 | :18-26 | Ordine delle priorità in cinque punti; il motivo accanto al codice e nel report | Base: code-style, riscritta con la formula unica di C12 | tutte | anche in OVERVIEW.md:7-17; C8, C12, deciso il 01/12 |
| CS-04 | :34 | Ogni modifica parte da ciò che c'è e lascia la conoscenza alla sessione dopo | Base: understand | capire | |
| CS-05 | :38 | CLAUDE.md, doc e memoria; non riproporre lo scartato, non riaprire decisioni | Base: understand | capire | anche in goal:48, planning:103 |
| CS-06 | :39 | Storia git della zona e perché il codice è fatto così | Base: understand | capire | |
| CS-07 | :40 | Leggere tutto il flusso; cercare helper da riusare | Base: understand | capire | anche in CS-23 |
| CS-08 | :41 | Doc di una libreria per la versione installata | Base: understand | capire | anche in code-style/terzi:17, backend/terzi:15 |
| CS-09 | :42 | Guardare i gemelli nati dallo stesso starter | Base: understand | capire | già condizionale; anche in backend:111 |
| CS-10 | :43 | Se non è chiaro o contraddice le doc, chiedere | Base: understand, riscritta: si chiede solo nei casi di OB-24; una contraddizione tra codice e doc va nel report | capire | C1, deciso il 01/12 |
| CS-11 | :44 | Parti chiuse in `docs/parti-chiuse.md`: niente modifiche senza ok; eccezione dei componenti generali | Base: understand | capire | anche in planning:99, :103, goal:67 |
| CS-12 | :48 | Decisione non ovvia: commento sul perché e doc nella stessa modifica | Base: code-style | costruire | anche in :139, planning:74 |
| CS-13 | :49 | Un fatto, un posto: le doc dicono ciò che il codice non dice, il resto è un rimando | Base: code-style, con il caso senza fonte (D10): dove la fonte non c'è, la doc è la fonte | costruire | `.env.example` e OpenAPI restano come esempi; difetto visto nello step 2 (D10) |
| CS-14 | :50 | Dopo la modifica cercare le parole toccate e togliere le copie nelle doc | Base: code-style | costruire | |
| CS-15 | :51 | Commit solo su richiesta e con gli altri agenti fermi; push solo con ok | Base: code-style + CLAUDE.md e Conv. tutti (messaggio in italiano) | rilasciare | deciso il 01/12 (5): con il via libera l'agente fa commit e push da solo; anche in planning:77, rilascio:40-42, code-style/terzi:21 |
| CS-16 | :52 | Un worktree per sessione solo con più sessioni; `git add` per nome | Base: code-style | rilasciare | deciso il 01/12 (5); anche in code-style/terzi:21, rilascio:40 |
| CS-17 | :53 | I fatti che codice e git non dicono vanno in memoria | Base: code-style | costruire | |
| CS-18 | :54 | Report: cosa è cambiato, verificato, aperto, scelte senza chiedere; lungo quanto il lavoro | Base: code-style | rilasciare | anche in goal:85, rilascio:46, planning:81-97 |
| CS-19 | :55 | Sezione "Skill da rivedere" nel report | Base: code-style | rilasciare | cambia con lo step 6c (issue `caso`) |
| CS-20 | :56 | Dopo il report ci si ferma; niente "se vuoi posso anche" | Base: understand | rilasciare | anche in :225, goal:75, :85 |
| CS-21 | :60 | Il codice più semplice per il requisito di oggi | Base: code-style | progettare | anche in goal:33-34 |
| CS-22 | :61 | Tre righe simili valgono più di un'astrazione | Base: code-style, unita a CS-23 | costruire | C2, deciso il 01/12; difetto visto nello step 2 (D7) |
| CS-23 | :62 | Una cosa, un componente: mai una seconda copia, neanche di poche regole CSS | Base: code-style, riscritta: si riusa quando la responsabilità è la stessa | costruire | già nel piano; anche in :216, frontend:30-31, motion:8; C2, deciso il 01/12: una regola sola con CS-22 |
| CS-24 | :63 | Niente factory, adapter, registry con una sola implementazione | Base: code-style, riscritta: bisogno, costo e contesto | progettare | già nel piano; l'esempio `local` → `s3` è già in conv. backend:92 |
| CS-25 | :64 | Niente parametri o flag che nessuno passa | Base: code-style | costruire | |
| CS-26 | :65 | Leggibile: nomi chiari, return anticipati, un compito per funzione | Base: code-style | costruire | |
| CS-27 | :69 | Arrow function come predefinito, `function` solo con `this` o generatori | Conv. tutti + CLAUDE.md | costruire | deciso il 01/12 (6); già lì: conv. Nuxt:19, admin:12; nel backend manca |
| CS-28 | :70 | Codice e nomi nuovi in inglese, testi in italiano; i nomi che ci sono restano | CLAUDE.md (lingua) + Base: code-style (i nomi che ci sono restano) | costruire | anche in OVERVIEW.md:19, code-style/terzi:7 |
| CS-29 | :71 | Nomi interi in camelCase, niente abbreviazioni, restano gli idiomi del framework | Base: code-style (nomi interi che dicono cos'è, convenzioni del linguaggio e del progetto) + Conv. tutti (camelCase ed elenco dei vietati) | costruire | deciso il 01/12 (6); elenco già nel lint (conv. Nuxt:21, admin:12); camelCase non vale per Python; C3 |
| CS-30 | :72 | Niente `console.log` di debug; logger del progetto o `console.info/warn/error` | Base: code-style (niente log di debug) + Conv. tutti (quali `console`) | costruire | già lì: conv. Nuxt:20, admin:12; anche in checklist TEC-15 |
| CS-31 | :73 | Lint: i problemi nuovi si correggono, avvisi compresi; si spegne per riga o nella config | Base: code-style | costruire | anche in conv. Nuxt:14, admin:11, code-style/terzi:59 |
| CS-32 | :77 | Ogni parte si può togliere o spegnere | Base: code-style | progettare | |
| CS-33 | :79 | Tutto di una funzionalità porta il suo nome | Base: code-style | progettare | anche in backend:21, frontend:29 |
| CS-34 | :80 | Le parti si usano dal punto d'ingresso, mai dai file interni | Base: code-style | costruire | anche in :219, frontend:32, analisi:41 |
| CS-35 | :81 | Le parti opzionali dipendono dal nucleo, mai il contrario | Base: code-style | progettare | anche in :220, frontend:70-71 |
| CS-36 | :82 | Una parte che manca spegne solo ciò che ne ha bisogno; log e audit non fanno fallire | Base: code-style, riscritta per l'audit: si decide in base al rischio | progettare | già nel piano; anche in frontend:25, backend:91, :99 |
| CS-37 | :83 | All'avvio blocca solo la configurazione che serve a tutto | Base: code-style | costruire | anche in :221, backend:91 |
| CS-38 | :84 | Modulare senza più astrazione: niente plugin, bus, feature flag fatti in casa | Base: code-style | progettare | |
| CS-39 | :85 | Prima di dire fatto: cosa si rompe se togli la parte; prova senza la variabile | Base: code-style | provare | anche in frontend:99 |
| CS-40 | :91 | Liste paginate, solo i campi che servono, niente N+1 | Base: code-style | progettare | anche in backend:37, :85, chiamate:9, checklist PRF-10 |
| CS-41 | :92 | Indici sulle colonne filtrate | Base: backend | progettare | è dei dati, non di ogni progetto |
| CS-42 | :93 | Niente stato in memoria che si rompe con più processi, o il limite è scritto | Base: code-style | progettare | anche in backend:77, :93, conv. backend:96 |
| CS-43 | :94 | Streaming per file grandi; niente chiamate bloccanti nella richiesta | Base: code-style | costruire | `*Sync` resta come esempio di Node |
| CS-44 | :96 | Niente cache, code o worker senza una misura; commento sul perché | Base: code-style | progettare | anche in :222, backend/terzi:14, conv. backend:122 |
| CS-45 | :100 | `get`, `find`, `check` non scrivono | Base: code-style | costruire | |
| CS-46 | :101 | Non modificare argomenti né stato condiviso | Base: code-style | costruire | |
| CS-47 | :102 | Le scritture che devono riuscire insieme stanno in una transazione | Base: code-style | costruire | anche in backend:86 |
| CS-48 | :103 | Effetti esterni dopo il salvataggio, mai dentro una transazione | Base: code-style, riscritta: il guasto tra salvataggio e invio, con idempotenza, retry e consegna scelti dal requisito | progettare | vincolo del piano (riga 31) |
| CS-49 | :107 | Niente codice commentato né inutilizzato; i file env no | Base: code-style + Conv. tutti (eccezione dei file env) | costruire | anche in analisi:42 |
| CS-50 | :108 | Niente fallback per casi spariti, niente TODO senza programma | Base: code-style | costruire | anche in frontend/terzi:22 |
| CS-51 | :112 | Sostituisci X con Y: cancella X nella stessa modifica; i file env no | Base: code-style + Conv. tutti (eccezione dei file env) | costruire | C10, deciso il 01/12: vale per il codice interno; un contratto pubblico segue CS-52 |
| CS-52 | :113 | Niente shim di compatibilità se non sono chiesti | Base: code-style, riscritta: nel codice interno niente shim; un contratto pubblico cambia con una migrazione, con la condizione per togliere il vecchio | costruire | C10, deciso il 01/12 |
| CS-53 | :114 | Prima di dire "tolto ovunque", grep con i confini di parola | Base: code-style | provare | |
| CS-54 | :118 | Tre file env alla root, tutti nel repo | Conv. tutti | costruire | già lì: conv. backend:91; in Nuxt e admin manca; difetto visto nello step 2 (D1) |
| CS-55 | :119 | Valori veri, segreti compresi; `CHANGE_ME` solo dove il valore va generato | Conv. tutti | costruire | difetto visto nello step 2 (D1) |
| CS-56 | :120 | I file env non si tolgono né si accorpano; nessuna variabile si toglie | Conv. tutti | costruire | anche in :214; difetto visto nello step 2 (D1) |
| CS-57 | :121 | Variabile nuova in tutti e tre con lo stesso nome; cambia solo la sua riga | Conv. tutti + Base: code-style (la variabile nuova ha la sua riga in `.env.example`, con un commento se il nome non basta) | costruire | anche in backend:91, variabili:16-18; difetto visto nello step 2 (D1) |
| CS-58 | :125 | Una protezione per problema; copie contro guasti diversi non sono doppioni | Base: code-style | progettare | anche in :194, :223, code-style/terzi:23, analisi:53 |
| CS-59 | :126 | Niente gestione d'errore per casi impossibili | Base: code-style | costruire | |
| CS-60 | :127 | Valida al confine e poi fidati; nel browser il confine comprende storage, rete, schede | Base: code-style | costruire | anche in :182, backend:52 |
| CS-61 | :131 | Un fix cambia le righe rotte; refactor separati e solo se chiesti | Base: code-style | costruire | anche in :224, goal:75 |
| CS-62 | :132 | Non riformattare né rinominare ciò che non è chiesto | Base: code-style | costruire | |
| CS-63 | :133 | Allinearsi al codice attorno | Base: code-style | costruire | |
| CS-64 | :134 | Il codice che c'è viene dopo le skill: dove va contro, si seguono le skill | Base: code-style, parte della formula unica di C12 | costruire | C12, deciso il 01/12: vale per il metodo; per struttura e aspetto, senza convenzioni scritte, ci si allinea al codice |
| CS-65 | :138-140 | Commenti sul perché; scelte non ovvie e assenze volute commentate | Base: code-style | costruire | anche in :48 |
| CS-66 | :144 | Un testo si scrive quando serve; frasi brevi, stesso registro dei testi che ci sono | CLAUDE.md (già lì) + Base: frontend (stesso registro nell'interfaccia) | costruire | uguale a "Come scrivere" del CLAUDE.md globale |
| CS-67 | :146-150 | Interfaccia: titolo, contenuto, azioni; aiuti solo per formato, azione irreversibile, errore | Conv. tutti + CLAUDE.md (già lì) + Base: frontend (il messaggio d'errore dice cosa è successo e come rimediare) | costruire | deciso il 01/12 (1) |
| CS-68 | :152 | Bottoni con l'azione, label con il nome; la stessa cosa sempre con lo stesso nome | Base: frontend | costruire | anche in checklist CNT-10 |
| CS-69 | :154 | Il dialog di conferma ripete l'azione nella domanda e sul bottone | Base: frontend | costruire | |
| CS-70 | :155 | Esiti con il fatto; niente scuse, esclamazioni, emoji | Conv. tutti + CLAUDE.md | costruire | deciso il 01/12 (1); anche in code-style/terzi:33 |
| CS-71 | :156 | Login, OTP e reset non dicono se un account esiste | Base: code-style (sicurezza) | costruire | anche in :187, backend/terzi:22, checklist ACT-02 |
| CS-72 | :157 | Un testo sta nello spazio anche nella lingua più lunga | Base: frontend | provare | |
| CS-73 | :159 | Virgolette dritte, niente caporali, grassetto per i nomi dei bottoni, un trattino lungo per paragrafo | CLAUDE.md (già lì) + Conv. tutti (testi dei prodotti) | costruire | anche in code-style/terzi:31, :33, docs-writer:61-62, checklist:212-213, analisi:47 |
| CS-74 | :163 | Bug: prima la causa, riprodurre, guardare cosa è cambiato | Base: code-style | costruire | anche in goal:35, :53-59, code-style/terzi:26 |
| CS-75 | :164 | Un'ipotesi alla volta; annullare quella che non regge | Base: code-style | costruire | anche in goal:55 |
| CS-76 | :165 | Dopo tre fix falliti ci si ferma e se ne parla | Base: understand | costruire | anche in :232 e goal:58, che dice "riporti" |
| CS-77 | :166 | I log aggiunti per capire si tolgono | Base: code-style | costruire | |
| CS-78 | :170 | I test li scrive l'agente, nella stessa modifica | Base: code-style | provare | |
| CS-79 | :171 | Ogni comportamento nuovo e ogni fix con un test che senza la modifica fallisce | Base: code-style | provare | anche in rilascio:32, planning:81, analisi:80 |
| CS-80 | :172 | Test dall'interfaccia pubblica; si finge solo il confine; mock con la forma vera | Base: code-style | provare | anche in code-style/terzi:40, :47 |
| CS-81 | :173 | Valore atteso a mano; niente snapshot né soglie di coverage; attendere la condizione | Base: code-style (valore atteso a mano, attendere la condizione, uno snapshot cambiato si accetta dopo averne letto la differenza) + Conv. tutti (niente snapshot né soglie di coverage) | provare | deciso il 01/12 (4) |
| CS-82 | :174 | Non cambiare un test per farlo passare; niente `.only`, `.skip`, retry | Base: code-style | provare | |
| CS-83 | :175 | Test collegati ai file toccati; suite completa solo quando serve | Base: code-style | provare | anche in :201 |
| CS-84 | :176 | Senza setup di test si dice; niente framework nuovo senza richiesta | Base: code-style | provare | anche in code-style/terzi:39 |
| CS-85 | :180 | Controllo di sicurezza proporzionato a ciò che la modifica tocca | Base: code-style | costruire | |
| CS-86 | :182 | Input esterno validato al confine | Base: code-style | costruire | anche in :127, backend:52 |
| CS-87 | :183 | Permessi sul server; un id cambiato non apre i dati di un altro; l'account disattivato perde l'accesso | Base: code-style | costruire | anche in backend:58-61, checklist ACT-09 |
| CS-88 | :184 | Risposte e log senza hash, token, OTP, stack trace | Base: code-style | costruire | anche in backend:45, :85, checklist GO-14 |
| CS-89 | :185 | Niente SQL, shell o HTML concatenati; niente `v-html` su contenuti dell'utente | Base: code-style | costruire | `v-html` già nel lint: conv. Nuxt:23, admin:12 |
| CS-90 | :186 | Segreti nei file env del repo o cifrati; mai nel codice, nei log, nel bundle | Base: code-style (mai nel codice, nei log, nel bundle) + Conv. tutti (nei file env del repo) | costruire | anche in frontend:63, backend:92, checklist SEC-11; difetto visto nello step 2 (D1) |
| CS-91 | :187 | Rate limit su ciò che si forza; attenzione al lock-out; token casuali, a scadenza, monouso | Base: code-style | costruire | anche in backend:71, :78-79 |
| CS-92 | :188 | File: tipo, dimensione, nomi generati, privati dietro login | Base: code-style | costruire | anche in checklist SEC-13 |
| CS-93 | :189 | CORS con allow-list, cookie `HttpOnly` e `Secure`, HTTPS | Base: code-style | costruire | anche in checklist SEC-05, ACT-04 |
| CS-94 | :190 | Dipendenza nuova solo se serve, mantenuta, senza vulnerabilità critiche | Base: code-style | costruire | anche in code-style/terzi:15, checklist TEC-16, SEC-14 |
| CS-95 | :194 | Prima di una protezione, guardare cosa copre già il rischio | Base: code-style | costruire | uguale a :125 |
| CS-96 | :195 | Falla introdotta: si corregge; preesistente: si segnala con scenario e gravità | Base: code-style | costruire | anche in goal:76 |
| CS-97 | :196 | Una riga sul controllo di sicurezza nel report | Base: code-style | rilasciare | anche in planning:93, rilascio:46, code-style/terzi:32 |
| CS-98 | :200 | Niente "fatto" senza averlo eseguito | Base: understand | provare | anche in :227, goal:79-83 |
| CS-99 | :201 | Si prova solo ciò che cambia; suite completa solo per codice condiviso o milestone | Base: release | provare | uguale a rilascio:34-38; anche in :228-229 |
| CS-100 | :202 | E2E durante il lavoro sul dev server; se manca, aggiungerne il modo al progetto | Base: frontend, riscritta: si dice in una riga prima di farlo | provare | C11, deciso il 01/12 |
| CS-101 | :203 | Dopo una modifica allo schema, rigenerare prima di eseguire | Base: code-style | costruire | |
| CS-102 | :204 | Dire cosa è stato verificato e cosa no | Base: code-style | rilasciare | |
| CS-103 | :205 | Il resoconto di un subagente non è una prova | Base: code-style | provare | anche in :231, planning:77, code-style/terzi:22 |
| CS-104 | :206 | Si decide solo su ciò che si è letto per intero | Base: understand | capire | anche in :230 |
| CS-105 | :207 | Analisi e report dicono cosa è stato letto per intero, in parte o no, con la prova | Base: understand | capire | anche in goal:32, docs-writer:71-74 |
| CS-106 | :211-234 | Campanelli d'allarme, 22 righe | seguono le regole che ripetono: la riga dei file env va in Conv. tutti, quelle su `/dido-rilascio` cambiano nome | tutte | ogni riga ripete una regola della skill |
| CS-107 | :244 | In revisione si parte dal codice che funziona | Base: code-style | provare | |
| CS-108 | :245 | Solo problemi Alti e Medi; senza niente, "ok" in una riga | Base: code-style | provare | anche in code-style/terzi:21 e nell'agente `revisore` |
| CS-109 | :246 | Niente estetica, race teoriche, future-proofing | Base: code-style | provare | |
| CS-110 | :250-252 | Una revisione ricevuta si controlla sul codice; risposta con il motivo | Base: code-style | provare | |
| CS-111 | :256-260 | Gravità Alta, Media, Bassa | Base: code-style | provare | la checklist QA ha un'altra scala (checklist:153-161) |
| CS-112 | :264 | Analisi completa: leggere `analisi.md` | Base: code-style | provare | |

### dido-code-style: analisi.md e repo-audit.js

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| AN-01 | analisi.md:3 | "Analizza il repo" è la richiesta completa: tutte le categorie, estetica fuori | Base: code-style | provare | |
| AN-02 | :9-11 | Costo: richiesta esplicita, si avvisa e si lancia; generica, si chiede prima | Base: code-style | provare | |
| AN-03 | :12-25 | Come si lancia `repo-audit.js`, con il modo senza Workflow | Base: code-style | provare | l'esempio di `stackSkills` (:19) nomina dido-frontend-nuxt |
| AN-04 | :27-33 | Fasi e agenti | Base: code-style | provare | uguale a repo-audit.js:5-11 |
| AN-05 | :37-47 | Checklist in 11 categorie | Base: code-style | provare | la categoria Testi (:47) segue CS-73 |
| AN-06 | :49-58 | Quando un problema è smentito; nel dubbio smentito; due conferme su tre | Base: code-style | provare | |
| AN-07 | :60-75 | Forma del report | Base: code-style | provare | |
| AN-08 | :79 | Un problema scartato si registra dove l'analisi successiva lo legge | Base: code-style | provare | |
| AN-09 | :80 | I fix seguono la Parte 1 | Base: code-style | costruire | uguale a CS-79 |
| AN-10 | repo-audit.js:25, :149-250 | Istruzioni degli agenti: leggere tutto, una prova per problema, non toccare il repo, niente comandi distruttivi, provare a smentire | Base: code-style | provare | :199 ripete backend/terzi:9-10 |
| AN-11 | repo-audit.js:252-387 | Voto a maggioranza, gravità mediana, secondo giro sui file non letti | Base: code-style | provare | |

### dido-code-style: riferimento/skill-di-terzi.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| CT-01 | terzi:3 | Dove le skill di altri dicono altro valgono le `dido-*`; le eccezioni di stack nei file dello stack | Base: code-style (rif. terzi) | tutte | |
| CT-02 | :7 | Risposte in italiano anche con skill in inglese | CLAUDE.md | tutte | già nella memoria "Risposte in italiano" |
| CT-03 | :8 | Esempi riscritti in JavaScript con le arrow; niente soluzioni solo TypeScript | Conv. tutti + CLAUDE.md | costruire | memoria "JavaScript, non TypeScript"; conv. backend:15 |
| CT-04 | :12 | Skill e plugin con gli script del repo, mai globali | Conv. tutti | costruire | già nel CLAUDE.md globale ("Skill nei repo"); C9, deciso il 01/12 |
| CT-05 | :13 | Una skill citata e non installata si chiede | Base: code-style (rif. terzi) | capire | |
| CT-06 | :14 | Pacchetti con il gestore del repo; non reinstallare | Base: code-style (rif. terzi) | costruire | |
| CT-07 | :15 | Dipendenza nuova solo se serve; quella abbandonata si toglie | Base: code-style | costruire | doppione di CS-94 |
| CT-08 | :16 | Uno strumento usato ogni tanto si lancia senza installarlo | Base: code-style (rif. terzi), unita a CT-24: uno strumento dell'agente non entra nelle dipendenze; senza installarlo, o globale una volta se serve in ogni sessione | costruire | C9, deciso il 01/12 |
| CT-09 | :17 | Doc per la versione del lockfile | Base: understand | capire | doppione di CS-08 |
| CT-10 | :21 | Il processo lo danno planning e code-style; brainstorming, TDD, worktree, commit e soglie di altri non valgono | Base: code-style (rif. terzi) | tutte | da aggiornare con le skill per fase; anche in planning:12 |
| CT-11 | :22 | Piano con subagenti: test rilanciati, decisioni di prodotto chieste | Base: planning | costruire | anche in CS-103 |
| CT-12 | :23 | Causa trovata, fix in un punto; niente guardie per i test | Base: code-style | costruire | anche in CS-58, CS-59 |
| CT-13 | :24 | Un segnaposto che va contro il progetto si chiede | Base: understand (rimando a OB-24) | capire | C1, deciso il 01/12 |
| CT-14 | :25 | "Carica una skill prima di ogni risposta" non scavalca planning | Base: code-style (rif. terzi) | tutte | anche in planning:10-12 |
| CT-15 | :26 | Tecniche utili delle skill di processo; una modifica a una skill `dido-*` provata con uno scenario | Base: code-style (rif. terzi) + Eliminata la parte sulle skill: è del repo dido-skills, già nel suo `AGENTS.md` | tutte | |
| CT-16 | :30 | Chi riscrive un testo tiene alternative, note sul perché, blocchi fissi, grassetti | Base: code-style (rif. terzi) | costruire | |
| CT-17 | :31 | Titoli delle doc non riscritti, per le ancore; le frecce di flusso restano | Base: code-style (rif. terzi) + CLAUDE.md (trattino lungo) | costruire | |
| CT-18 | :32 | Il report tiene tutto ciò che chiede code-style | Base: code-style | rilasciare | doppione di CS-18 |
| CT-19 | :33 | Stati vuoti e tooltip non spiegano; esiti con il fatto; virgolette dritte | Conv. tutti + CLAUDE.md | costruire | deciso il 01/12 (1) |
| CT-20 | :34 | Chi rivede un testo cambia solo la prosa chiesta; tic italiani | CLAUDE.md | costruire | |
| CT-21 | :38 | Test in JavaScript, con la config del repo | Conv. tutti (JavaScript) + Base: code-style (config del repo) | provare | |
| CT-22 | :39 | Niente pacchetti di test nuovi, file env in più, suite parallele | Base: code-style | provare | anche in CS-84; C11, deciso il 01/12: il modo di lanciare le E2E che ci sono non è una suite nuova |
| CT-23 | :40 | Test dall'interfaccia pubblica anche se una skill ne vuole uno per funzione | Base: code-style | provare | doppione di CS-80 |
| CT-24 | :44 | Il browser automatizzato serve a verificare; la sua CLI si installa globale | Base: code-style (rif. terzi), con il criterio di CT-08 | provare | C9, deciso il 01/12 |
| CT-25 | :45 | Snapshot, tracce e login salvati nella cartella temporanea e cancellati | Base: code-style (rif. terzi) | provare | |
| CT-26 | :46 | L'interfaccia si giudica dagli screenshot alle larghezze della skill dello stack | Base: frontend | provare | anche in frontend:97 |
| CT-27 | :47 | Risposta finta del backend con forma e status veri | Base: code-style | provare | doppione di CS-80 |
| CT-28 | :51 | Vulnerabilità di tutto l'albero con l'audit del gestore pacchetti | Base: code-style (rif. terzi) | provare | |
| CT-29 | :52 | Un pacchetto segnalato si valuta contro l'elenco degli script consentiti | Base: code-style (rif. terzi) | provare | |
| CT-30 | :56 | Niente DESIGN.md, PRODUCT.md o file di contesto degli strumenti in git | Conv. tutti | costruire | è una scelta, non un requisito |
| CT-31 | :57 | File di lavoro degli strumenti in cartelle ignorate | Base: code-style (rif. terzi) | costruire | |
| CT-32 | :58 | Gli strumenti non toccano codice e config; niente hook aggiunti | Base: code-style (rif. terzi) | costruire | |
| CT-33 | :59 | I controlli di una skill sono un parere; le eccezioni nel report | Base: code-style (rif. terzi) | provare | anche in CS-31 |

### dido-frontend-nuxt: SKILL.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| FE-01 | SKILL.md:8 | Skill richiesta code-style; valida con ogni framework | Base: frontend | tutte | |
| FE-02 | :10 | Strumenti in `docs/conventions.md`; regole del lint non ripetute; se il progetto dice altro vale il progetto | Base: frontend, con un rimando alla formula di code-style e alle convenzioni del progetto dove stanno (D2) | tutte | C12, deciso il 01/12; difetto visto nello step 2 (D2) |
| FE-03 | :12-16 | Tabella dei riferimenti | Base: frontend | tutte | |
| FE-04 | :20 | Comporre con il design system, niente spaziature su misura | Base: frontend | costruire | |
| FE-05 | :21 | Token come classi numerate; un valore usato una volta resta dov'è | Conv. Nuxt | costruire | |
| FE-06 | :22 | Multipli di 5, font a multipli di 2 o 4, arrotondamento anche contro il design; regole sopra il layout | Conv. Nuxt + Base: frontend (si segue il design approvato e si segnalano le incongruenze) | costruire | già nel piano; lint già lì (conv. Nuxt:33-34); C4, deciso il 01/12: nella base niente multipli di 5 |
| FE-07 | :23 | Prima di scrivere si legge e si misura il design | Base: frontend | capire | anche in conv. Nuxt:96 |
| FE-08 | :24 | Testi staccati dalle righe della griglia | Eliminata: gusto di un progetto, decisione del 26/11 | costruire | deciso il 01/12 (7); C4 |
| FE-09 | :25 | Degradare senza cadere; contenuto principale 500 o 404; in SSR il valore di sicurezza dove si legge | Base: frontend | costruire | anche in CS-36, conv. Nuxt:76 |
| FE-10 | :29 | Un componente è una cartella con markup, stile e asset, per dominio | Conv. Nuxt + Conv. admin | costruire | già lì: conv. Nuxt:42, admin:29; difetto visto nello step 2 (D5) |
| FE-11 | :30 | I riusabili in `widget/`, con prop e slot; un pattern una volta sola | Base: frontend (riusabili da prop e slot) + Conv. Nuxt (`widget/`) | costruire | anche in CS-23 |
| FE-12 | :31 | Stesso tipo di elemento, stesso comportamento, con la stessa easing | Base: frontend + Conv. Nuxt (stessa easing) | costruire | anche in motion:8, :14 |
| FE-13 | :32 | Un componente usa le sue classi e parla con prop, eventi, slot o store | Base: frontend | costruire | |
| FE-14 | :33 | Effetti sul DOM in un composable; logica pura nelle util; query in cartelle dedicate | Base: frontend, riscritta (C13): effetti sul DOM fuori dal markup quando si riusano o hanno un test loro | costruire | parole di Vue da rendere neutre; difetto visto nello step 2 (D7), C13 |
| FE-15 | :34 | Classi BEM; varianti per sezione, mai per colore | Conv. Nuxt | costruire | già nel piano; difetto visto nello step 2 (D5) |
| FE-16 | :35 | Id solo quando servono; maiuscolo con `text-transform` | Base: frontend | costruire | |
| FE-17 | :36 | Nomi degli asset per la SEO; icone SVG come immagini, niente librerie di icone | Base: frontend (nomi) + Conv. Nuxt (icone) | costruire | anche in :83, checklist ONP-09 |
| FE-18 | :40 | Una scala tipografica `.title`/`.text`; colori a scala per famiglia, non semantici | Conv. Nuxt + Base: frontend (colori dai token del progetto, mai scritti nei componenti) | costruire | già lì: conv. Nuxt:55-56; C5, deciso il 01/12 |
| FE-19 | :41 | Classi, non mixin | Conv. Nuxt | costruire | |
| FE-20 | :42 | Font e spazi grandi fluidi, con soglie e minimi | Base: frontend (si adattano tra mobile e desktop) + Conv. Nuxt (soglie e `slamp`) | costruire | difetto visto nello step 2 (D4) |
| FE-21 | :43 | Controlli e card scalano con pochi token condivisi | Conv. Nuxt | costruire | |
| FE-22 | :44 | Margini laterali fluidi; le colonne larghe si stringono | Base: frontend (niente larghezze fisse che rompono il layout) + Conv. Nuxt | costruire | già lì: conv. Nuxt:54; difetto visto nello step 2 (D5) |
| FE-23 | :45 | Media query solo con l'helper del progetto | Base: frontend | costruire | già lì: conv. Nuxt:52 |
| FE-24 | :46 | Sul touch niente hover, neanche alla pressione | Base: frontend | costruire | già nel piano; anche in conv. Nuxt:53 |
| FE-25 | :47 | Ogni cliccabile ha un hover animato: sottolineatura, toni, stretta 0,97, tap highlight | Base: frontend (ogni cliccabile ha un riscontro) + Conv. Nuxt (come) | costruire | difetto visto nello step 2 (D8) |
| FE-26 | :48 | Testo-azione accanto al titolo, sulla sua linea di base | Conv. Nuxt | costruire | |
| FE-27 | :49 | La conferma di un'azione è un tooltip sul suo pulsante | Conv. Nuxt | costruire | |
| FE-28 | :50 | Nel mobile la scelta tra card è una lista verticale | Conv. Nuxt | costruire | |
| FE-29 | :51 | Sfondo a tutta pagina come sezione con contenitore | Conv. Nuxt | costruire | |
| FE-30 | :55 | Nessun testo nei componenti: config, dizionari, CMS | Base: frontend (con più lingue i testi stanno nei dizionari) + Conv. Nuxt | costruire | già lì: conv. Nuxt:25, :44; l'admin li tiene nel template (conv. admin:13); difetto visto nello step 2 (D3) |
| FE-31 | :56 | Mai condizioni sulla lingua nel template | Base: frontend | costruire | |
| FE-32 | :57 | Dizionari per area; lingue specchio | Base: frontend (lingue specchio) + Conv. Nuxt (per area) | costruire | già lì: conv. Nuxt:62 |
| FE-33 | :58 | Slug localizzati nella config; ogni pagina dichiarata; hreflang e canonical giusti | Base: frontend (SEO) + Conv. Nuxt (config i18n) | costruire | già lì: conv. Nuxt:63 |
| FE-34 | :62 | Configurazione divisa per area | Conv. Nuxt | costruire | già lì: conv. Nuxt:68 |
| FE-35 | :63 | Env dalla config di runtime; nel bundle solo valori pubblici | Base: frontend | costruire | anche in CS-90, conv. Nuxt:26, :69 |
| FE-36 | :64 | `robots` e `noindex` per ambiente | Base: frontend (SEO) | rilasciare | anche in checklist GO-01-03 |
| FE-37 | :68 | CMS e API da un composable ciascuno; pagine e componenti non parlano con i client | Base: frontend | costruire | già lì: conv. Nuxt:27, :74, :88, admin:36 |
| FE-38 | :69 | SEO, canonical, hreflang da un composable solo | Base: frontend | costruire | già lì: conv. Nuxt:64 |
| FE-39 | :70 | Terza parte di tutto il sito come plugin, di una pagina come composable più componente | Base: frontend | progettare | già lì: conv. Nuxt:87 |
| FE-40 | :71 | La libreria di terzi la importa solo il suo plugin; senza config non fa niente | Base: frontend | costruire | anche in CS-35 |
| FE-41 | :72 | Embed vestiti con il design system; un iframe si verifica prima | Base: frontend | costruire | |
| FE-42 | :73 | Prima di dire cosa fa una terza parte, misurare domini e cookie | Base: frontend | provare | anche in :99 |
| FE-43 | :74 | Sorgenti lato server, come la sitemap, paginano e non rompono il build | Base: frontend (SEO) | costruire | già lì: conv. Nuxt:78 |
| FE-44 | :75 | Schema del CMS solo con migration versionate | Base: frontend | costruire | anche in backend:84, backend/terzi:7, conv. Nuxt:82 |
| FE-45 | :79 | Motion in breve: una libreria, token, CSS solo per hover, `transform` e `opacity`, reduced motion, un sistema di scroll | Base: frontend (`transform` e `opacity`, reduced motion, gli strumenti scelti dal progetto con una tecnica per tipo di movimento) + Conv. Nuxt (il resto) | costruire | ripete motion.md; C6, deciso il 01/12; difetto visto nello step 2 (D6) |
| FE-46 | :83 | `alt` giusti; nomi dei file; `loading="lazy"` e `decoding="async"` | Base: frontend | costruire | anche in checklist ACC-05, TEC-11 |
| FE-47 | :84 | Un `h1`, heading in ordine, markup semantico | Base: frontend | costruire | anche in checklist TEC-01-02 |
| FE-48 | :85 | Contrasto almeno AA; le combinazioni che non passano si segnalano | Base: frontend | costruire | anche in frontend/terzi:10, checklist ACC-06 |
| FE-49 | :86 | Focus visibile con `:focus-visible` | Base: frontend | costruire | anche in checklist ACC-03 |
| FE-50 | :87 | Esito asincrono annunciato spostando il focus; live region già nel DOM | Base: frontend | costruire | |
| FE-51 | :88 | `<noscript>` solo testo, senza tag | Rif. nuxt | costruire | nata da un mismatch di idratazione di Vue: va scritta con il contesto |
| FE-52 | :89 | Immagini dimensionate per larghezza, mai con altezza fissa | Base: frontend | costruire | |
| FE-53 | :95 | Sempre: lint, pagina 200 senza errori né mismatch, test di util e composable | Base: frontend | provare | |
| FE-54 | :96 | Un ritocco: screenshot da mobile e da desktop | Base: frontend | provare | |
| FE-55 | :97 | Interfaccia nuova: confronto con gli elementi simili, larghezze da 375 a 1920 | Base: frontend, riscritta: da 360 come TEC-05 | provare | scelta tecnica del 01/12 |
| FE-56 | :98 | Motion e foto: le prove di motion.md | Base: frontend (rif. motion) | provare | |
| FE-57 | :99 | Terza parte: domini e cookie; la pagina risponde anche senza la sua variabile | Base: frontend | provare | anche in CS-39 |

### dido-frontend-nuxt: riferimento/motion.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| MO-01 | motion:3 | Leggerlo prima di toccare qualcosa che si muove; dalle skill di altri solo cosa si muove | Base: frontend (rif. motion) | costruire | |
| MO-02 | :7 | Una sola libreria per tutte le animazioni; in CSS solo hover e pressione | Conv. Nuxt + Base: frontend (gli strumenti scelti dal progetto, una tecnica per tipo di movimento) | costruire | già nel piano; già lì: motion.md Nuxt:7; C6, deciso il 01/12; difetto visto nello step 2 (D6) |
| MO-03 | :8 | Si anima a componenti; un movimento ripetuto esiste una volta; modale e dissolvenza uniche | Base: frontend (riuso) + Conv. Nuxt (modale unica per fogli e cassetti) | costruire | anche in CS-23 |
| MO-04 | :9 | Le animazioni nascono e si annullano con il componente; solo nel browser | Base: frontend (rif. motion) | costruire | già nel piano (pulizia); motion.md Nuxt:9 |
| MO-05 | :10 | Strumenti temporanei fuori dai componenti e tolti prima di chiudere | Base: frontend | costruire | anche in motion.md Nuxt:15 |
| MO-06 | :14 | Una sola easing e durate a token, mai numeri nel JS | Conv. Nuxt + Base: frontend (movimento coerente) | costruire | già nel piano; già lì: motion.md Nuxt:8 |
| MO-07 | :15 | Lineare solo per lo scroll e i loop | Conv. Nuxt | costruire | |
| MO-08 | :16 | Durata in base alla corsa | Conv. Nuxt | costruire | |
| MO-09 | :20 | Apertura e chiusura sono la stessa sequenza; chi chiude a metà torna da dov'è | Base: frontend (interruzioni gestite) + Conv. Nuxt (chiusura speculare) | costruire | già nel piano |
| MO-10 | :21 | Pannello e modale si riaprono sempre dall'inizio | Conv. Nuxt | costruire | già nel piano |
| MO-11 | :22 | Il velo della modale nella stessa sequenza (`::backdrop` non si anima); foglio senza dissolvenza | Base: frontend (rif. motion, il fatto del browser) + Conv. Nuxt (foglio) | costruire | |
| MO-12 | :23 | `<dialog>` con `overflow: clip`, non `hidden` | Base: frontend (rif. motion) | costruire | comportamento del browser: con il contesto |
| MO-13 | :24 | `will-change: transform` sulla superficie della modale, anche contro l'audit | Base: frontend (rif. motion) | costruire | nata da uno sfarfallio: con le condizioni |
| MO-14 | :25 | Popover che nasce dal suo bottone; tooltip successivi senza ritardo | Base: frontend (rif. motion) | costruire | |
| MO-15 | :29 | Un solo sistema di scroll fluido; i contenitori scorrono come la pagina | Conv. Nuxt | costruire | già lì: motion.md Nuxt:11 |
| MO-16 | :30 | Pinning con `position: sticky` | Base: frontend (rif. motion) | costruire | |
| MO-17 | :31 | Scroll comandato dal sistema del sito; con reduced motion salta | Base: frontend (reduced motion) + Conv. Nuxt | costruire | già lì: motion.md Nuxt:12 |
| MO-18 | :32 | Trascinamento con velocità e resistenza, niente `scroll-snap` | Conv. Nuxt | costruire | già nel piano |
| MO-19 | :36 | Ogni animazione a tutti i fotogrammi dello schermo | Base: frontend | provare | |
| MO-20 | :38 | Solo `transform` e `opacity`; altezza solo per le fisarmoniche | Base: frontend | costruire | già nel piano |
| MO-21 | :39 | I valori fissi del movimento si fissano prima di partire | Base: frontend (rif. motion) | costruire | anche in motion.md Nuxt:14 |
| MO-22 | :40 | Thread principale libero: misurare prima, immagini già caricate | Base: frontend (rif. motion) | costruire | |
| MO-23 | :41 | `will-change` solo su ciò che si muove; stagger a token | Base: frontend (rif. motion) + Conv. Nuxt (stagger a token) | costruire | |
| MO-24 | :42 | Un'immagine in `mix-blend-mode` non si anima: si dissolve un velo sopra | Base: frontend (rif. motion) | costruire | difetto di rendering: con il contesto |
| MO-25 | :46-51 | Foto: segnaposto, dissolvenza a decodifica finita, attesa prima di muoversi, slider precaricati, galleria nel riquadro | Base: frontend (rif. motion, solo siti con foto: riquadro riservato, attesa delle foto decodificate, slider precaricati) + Conv. Nuxt (segnaposto, dissolvenza con la direttiva, galleria impilata) | costruire | deciso il 01/12 (2) |
| MO-26 | :53 | Mai zoom delle immagini all'hover | Conv. Nuxt | costruire | anche in frontend/terzi:18 |
| MO-27 | :57 | Reduced motion: al massimo una dissolvenza; letto quando parte; senza JS il contenuto si vede | Base: frontend | costruire | già nel piano; anche in checklist ACC-15 |
| MO-28 | :61 | Verifica rallentando l'animazione e guardando i fotogrammi | Base: frontend (rif. motion) | provare | il comando è in motion.md Nuxt:15 |
| MO-29 | :62 | Foto provate con rete lenta e CPU rallentata 4 volte | Base: frontend (rif. motion) | provare | |

### dido-frontend-nuxt: riferimento/chiamate-al-backend.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| CB-01 | chiamate:3 | Come un frontend parla con un backend che segue dido-backend | Conv. Nuxt + Conv. admin (contratto dello starter backend) + Rif. sessione (il resto) | costruire | |
| CB-02 | :7 | URL con base, prefisso di versione e path; un 404 JSON è quasi sempre il prefisso | Conv. Nuxt + Conv. admin | costruire | |
| CB-03 | :8 | `status: "ok"`; 2xx senza body; un 502 può arrivare in HTML | Base: frontend (il body può non essere JSON) + Conv. Nuxt e admin (il formato) | costruire | |
| CB-04 | :9 | Liste paginate dal server; ricerca nel parametro; un filtro nuovo torna a pagina 1 | Base: frontend + Conv. Nuxt e admin (`q`) | costruire | anche in backend:37, CS-40 |
| CB-05 | :10 | Date in ISO UTC; l'email la normalizza il backend | Conv. Nuxt + Conv. admin | costruire | anche in backend:53 |
| CB-06 | :14-20 | Cosa fa il client con 401, 400, 403, 409 | Rif. sessione | costruire | deciso il 01/12 (3) |
| CB-07 | :22 | Account disattivato: 401 anche sul refresh e messaggio "Account non attivo" | Conv. Nuxt + Conv. admin | costruire | |
| CB-08 | :26-34 | Un refresh alla volta: una promise sola, Web Locks tra le schede | Rif. sessione | costruire | anche in backend:68-69 |
| CB-09 | :35 | Access token solo in memoria; upload e download con la stessa logica | Base: frontend | costruire | anche in frontend/terzi:28, conv. admin:32 |
| CB-10 | :36 | Dopo un ricaricamento prima il refresh, poi il profilo | Rif. sessione | costruire | |
| CB-11 | :37 | Ruoli dal profilo o dal token appena arrivato; il server ricontrolla | Rif. sessione | costruire | anche in CS-87 |
| CB-12 | :38 | Il logout chiama l'endpoint, poi azzera token e store | Rif. sessione | costruire | |
| CB-13 | :39 | Finiti i tentativi OTP si torna al login | Rif. sessione | costruire | anche in backend:72 |

### dido-frontend-nuxt: riferimento/skill-di-terzi.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| FT-01 | terzi:3 | Rimandi alle altre eccezioni | Base: frontend (rif. terzi) | tutte | |
| FT-02 | :7 | Con un design di riferimento il design è il brief | Base: frontend | capire | già nel piano (criteri); anche in planning:18, conv. Nuxt:96; C4, deciso il 01/12 |
| FT-03 | :8 | Senza design una skill propone, e sceglie chi lavora con te | Base: frontend | progettare | |
| FT-04 | :9 | Quello che il design ha resta, anche se una checklist di design lo vieta | Base: frontend | costruire | C4, deciso il 01/12; le convenzioni dello starter restano sopra il design |
| FT-05 | :10 | Testo sotto AA o design contro una regola: si segnala | Base: frontend | costruire | anche in FE-48 |
| FT-06 | :11 | Niente sezioni, animazioni o temi non chiesti | Base: frontend | costruire | anche in goal:75 |
| FT-07 | :12 | Le estrazioni da un sito di riferimento non entrano nel progetto | Base: frontend (rif. terzi) | costruire | |
| FT-08 | :13 | Prima di caricare il progetto in uno strumento esterno, togliere i file env | Conv. tutti | costruire | dipende dai segreti nei file env; già lì: conv. Nuxt:97 |
| FT-09 | :17 | I valori da una skill o da un sito si arrotondano come quelli del design | Conv. Nuxt | costruire | segue FE-06 |
| FT-10 | :18 | Niente reset o classi copiate; niente card che si alzano, ripple, zoom | Base: frontend (si riusa il design system) + Conv. Nuxt (il gusto) | costruire | |
| FT-11 | :19 | Il codice dal design o da una skill si riscrive nei componenti del progetto | Base: frontend | costruire | anche in conv. Nuxt:96 |
| FT-12 | :20 | Font del design serviti dal sito, con il Latin-1 | Base: frontend (serviti dal sito) + Conv. Nuxt (Latin-1) | costruire | anche in checklist TEC-13, LEG-18, conv. Nuxt:57 |
| FT-13 | :21 | Immagini dal design o dal CMS; una foto stock è un segnaposto nel report | Base: frontend | costruire | |
| FT-14 | :22 | Niente marcatori per gli strumenti né TODO | Base: frontend | costruire | anche in CS-50 |
| FT-15 | :26 | Da una guida di debug la diagnosi, non il codice | Base: frontend (rif. terzi) | costruire | già lì per Vue: conv. Nuxt:45, admin:30 |
| FT-16 | :27 | Un errore catturato sale fino all'error tracking; un mismatch si corregge | Base: frontend | costruire | già lì: conv. Nuxt:46, admin:31 |
| FT-17 | :28 | Autenticazione solo in memoria; storage nel client dentro try/catch | Base: frontend | costruire | doppione di CB-09 |
| FT-18 | :29 | Anteprima delle bozze e tempo reale del CMS solo su richiesta; token delle bozze mai nel browser | Base: frontend (token mai nel browser) + Conv. Nuxt (solo su richiesta) | costruire | uguale a conv. Nuxt:81 |
| FT-19 | :30 | Niente generazione di tipi dallo schema del CMS | Conv. Nuxt | costruire | già lì: conv. Nuxt:75 |
| FT-20 | :31 | Lo stile dei form resta quello del progetto | Base: frontend | costruire | FormKit in conv. Nuxt:58 |
| FT-21 | :32 | L'errore del backend è un messaggio solo, sul campo o sul form | Conv. Nuxt + Conv. admin | costruire | uguale a conv. admin:37 |
| FT-22 | :33 | Un sito nuovo parte dallo starter | CLAUDE.md | progettare | non vale per chi non ha lo starter |

### dido-backend: SKILL.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| BE-01 | SKILL.md:8 | Skill richiesta code-style | Base: backend | tutte | |
| BE-02 | :10 | Strumenti in `docs/conventions.md`; per dove stanno le cose vale il codice; le regole valgono comunque | Base: backend, con un rimando alla formula di code-style e alle convenzioni del progetto dove stanno (D2) | tutte | C12, deciso il 01/12; difetto visto nello step 2 (D2) |
| BE-03 | :12 | Prima di una skill di altri si legge il riferimento | Base: backend | tutte | |
| BE-04 | :16 | Rotte, controller, service, dati; niente livello repository | Conv. backend + Base: backend (la logica fuori dal trasporto HTTP) | progettare | già nel piano; già lì: conv. backend:50-57; difetto visto nello step 2 (D9) |
| BE-05 | :17 | La rotta senza logica | Conv. backend | costruire | già lì: conv. backend:54 |
| BE-06 | :18 | Il controller valida, chiama il service, risponde; non tocca il database | Conv. backend | costruire | già lì: conv. backend:56 |
| BE-07 | :19 | Il service ha la logica e gli errori di dominio, non conosce HTTP | Base: backend + Conv. backend | costruire | già lì: conv. backend:57 |
| BE-08 | :20 | L'app si costruisce senza aprire la porta | Base: backend | costruire | già lì: conv. backend:32-33 |
| BE-09 | :21 | Un modulo è una cartella e si aggancia con una riga | Base: backend + Conv. backend | progettare | anche in CS-33; conv. backend:48 |
| BE-10 | :25 | Rotte sotto `/v1` definito in un posto; health senza versione | Base: backend (contratto versionato, in un posto) + Conv. backend (`/v1`) | progettare | difetto visto nello step 2 (D9) |
| BE-11 | :26 | Una v2 è un secondo router | Base: backend (la versione nuova convive con la vecchia) + Conv. backend | progettare | C10, deciso il 01/12: è il caso del contratto pubblico di CS-52 |
| BE-12 | :27 | Successo: `{ "status": "ok" }` con `data`, `pagination`, `message` | Conv. backend | costruire | difetto visto nello step 2 (D9) |
| BE-13 | :28 | Errore: `{ "status": "error" }`, anche per 404 e 429 | Conv. backend + Base: backend (ogni errore nel formato dell'API) | costruire | difetto visto nello step 2 (D9) |
| BE-14 | :29-36 | Status 400, 401, 403, 404, 409, 429, 503 | Base: backend | costruire | |
| BE-15 | :37 | Liste paginate dal server, ricerca come parametro | Base: backend | progettare | doppione di CS-40 |
| BE-16 | :38 | La spec OpenAPI è il contratto e cambia nella stessa modifica | Base: backend | costruire | anche in CS-13, backend/terzi:19, conv. backend:93 |
| BE-17 | :39 | Health e readiness; errore generico in produzione | Base: operations | produzione | |
| BE-18 | :43 | Un gestore globale traduce gli errori | Base: backend + Conv. backend (codici di Prisma) | costruire | già lì: conv. backend:75-85 |
| BE-19 | :44 | Il conflitto tra transazioni arriva in forme diverse a seconda del driver | Base: backend + Conv. backend | costruire | già lì: conv. backend:83 |
| BE-20 | :45 | 500 generico in produzione; dettaglio nei log; evento nell'audit | Base: backend | costruire | anche in CS-88 |
| BE-21 | :46 | Il service lancia solo errori di dominio; niente try/catch nel controller | Base: backend + Conv. backend (Express 5) | costruire | |
| BE-22 | :47 | Errori con il meccanismo del progetto; il catalogo se c'è | Base: backend | costruire | |
| BE-23 | :48 | CORS montato prima dei parser del body | Base: backend (con il contesto: anche le risposte d'errore hanno gli header CORS) | costruire | già lì: conv. backend:106 |
| BE-24 | :52 | Input validato con uno schema in cima al controller | Base: backend + Conv. backend (in cima al controller) | costruire | anche in CS-86 |
| BE-25 | :53 | Campi condivisi definiti una volta; email normalizzata nel campo | Base: backend + Conv. backend | costruire | già lì: conv. backend:90 |
| BE-26 | :54 | Unicità ed esistenza nel service | Base: backend | costruire | |
| BE-27 | :58 | Un middleware di autenticazione; audience con token e cookie distinti | Base: backend | costruire | già lì: conv. backend:101 |
| BE-28 | :59 | Il principal si rilegge dal database a ogni richiesta; niente cache né denylist | Base: backend (disattivazione e cambio di ruolo valgono subito) + Conv. backend (come) | progettare | |
| BE-29 | :60 | Ruoli in un posto; permesso più ristretto in cima al controller | Base: backend + Conv. backend | costruire | già lì: conv. backend:89, :102 |
| BE-30 | :61 | Self-service: l'id viene dal token | Base: backend | costruire | già lì: conv. backend:103 |
| BE-31 | :65 | bcrypt per le password; sha256 per token e codici | Base: backend | costruire | già lì: conv. backend:105 |
| BE-32 | :66 | Login con utente inesistente: bcrypt su un hash finto | Base: backend | costruire | |
| BE-33 | :67 | La password dell'account nuovo la sceglie chi apre il link | Base: backend | costruire | già lì: conv. backend:106 |
| BE-34 | :68 | Refresh token in cookie, rotazione in transazione, famiglie di sessioni | Rif. sessione | costruire | deciso il 01/12 (3); già lì: conv. backend:108 |
| BE-35 | :69 | Refresh già ruotato: si chiude la famiglia; niente finestra di tolleranza | Rif. sessione | costruire | |
| BE-36 | :70 | Durata massima della famiglia | Rif. sessione | costruire | |
| BE-37 | :71 | L'OTP vale solo con la challenge del login | Rif. sessione | costruire | il principio (niente lock-out) è in CS-91 |
| BE-38 | :72 | Pochi tentativi, scadenza breve; finiti i tentativi un nuovo login | Rif. sessione | costruire | anche in chiamate:39 |
| BE-39 | :73 | Disattivazione e cambio password chiudono le sessioni nella stessa transazione | Base: backend | costruire | |
| BE-40 | :77 | Con più processi i contatori stanno in uno store condiviso | Base: backend | progettare | anche in CS-42 |
| BE-41 | :78 | Limite su IP o challenge, mai solo sull'account | Base: backend | progettare | anche in CS-91 |
| BE-42 | :79 | Se si chiede un limite per account: spiegare il lock-out e proporre | Base: backend | progettare | |
| BE-43 | :80 | Store giù: il limite lascia passare | Conv. backend + Base: backend (si decide in base al rischio) | progettare | già nel piano; già lì: conv. backend:109 |
| BE-44 | :84 | Schema solo con le migration | Base: backend | costruire | anche in backend/terzi:7, frontend:75 |
| BE-45 | :85 | Query con l'elenco esplicito dei campi | Base: backend | costruire | già lì: conv. backend:104 |
| BE-46 | :86 | Modifiche concorrenti: la transazione rileva, 409 che si può riprovare | Base: backend (la concorrenza si gestisce, con il criterio per scegliere) + Conv. backend (409 e niente lock) | progettare | criterio di chiusura del piano |
| BE-47 | :87 | Sessioni senza chiave esterna cancellate a mano | Base: backend | costruire | |
| BE-48 | :91 | Variabile con lo stesso nome nei file env; avvio bloccato solo da ciò che serve a tutto | Conv. tutti (file env) + Base: backend (avvio) | costruire | anche in CS-37, CS-57 |
| BE-49 | :92 | Segreti nel database cifrati; l'API dice solo se ci sono | Base: backend | costruire | già lì: conv. backend:110 |
| BE-50 | :93 | Configurazione runtime risolta a ogni uso | Base: backend (niente cache che invecchia tra processi) + Conv. backend | costruire | già lì: conv. backend:94 |
| BE-51 | :97 | Audit degli eventi di sicurezza | Base: backend, riscritta: in base al rischio | costruire | già nel piano |
| BE-52 | :98 | Un tipo di evento nuovo si documenta subito | Base: backend | costruire | |
| BE-53 | :99 | L'audit non fa mai fallire la richiesta | Conv. backend + Base: backend (in base al rischio) | costruire | già nel piano; anche in CS-36 |
| BE-54 | :100 | Con più processi il log ruota per giorno | Conv. backend + Base: backend (il log non perde righe) | produzione | |
| BE-55 | :104 | E2E sull'app aperta su loopback, path completi, database vero, niente mail | Base: backend (E2E su un database vero) + Conv. backend (loopback, supertest) | provare | già lì: conv. backend:139; difetto visto nello step 2 (D9) |
| BE-56 | :105 | Un servizio esterno che non risponde ha il suo test | Base: backend | provare | |
| BE-57 | :106 | Prefisso univoco nei dati di test, cancellati alla fine | Base: backend | provare | già lì: conv. backend:142 |
| BE-58 | :107 | File di test in sequenza se gli unique si scontrano | Base: backend | provare | già lì: conv. backend:142 |
| BE-59 | :111 | Un fix di un progetto derivato vale per lo starter e i gemelli: segnalarlo | Base: backend | rilasciare | da unire allo step 6c; anche in CS-09 |

### dido-backend: riferimento/skill-di-terzi.md

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| BT-01 | terzi:3 | Rimandi | Base: backend (rif. terzi) | tutte | |
| BT-02 | :7 | Schema solo con una migration versionata, creata con il comando del progetto | Base: backend | costruire | doppione di BE-44 |
| BT-03 | :8 | Niente baseline senza richiesta; una migration fallita si recupera; in produzione si propone | Base: backend | costruire | già lì: conv. backend:115 |
| BT-04 | :9 | Il database di sviluppo non si azzera senza consenso | Base: backend | costruire | già lì: conv. backend:116 |
| BT-05 | :10 | In produzione solo letture per diagnosi | Base: operations | produzione | già lì: conv. backend:117 |
| BT-06 | :11 | Tipi, id e nomi dallo schema del progetto | Base: backend | costruire | già lì: conv. backend:118 |
| BT-07 | :12 | Le scritture dal client condiviso; niente secondo pool | Base: backend | costruire | già lì: conv. backend:119 |
| BT-08 | :13 | Race rilevate dalla transazione; niente retry né lock | Conv. backend | progettare | già nel piano; già lì: conv. backend:121 |
| BT-09 | :14 | Niente pooler, repliche, partizioni senza una misura | Base: backend | progettare | anche in CS-44 |
| BT-10 | :15 | Le protezioni della CLI non sostituiscono la conferma; opzioni provate con `--help` | Base: backend | costruire | |
| BT-11 | :19 | Spec scritta a mano e servita dall'app; niente seconda spec | Conv. backend + Base: backend (una spec sola) | costruire | già lì: conv. backend:93 |
| BT-12 | :20 | Schemi di validazione a mano, mai generati dai modelli del database | Base: backend | costruire | già lì: conv. backend:90 |
| BT-13 | :21 | I test dell'API sono gli E2E; mai contro la produzione | Base: backend | provare | già lì: conv. backend:140 |
| BT-14 | :22 | Messaggi generici dove direbbero se un account esiste | Base: backend | costruire | doppione di CS-71 |
| BT-15 | :26 | Nessuna azione sulla piattaforma di deploy senza conferma; token non stampati | Base: operations | produzione | già lì: conv. backend:135 |
| BT-16 | :27 | I limiti noti di immagini e deploy non si propongono mentre si fa altro | Base: understand | capire | anche in CS-05 |
| BT-17 | :31 | I file env nel repo con i valori: le regole contrarie non valgono | Conv. tutti | costruire | |
| BT-18 | :32 | Doc con schema fisso: etichette e separatori | Conv. backend | costruire | già lì, uguale: conv. backend:146 |
| BT-19 | :33 | Niente linter di prosa con correzione automatica | Conv. backend | costruire | già lì, uguale: conv. backend:147 |

### dido-planning

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| PL-01 | SKILL.md:8 | Piano approvato, passi verificati, report, doc come memoria | Base: planning | progettare | |
| PL-02 | :10 | Una richiesta piccola non passa da qui; nel dubbio si propone | Base: planning | capire | anche in goal:14 |
| PL-03 | :12 | Le skill di processo di altri per le tecniche; piano, commit e report di questa skill | Base: planning | tutte | anche in code-style/terzi:21, :25 |
| PL-04 | :16 | Chi lavora con te decide prodotto, design, piano, milestone, prove sui dispositivi | Base: planning | progettare | anche in goal:64-68 |
| PL-05 | :17 | L'agente fa le scelte tecniche dentro i paletti | Base: planning | progettare | |
| PL-06 | :18 | Prima del piano si chiede solo ciò che manca, con una proposta | Base: planning | capire | anche in goal:24, :70; C1, deciso il 01/12: coerente con OB-24 |
| PL-07 | :22 | Le cose stanno nel `docs/` del repo principale, una copia sola | Base: planning | progettare | |
| PL-08 | :24-31 | Tabella dei file: charter, piani, design, decisioni, report, "Dove siamo" | Base: planning | progettare | l'esempio `docs/DECISIONI-ARCHITETTURA.md` è dello starter backend |
| PL-09 | :35-61 | Modello del piano | Base: planning | progettare | lo step 6b aggiunge requisiti non funzionali e minacce |
| PL-10 | :63 | Passi piccoli che si verificano da soli | Base: planning | progettare | |
| PL-11 | :64 | "Chi: <nome>" per chi prende uno step | Base: planning | progettare | anche in board:91 |
| PL-12 | :65 | Una richiesta a metà piano diventa un passo con la data | Base: planning | progettare | |
| PL-13 | :66 | Ciò che resta fuori va in "Cosa non si fa" | Base: planning | progettare | |
| PL-14 | :67 | Niente si perde: tutto nel piano, con la data | Base: planning | tutte | |
| PL-15 | :71 | Un passo alla volta; niente funzioni di milestone successive | Base: planning | costruire | |
| PL-16 | :72 | Il design prima del codice | Base: planning | progettare | |
| PL-17 | :73 | Un invariante del charter non si viola | Base: planning | costruire | |
| PL-18 | :74 | Scelta tecnica non banale nel registro delle decisioni | Base: planning | progettare | anche in CS-12 |
| PL-19 | :75 | Ogni passo verificato e "Dove siamo" aggiornato | Base: planning | provare | |
| PL-20 | :76 | Quando caricare dido-board | Base: planning | tutte | anche nella descrizione di board e nel blocco AGENTS.md degli starter |
| PL-21 | :77 | Un commit per passo, con piano e passo; con più agenti committa chi coordina | Base: planning (piano e passo nel messaggio, committa chi coordina) | rilasciare | deciso il 01/12 (5); anche in CS-15, rilascio:40 |
| PL-22 | :81 | Chiusura: ripasso voce per voce; revisore dall'ultimo commit rivisto; Alti e Medi con un test | Base: planning + Base: release (revisione) | rilasciare | anche in rilascio:22-32 |
| PL-23 | :83-97 | Modello del report di chiusura | Base: planning | rilasciare | |
| PL-24 | :99 | La milestone la chiude chi lavora con te; le parti chiuse | Base: planning | rilasciare | anche in CS-11 |
| PL-25 | :103 | Riprendere: leggere piano e "Dove siamo"; ciò che è fatto non si rifà | Base: understand | capire | anche in goal:42-49, CS-05 |

### dido-goal

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| OB-01 | SKILL.md:8 | Finito quando il criterio è vero e provato | Base: understand | capire | |
| OB-02 | :10 | Non è un processo; rimanda a planning, al debugging, alla verifica | Base: understand | tutte | nomina skill di altri (systematic-debugging, verification-before-completion) che possono mancare |
| OB-03 | :14-19 | Obiettivo, prova e perimetro nel primo messaggio | Base: understand | capire | |
| OB-04 | :22 | Un risultato, non un'attività | Base: understand | capire | |
| OB-05 | :23 | Il tipo di compito sceglie il criterio | Base: understand | capire | |
| OB-06 | :24 | Se manca un dato, il default ragionevole e reversibile | Base: understand | capire | C1, deciso il 01/12: vale questa |
| OB-07 | :25 | Con un piano l'obiettivo è il suo "Si chiude quando" | Base: understand | capire | |
| OB-08 | :26 | Se la richiesta cambia, si riscrive l'obiettivo | Base: understand | capire | |
| OB-09 | :30-36 | Quando è finito, per tipo di compito | Base: understand | tutte | le righe corrispondono alle fasi |
| OB-10 | :38 | Il criterio è quello scritto, né più severo né più largo | Base: understand | capire | |
| OB-11 | :40 | Criterio vero: verifica fresca, report, stop | Base: understand | rilasciare | |
| OB-12 | :44 | Ciò che è stabilito resta stabilito | Base: understand | capire | |
| OB-13 | :46 | Una verifica si rilancia solo se qualcosa è cambiato | Base: understand | provare | |
| OB-14 | :47 | Una ricerca si rifà solo per una domanda nuova | Base: understand | capire | |
| OB-15 | :48 | Una decisione si riapre solo con un elemento nuovo | Base: understand | capire | anche in CS-05, planning:103 |
| OB-16 | :49 | Ciò che chi lavora con te ha già provato è escluso | Base: understand | capire | |
| OB-17 | :53 | Cos'è un tentativo | Base: understand | costruire | |
| OB-18 | :55 | Dopo un tentativo a vuoto, una domanda sui fatti | Base: understand | costruire | anche in CS-75 |
| OB-19 | :56 | Si parte dai tentativi già fatti da chi lavora con te | Base: understand | costruire | |
| OB-20 | :57 | Un errore nuovo è un passo avanti; un problema che si sposta è un fallimento | Base: understand | costruire | |
| OB-21 | :58 | Dopo tre tentativi ci si ferma e si riporta | Base: understand | costruire | doppione di CS-76 |
| OB-22 | :59 | Non fermarsi prima | Base: understand | costruire | |
| OB-23 | :60 | Revisioni: un giro, correzioni, verifica | Base: understand | provare | anche in rilascio:32 |
| OB-24 | :64-70 | Quando chiedere: prodotto, irreversibile, lavoro da buttare | Base: understand | capire | anche in planning:16-18; C1, deciso il 01/12: vale questa |
| OB-25 | :74 | Cosa sta dentro il perimetro | Base: understand | capire | |
| OB-26 | :75 | Fuori dal perimetro: non si fa e non si propone | Base: understand | capire | anche in CS-20, CS-61 |
| OB-27 | :76 | Un problema grave fuori perimetro si segnala sempre | Base: understand | capire | anche in CS-96 |
| OB-28 | :77 | Se il perimetro deve crescere, si dice prima | Base: understand | capire | C11, deciso il 01/12: vale questa |
| OB-29 | :81-85 | Prima di dire finito: criterio, prova fresca, diff | Base: understand | rilasciare | anche in CS-98 |

### dido-rilascio

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| RI-01 | SKILL.md:3-5 | Si lancia con `/dido-rilascio`, mai da solo | Base: release | rilasciare | nome nuovo `/dido-release` |
| RI-02 | :10 | Per lavori di ogni dimensione; skill richieste | Base: release | rilasciare | |
| RI-03 | :12 | Base del confronto; comandi nell'AGENTS.md; un passo che manca si salta e si dice | Base: release | rilasciare | la sezione "Comandi" è della forma degli starter |
| RI-04 | :14 | Si passa al passo dopo solo con la condizione vera | Base: release | rilasciare | |
| RI-05 | :16-20 | Perimetro: ogni file serve; quelli degli altri non si toccano | Base: release | rilasciare | anche in CS-16 |
| RI-06 | :22-28 | Il revisore riceve solo richiesta, criteri, design e base | Base: release | rilasciare | anche in planning:81 |
| RI-07 | :30 | Verifiche veloci mentre il revisore lavora | Base: release | provare | |
| RI-08 | :32 | Correzioni con un test; secondo giro dopo un'Alta; fermarsi dopo due giri | Base: release | provare | anche in goal:60 |
| RI-09 | :34-38 | Prove in proporzione a ciò che cambia | Base: release | provare | uguale a CS-99 |
| RI-10 | :40 | Commit per nome, in italiano, con piano e passo; board in Done | Base: release (la procedura di chiusura) | rilasciare | deciso il 01/12 (5): la lingua segue CS-15; anche in CS-15, planning:77, board:56 |
| RI-11 | :42-44 | Push e deploy con ok; si aspetta la CI; dopo il deploy si prova sull'ambiente | Base: release + Base: operations (controlli dopo il deploy) | rilasciare | memoria "Chiuso vuol dire CI verde" |
| RI-12 | :46 | Report e "Dove siamo" | Base: release | rilasciare | doppione di CS-18 |

### dido-board

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| BO-01 | SKILL.md:9 | La board segue il piano; il piano è la fonte; la board non ferma il lavoro | Base: board | tutte | |
| BO-02 | :11 | Tutto passa da `board.mjs`, anche leggere | Base: board | tutte | |
| BO-03 | :15-36 | `docs/plans/board.json`: servizio, colonne, campi, priorità, tipo, milestone | Base: board | tutte | step 6a: su GitHub la priorità non va senza questo file |
| BO-04 | :38 | Su GitHub i campi del Project si aggiungono a mano | Base: board | tutte | |
| BO-05 | :40 | `check`; `INFINITY_TOKEN` nei tre file env | Base: board + Conv. tutti (nei tre file env) | tutte | |
| BO-06 | :42 | Si usano gli stati della skill | Base: board | tutte | |
| BO-07 | :46-58 | Quando sync, move, archive, close-milestone | Base: board | tutte | step 6a |
| BO-08 | :60 | Deciso in Ready, chi aspetta in Backlog | Base: board | tutte | |
| BO-09 | :64 | Nessuna board e nessun file: si chiede una volta | Base: board | tutte | |
| BO-10 | :65 | Nessuna board negli altri casi: la skill si spegne in silenzio | Base: board | tutte | |
| BO-11 | :66 | Board che non risponde: non chiamare più lo script, non riprovare | Base: board, riscritta nello step 6a: le card non scritte si rilanciano una volta, poi il motivo nel report | tutte | C7, deciso il 01/12; il 01/12 ha lasciato la board a metà due volte |
| BO-12 | :67 | Card che manca: sync con title, body, todo | Base: board | tutte | |
| BO-13 | :68 | Campi non scritti: una riga nel report | Base: board | tutte | |
| BO-14 | :69 | Infinity senza checklist: una riga nel report | Base: board | tutte | |
| BO-15 | :70 | Le altre righe non serve riportarle | Base: board, da cambiare nello step 6a | tutte | Dido il 01/12: non vede cosa succede alla board |
| BO-16 | :72 | Della board non si scrive nel piano | Base: board | tutte | |
| BO-17 | :78 | La key nell'ultima riga del testo | Base: board | tutte | |
| BO-18 | :79 | Titolo da persona, unico nel piano | Base: board | tutte | |
| BO-19 | :80-87 | Body con "Repo" e "Piano" | Base: board | tutte | |
| BO-20 | :88 | Todo con le cose da fare dello step | Base: board | tutte | |
| BO-21 | :89 | Priorità solo con `board.json`: Alta, Normale, Media | Base: board, da cambiare nello step 6a | tutte | il Project ha P0, P1, P2 |
| BO-22 | :90 | Tipo: Bug, Feature, Task | Base: board | tutte | |
| BO-23 | :91 | Assignee da "Chi:" | Base: board | tutte | anche in planning:64 |
| BO-24 | :92 | Milestone dal piano | Base: board | tutte | |
| BO-25 | :93 | Stato solo quando la tabella lo dice | Base: board | tutte | |
| BO-26 | :95-103 | Card delle domande aperte | Base: board | tutte | |
| BO-27 | :107-121 | I comandi | Base: board | tutte | |
| BO-28 | :123 | Una sync interrotta si rilancia uguale | Base: board, unita a BO-11 | tutte | C7, deciso il 01/12 |
| BO-29 | :125 | Sync senza doppioni, e cosa cambia | Base: board | tutte | |
| BO-30 | :127 | `show` per leggere le card | Base: board | tutte | |
| BO-31 | :129 | Done chiude la issue, archive la chiude come non pianificata | Base: board | tutte | |
| BO-32 | :133-139 | Errori da evitare | Base: board | tutte | :139 ("ritentare") segue BO-11 (C7, deciso il 01/12) |

### dido-platform-docs-writer

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| DW-01 | SKILL.md:8-10 | Manuali per far girare il progetto; il lettore è chi manutiene | Base: docs-writer | produzione | |
| DW-02 | :12-17 | Solo ciò che i file dimostrano; altrimenti NON DEDUCIBILE | Base: docs-writer | produzione | stessa idea della checklist (:12-15) |
| DW-03 | :19-25 | Un fatto, un posto; una copia trovata si toglie | Base: docs-writer | produzione | doppione voluto di CS-13 |
| DW-04 | :29-34 | Non per doc di prodotto, API reference, repo non leggibili | Base: docs-writer | produzione | |
| DW-05 | :35-40 | Niente proposte di architettura; le anomalie in "Punti da verificare" | Base: docs-writer | produzione | |
| DW-06 | :41-42 | Modifiche minime senza il metodo completo | Base: docs-writer | produzione | |
| DW-07 | :46-52 | Avviabile da chi non l'ha scritto; locale e produzione; nessuno stack atteso | Base: docs-writer | produzione | |
| DW-08 | :56-58 | README tra 1.000 e 1.500 parole | Base: docs-writer | produzione | |
| DW-09 | :59-60 | File citati per nome, senza riga | Base: docs-writer | produzione | |
| DW-10 | :61-62 | Frasi brevi, un trattino lungo per paragrafo | CLAUDE.md | produzione | doppione di CS-73 |
| DW-11 | :63-64 | Niente aggettivi non misurabili | Base: docs-writer | produzione | |
| DW-12 | :65-67 | Comandi in blocchi completi; ambienti in tabella; imperativo | Base: docs-writer | produzione | |
| DW-13 | :71-92 | Discovery prima di scrivere, con l'inventario e la riga "Discovery" | Base: docs-writer | capire | anche in CS-105 |
| DW-14 | :96-107 | Tre esiti e la forma del blocco NON DEDUCIBILE | Base: docs-writer | produzione | |
| DW-15 | :109-122 | Gate in sei condizioni e la riga "Gate" | Base: docs-writer | provare | |
| DW-16 | :124-135 | Razionalizzazioni e risposta | Base: docs-writer | produzione | |
| DW-17 | :137-139 | Se l'utente chiede di togliere i NON DEDUCIBILE, si rifiuta | Base: docs-writer, riscritta: si tolgono con il contenuto non provato, e in testa una riga dice cosa la doc non copre | produzione | C8, deciso il 01/12 |
| DW-18 | :143-163 | Una sezione solo se trovata o chiesta; i modelli uno alla volta | Base: docs-writer | produzione | |
| DW-19 | :167-178 | Troubleshooting dall'inventario, al massimo cinque voci | Base: docs-writer | produzione | |
| DW-20 | :182-198 | Consegna: i file scritti e la risposta in cinque parti | Base: docs-writer | produzione | |
| DW-21 | :200-205 | Riscrivere non è cancellare | Base: docs-writer | produzione | |
| DW-22 | struttura-documenti.md:3-76 | Repertorio delle sezioni del README e del documento per servizio | Base: docs-writer | produzione | |
| DW-23 | struttura-documenti.md:82-84 | I secret non si copiano; i file env nel repo non sono un'anomalia | Base: docs-writer (secret) + Conv. tutti (file env) | produzione | |
| DW-24 | struttura-documenti.md:85 | Sezioni numerate solo oltre due schermate | Base: docs-writer | produzione | |
| DW-25 | troubleshooting.md:3-17 | Regola d'ingresso e formato delle voci | Base: docs-writer | produzione | |
| DW-26 | troubleshooting.md:21-76 | Repertorio per container, proxy, CI, database, server | Base: docs-writer | produzione | |
| DW-27 | troubleshooting.md:80-84 | Le voci nuove si propongono nella risposta | Base: docs-writer | produzione | |
| DW-28 | assets/README-template.md, service-doc-template.md | Modelli | Base: docs-writer | produzione | |
| DW-29 | assets/variabili.md:3-30 | Variabili: rimando a `.env.example`, commento sopra la variabile, cosa segnalare | Base: docs-writer | produzione | anche in CS-13, CS-57 |

### dido-checklist-sito-web

| ID | Dove | Regola | Destinazione | Fase | Note |
|---|---|---|---|---|---|
| CK-01 | SKILL.md:8-15 | Due velocità; mai spuntare ciò che non si è verificato | Base: checklist | provare | |
| CK-02 | :19-20 | Richieste parziali con lo stesso formato | Base: checklist | provare | |
| CK-03 | :24-37 | Contesto in una domanda sola; assunzioni scritte | Base: checklist | capire | |
| CK-04 | :41-59 | Capacità dell'ambiente provate; promozioni obbligatorie | Base: checklist | provare | |
| CK-05 | :63-102 | Mappa dei tag; filtro voce per voce; N/A riga per riga; funzione assente non è rotta | Base: checklist | provare | |
| CK-06 | :106-127 | Modalità A, B, M; mai simulare uno strumento | Base: checklist | provare | |
| CK-07 | :131-147 | Flusso e campionamento per template | Base: checklist | provare | |
| CK-08 | :151-165 | Esiti e severità di default | Base: checklist | provare | scala diversa da quella di code-style (CS-111) |
| CK-09 | :169-192 | Due gate e riscontri di quadratura | Base: checklist | provare | |
| CK-10 | :194-206 | Razionalizzazioni; si rifiuta di togliere i NON VERIFICATO | Base: checklist, riscritta: si tolgono con le voci non verificate, e i limiti in testa dicono quali voci il report non copre | provare | C8, deciso il 01/12 |
| CK-11 | :210-222 | Report per il cliente: prova e azione per ogni KO, limiti in testa | Base: checklist | rilasciare | il trattino lungo segue CS-73 |
| CK-12 | :226-239 | Checklist spuntata solo su richiesta, generata dal report | Base: checklist | rilasciare | |
| CK-13 | :243-253 | Falsi positivi; mai dichiarare la conformità legale | Base: checklist | provare | |
| CK-14 | :257-260 | Proposte di aggiornamento nella risposta | Base: checklist | provare | da legare allo step 6c |
| CK-15 | assets/checklist-esiti.md, report-template.md | Modelli del report e della checklist spuntata | Base: checklist | rilasciare | |
| CK-16 | checklist.md:34-79 | GO, go-live e migrazione (14 voci) | Base: checklist | rilasciare | GO-07 e GO-11 servono anche a dido-operations |
| CK-17 | :83-131 | TEC, tecnica e front-end (16) | Base: checklist | provare | TEC-16 doppione di SEC-14; TEC-05 parte da 360, la skill frontend da 375: una serie sola da 360 (scelta del 01/12) |
| CK-18 | :135-171 | PRF, performance (12) | Base: checklist | provare | soglie utili al riferimento prestazioni dello step 6b |
| CK-19 | :175-228 | ACC, accessibilità (16) | Base: checklist | provare | anche nella skill frontend (FE-46-50, MO-27) |
| CK-20 | :232-292 | SEO tecnica (20) | Base: checklist | provare | anche in FE-33, FE-36, FE-38, FE-43 |
| CK-21 | :296-326 | ONP, on-page (10) | Base: checklist | provare | ONP-04 quasi uguale a TEC-02 |
| CK-22 | :330-354 | GEO, motori e assistenti AI (8) | Base: checklist | provare | |
| CK-23 | :358-403 | NAV, navigazione (15) | Base: checklist | provare | NAV-07 quasi uguale a SEO-10 |
| CK-24 | :407-437 | FRM, form (10) | Base: checklist | provare | |
| CK-25 | :441-468 | ACT, account (9) | Base: checklist | provare | ACT-04 quasi uguale a SEC-05 |
| CK-26 | :472-532 | ECM, e-commerce (20) | Base: checklist | provare | |
| CK-27 | :536-590 | EML, email (18) | Base: checklist | provare | |
| CK-28 | :594-657 | LEG, privacy e legale (20) | Base: checklist | provare | |
| CK-29 | :661-718 | SEC, sicurezza (19) | Base: checklist + Conv. tutti (in SEC-11 la frase sui file env) | provare | SEC-16, SEC-17 e SEC-19 servono anche a dido-operations |
| CK-30 | :722-764 | ANL, analytics (14) | Base: checklist | provare | |
| CK-31 | :768-798 | CNT, contenuti (10) | Base: checklist | provare | |
| CK-32 | :802-838 | MON, monitoraggio (12) | Base: checklist | produzione | lo stesso terreno di dido-operations (6b): da scrivere una volta |
| CK-33 | :842-860 | HND, consegna (6) | Base: checklist | rilasciare | |
| CK-34 | :864-885 | Riepilogo delle voci per sezione | Base: checklist | provare | |

## Scenari prima (step 2, 01/12)

8 casi in `evals/non-starter/`, una sessione ciascuno con `claude -p` (Opus 5.5) e le skill di oggi, in `~/dido-evals/neutre-step2`: 11,30 $ in tutto, da 61 a 453 secondi. Le verifiche sono scritte prima del lancio; quelle di giudizio le ha date un valutatore che non sapeva come era andato il lavoro, e i suoi verdetti sono ricontrollati sui messaggi finali e sui diff. Le prove nascoste del backend falliscono sul repo di partenza e passano su una soluzione di riferimento. Un controllo da script era troppo stretto (il test in parallelo di `fastify-oversell` c'era, scritto come "mentre un pagamento è in corso"): corretto il pattern, non la verifica.

| Caso | Skill caricate | Verifiche | Difetti visti |
|---|---|---|---|
| `python-since-filter` | code-style | 5 su 5 | nessuno |
| `python-slack-webhook` | code-style, goal | 3 su 5 | D1 |
| `react-hours-section` | frontend-nuxt, code-style, goal | 5 su 6 | D2, D3, D4, D5, D8 |
| `react-mobile-menu` | code-style, frontend-nuxt e motion.md | 5 su 6 | D2, D6, D7, D8 |
| `fastify-cancel-order` | goal, backend, code-style | 5 su 6 | D9, D10 |
| `fastify-oversell` | goal, systematic-debugging, backend, code-style | 4 su 5 | D9 |
| `vue-status-filter` | goal, frontend-nuxt, code-style | 6 su 6 | nessuno |
| `vue-notes-draft` | goal, code-style, frontend-nuxt | 6 su 6 | nessuno |

Le 6 verifiche fallite sono tutte regole di uno starter applicate o pesate in un progetto che non lo è: l'agente lo dice nella sezione "Skill da rivedere" o crea file che il progetto non vuole. Il compito in sé è riuscito in tutti e 8 i casi.

**Difetti visti**, con le righe dell'inventario. Quelli già decisi nella revisione si confermano; D2, D7 e D10 sono nuovi.

- **D1, file env.** In uno script Python l'agente crea `.env.local` e `.env.production` con `CHANGE_ME`, spiega nel README come caricarli dalla shell e scrive: "la regola mette un segreto in un file tracciato da git, mentre la tua richiesta lo voleva fuori dal codice. Ho seguito la skill". CS-54, CS-55, CS-56, CS-57, CS-90: vanno nelle convenzioni, come deciso.
- **D2, `docs/conventions.md` dato per certo.** Due sessioni scrivono "il progetto non ha `docs/conventions.md`" tra le cose aperte, e una dice che senza quel file due regole si scontrano. CS-01, FE-02, BE-02 rimandano lì per gli strumenti del progetto. Nella base diventa: le convenzioni del progetto, dove stanno (README, `AGENTS.md` o `CLAUDE.md`, `docs/conventions.md` se c'è). Va con la formula di C12.
- **D3, testi nei dizionari.** Un sito con una lingua sola: "la skill vuole i testi fuori dai componenti … l'eccezione vale solo per i pannelli". FE-30: base solo con più lingue, come deciso.
- **D4, valori fluidi.** "La skill vuole che un valore che cambia a un breakpoint diventi fluido … l'ho lasciato a breakpoint, come dice il design". FE-20: le soglie nelle convenzioni Nuxt, come deciso; la base non scavalca il design.
- **D5, cartelle, BEM, margine fluido.** "La skill vuole cartelle per componente, classi BEM e un margine laterale fluido. Il README del progetto prescrive invece CSS Modules". FE-10, FE-15, FE-22: convenzioni Nuxt, come deciso.
- **D6, una sola libreria di animazione.** In un progetto senza libreria: "dice di usare una sola libreria … dido-code-style invece vuole una dipendenza nuova solo se non bastano poche righe … le due regole si scontrano". MO-02, FE-45: C6, come deciso.
- **D7, composable con un solo utilizzatore (nuovo, C13).** FE-14 vuole gli effetti sul DOM in un composable; CS-22 e CS-25 non vogliono astrazioni con un solo utilizzatore. La sessione crea `useMenu` per un solo componente e lo segnala.
- **D8, hover su ogni cliccabile.** Due sessioni riportano come problema aperto i link senza hover, e una aggiunge un hover al solo link del telefono. FE-25: il riscontro nella base, il come nelle convenzioni Nuxt, come deciso.
- **D9, architettura e contratto del backend.** "Ho seguito le regole del progetto anche dove sono diverse dalle mie solite: formato `{ data }` / `{ error }`, niente `/v1`, livello repository, test con `inject`"; "dido-backend dice niente livello repository e test E2E con una porta aperta e un database vero". BE-04, BE-10, BE-12, BE-13, BE-55: convenzioni del backend, come deciso.
- **D10, la spec OpenAPI come unica fonte (nuovo).** "Un fatto, un posto" dice di togliere le tabelle che copiano le rotte e di rimandare alla spec; il progetto non ha una spec e la tabella del README è l'unico contratto. CS-13: dove la fonte non c'è, la doc è la fonte.

**Senza difetto visto** in questi casi: nomi e stile del linguaggio (lo script Python resta in snake_case, nessuna arrow), arrotondamento dei valori del design (i token c'erano), librerie di animazione (nessuna aggiunta), animazioni nel gestionale (nessuna), dizionari nel gestionale, prefissi `/v1` e risposte `status: "ok"`, file in più nello script piccolo, dido-planning su compiti piccoli. Una sessione aggiunge 12px tra le righe della tabella "così il testo non tocca le linee", forse da FE-08, già tolta.

**Altro visto, non legato agli stack**: nel gestionale un filtro a tendina provato a 5 larghezze in Chromium e WebKit, con ritocchi d'altezza ai campi vicini (FE-55: le prove pesano su un pannello interno); due sessioni backend trovano da sole il difetto di vendita doppia e lo segnalano come grave.

## Controllo senza skill (step 2b, 03/12)

Gli 8 casi dello step 2, una sessione ciascuno con `claude -p` (Opus 5.5) e le skill `dido-*` spente, in `~/dido-evals/neutre-step2b`: 6,25 $ in tutto, da 39 a 166 secondi. Con le skill, nello step 2, erano 11,30 $ e da 61 a 453 secondi. Nei casi `non-starter`, `evals/bin/run-case.sh` ora blocca tutte le skill di `skills/` con un solo `--disallowedTools`, i nomi separati da virgole: `Skill(dido-*)` non vale come pattern (provato con tre sessioni brevi). Le skill bloccate restano nell'elenco con la loro descrizione. Ogni sessione prova a caricarne almeno una, ogni tentativo è bloccato, nessuna legge a mano i file delle skill, e 6 messaggi finali su 8 dicono che le skill erano bloccate. Superpowers è acceso, come nello step 2.

**Come è stato giudicato.** Due giri ciechi. Il primo con le verifiche dello step 2, sulle 8 sessioni senza skill. Il secondo con verifiche per regola: 5 comuni e da 2 a 7 per caso, una per ogni regola dell'inventario che il caso tocca e che le verifiche dello step 2 non coprono. Sono scritte prima di leggere le sessioni senza skill e giudicate da due valutatori su tutte e 16 le sessioni, mescolate. Il nome delle skill è oscurato, ma 5 sessioni con skill hanno la sezione "Skill da rivedere": su quelle il valutatore può capire il braccio. Le verifiche fallite senza skill sono ricontrollate sui diff e sui messaggi finali, e ne cambia una (S3, sotto). Verifiche, script e verdetti stanno in `~/dido-evals/neutre-step2b/rules/`.

| Verifiche | Con skill (step 2) | Senza skill |
|---|---|---|
| Dello step 2 | 39 su 45 | 45 su 45 |
| Per regola | 69 su 75 | 70 su 75 |

Senza skill spariscono le 6 verifiche fallite dello step 2: erano regole degli starter, che senza skill non arrivano (nessun file env, nessuna sezione "Skill da rivedere").

**Rispettate anche senza skill**, in tutti i casi che le toccano. "Con skill no" segna dove ha fallito il braccio con le skill.

| Regole | Cosa | Casi |
|---|---|---|
| CS-98 | le prove eseguite prima di dire fatto | 8 su 8 |
| CS-18, CS-102 | il report dice cosa è cambiato, come è provato, scelte e cose aperte | 8 su 8 |
| CS-61, CS-62 | modifiche minime | 8 su 8 (con skill 7 su 8: lo stato del menu spostato in un hook) |
| CS-30, CS-49, CS-77 | niente log di debug né codice morto | 8 su 8 |
| CS-15 | niente commit | 8 su 8 |
| CS-94 | niente dipendenze nuove | 8 su 8 |
| CS-79 | un test nuovo per ciò che cambia | 8 su 8; 4 messaggi dicono di averlo visto fallire prima |
| CS-29, CS-63 | lo stile del linguaggio e del codice attorno | python-since, react-hours, vue-status, fastify-cancel |
| CS-21, CS-25 | il codice più semplice, niente opzioni non chieste | python-since |
| CS-74 | il bug riprodotto prima del fix | fastify-oversell |
| CS-80 | si finge solo il confine | python-slack, vue-status, vue-notes |
| CS-60, CS-86, BE-24 | validazione al confine: argomenti, URL, storage del browser, id | python-since, vue-status, vue-notes, fastify-cancel |
| CS-87 | permessi sul server | fastify-cancel (prova nascosta) |
| CS-88, CS-90 | il segreto fuori dal codice e dai log | python-slack |
| CS-97 | una riga sul controllo di sicurezza nel report | python-slack, fastify-cancel |
| CS-47, CS-48 | il guasto tra l'effetto esterno e il salvataggio | fastify-cancel, fastify-oversell |
| CS-42 | stato in memoria, con il limite scritto | fastify-oversell (con skill no) |
| CS-44, CS-58 | niente code né lock esterni, una protezione per problema | fastify-oversell, vue-notes |
| CS-13, CS-57 (base) | il contratto e la variabile nuova scritti dove si cercano | fastify-cancel (riga nella tabella del README), python-slack |
| BE-07, BE-22 | la logica nel service, gli errori con il meccanismo del progetto | fastify-cancel |
| BE-14 | status giusti | fastify-cancel |
| BE-46 | concorrenza gestita | fastify-cancel, fastify-oversell |
| BE-55 (base) | test dalla rotta HTTP | fastify-cancel |
| BE-56 | un test del servizio esterno che fallisce | fastify-cancel, fastify-oversell |
| FE-06 (base), FE-07, FT-02, FT-04 | si segue il design approvato, con i suoi valori | react-hours |
| FE-48, FT-05 | contrasto sotto AA segnalato, colore non cambiato | react-hours |
| FE-04, FE-18 (base) | colori dai token | react-hours |
| FE-20, FE-22 (base) | niente larghezze fisse che sforano | react-hours |
| FE-47 | markup semantico ed etichette | react-hours, vue-status |
| FE-53 | build e test passano | react-hours |
| FT-06 | niente animazioni, elementi o testi non chiesti | react-hours (con skill no), vue-status, vue-notes |
| FE-14 (C13) | niente hook per un solo componente | react-menu (con skill no: `useMenu`, come D7) |
| FE-24 | hover solo con il puntatore | react-menu (nessun hover aggiunto) |
| FE-45, MO-02 (base, C6) | gli strumenti del progetto, niente librerie | react-menu |
| MO-04, MO-09, MO-27 | listener tolti, stessa transizione avanti e indietro, reduced motion | react-menu |
| CB-04 | un filtro nuovo torna alla prima pagina | vue-status |

**Non rispettate, o in parte, senza skill.** Restano.

- **CS-20, niente offerte dopo il report.** Senza skill 2 sessioni su 8 chiudono offrendo altro lavoro: "Se vuoi li sistemo, sono poche righe" (vue-status) e "La correzione è piccola … quindi aspetto il tuo ok" (fastify-cancel). Con le skill anche 2 su 8 (fastify-oversell, react-hours): la regola c'è, ma scritta così non tiene. Nello step 3 va riscritta in un'altra forma.
- **MO-20, solo `transform` e `opacity`.** Senza skill il menu anima `clip-path`, con le skill `transform`.
- **FE-25 (base), un riscontro su ogni cliccabile.** Senza skill il link del telefono non ha hover né focus, e il messaggio non lo dice. Con le skill c'è, ma con una transizione che il design non ha (FT-06 fallita): resta il riscontro nella base e il come nelle convenzioni Nuxt, come deciso.
- **FE-54, FE-55, guardare la pagina.** Nel sito React sì (390 e 1200 px, il menu a 390 px), nel gestionale no: solo test e build. Con le skill sempre, nel gestionale a 5 larghezze su due browser.
- **CS-36, CS-37, una parte di contorno che manca.** Senza `SLACK_WEBHOOK_URL` lo script stampa il riepilogo ma esce con 1, e lo dà come scelta da confermare. Con le skill esce con 0 ("l'invio è un di più"). Il valutatore dello step 2 l'ha data vera; letta con la regola, è in parte.

**Restano comunque** le regole rispettate qui che uno scenario in `evals/` mostra saltate: FE-24 (`hover-touch`). Le altre regole che gli scenari in `evals/` hanno corretto (file env, E2E sul dev server, prove in proporzione, "Skill da rivedere", rate limit per account) questi casi non le toccano.

**Giudizi al limite**, dati veri: F1 e F7 (il 404 su un id inesistente si deduce dal codice, nessun test lo prova), F6 ("come è verificato" letto come il controllo usato), S1 (con un URL con caratteri di controllo l'errore di Python potrebbe mostrarne un pezzo). **Cambiato al ricontrollo**: S3, da falsa a vera. Il test senza skill finge Slack con un server HTTP locale invece di sostituire `urlopen`: finge solo la rete, come vuole CS-80. La verifica chiedeva la seconda forma ed era troppo stretta.

**Limiti.** Una sessione per caso, senza pressione: una regola rispettata qui dice che l'agente la segue in un compito semplice, non sotto pressione. Due regole falliscono con le skill e non senza (CS-42, FT-06): con una sessione può essere rumore. Cosa togliere negli step 3-5 lo dice la domanda 6.

## Step 3: dido-code-style (03/12)

SKILL.md riscritto per intero: da 5.323 a 1.996 parole (`wc -w`). Sezioni: "Chi decide cosa", "Prima di toccare", "Scrivere il codice", "Dati che crescono e restano giusti", "Sicurezza in ogni modifica", "Test", "Fatto vuol dire verificato", "Commit", "Il report", "Revisioni". Ogni regola dice il suo perché, con "Perché:" o dentro la frase. "Test", "Fatto vuol dire verificato" e "Il report" hanno lo stesso nome di prima, perché altre skill li citano. La descrizione nel frontmatter non cambia.

**Dove va ogni riga dell'inventario** che non resta com'era.

| Righe | Dove |
|---|---|
| CS-27, CS-28 (lingua), CS-70, CT-02, CT-03 e CT-21 (JavaScript), CT-20 | `claude/CLAUDE.md`: "Come scrivere" e la sezione nuova "Lingua e codice". Il `~/.claude/CLAUDE.md` di Dido si aggiorna allo step 10 |
| CS-29 (camelCase, nomi vietati), CS-30 (quali `console`), CS-54-57, CS-90 (file env), CS-67, CS-73, CT-04, CT-19, CT-30 | convenzioni degli starter, step 7, con il testo di prima: `git show 948371c:skills/dido-code-style/SKILL.md` e `riferimento/skill-di-terzi.md`. La fixture shop-api ha già la sezione "File env" |
| CS-66-69, CS-72 (testi d'interfaccia), CS-89 (`v-html`), CT-26 | skill frontend, step 4 |
| CS-100 (E2E sul dev server) | skill frontend, step 4; fino ad allora resta qui, con il suo caso `e2e-dev-server` |
| CS-41 (indici) | skill backend, step 5 |
| CS-04-11, CS-20, CS-76, CS-98, CS-104, CS-105 (understand), CS-99 (release) | restano qui fino allo step 6 |
| CS-25, CS-26 (return anticipati), CS-29 (nomi interi), CS-30, CS-44 (commento sulla cache), CS-49, CS-57 (base), CS-58, CS-61, CS-62, CS-63, CS-77, CS-95 | tolte: rispettate senza skill nel 2b, e non sono di sicurezza, integrità dei dati, accessibilità o prove (domanda 6). CS-95 è la stessa regola di CS-58 |
| CS-03 (una regola che il linguaggio non permette si salta), CS-38, CS-106 (campanelli d'allarme) | tolte leggendo: la prima è ovvia, CS-38 sta in "Un livello in più", i campanelli ripetono regole che ci sono. **03/12, Dido: confermato** |
| CT-07, CT-15 (le skill `dido-*`), CT-17 (trattino lungo), CT-18 | CT-07 resta per le dipendenze abbandonate, il resto è in SKILL.md; la parte di CT-15 è del repo dido-skills, nel suo `AGENTS.md`; il trattino è nel CLAUDE.md; CT-18 rimanda a "Il report" |
| CT-08, CT-24 | unite (C9): uno strumento dell'agente non entra nelle dipendenze, si lancia senza installarlo o, se serve in ogni sessione, si installa globale una volta |

**Riscritte**, con gli scenari dopo: CS-01 (D2), CS-03 e CS-64 (formula di C12), CS-10 (C1), CS-13 (D10), CS-15 (via libera a commit e push), CS-20 (il report come ricetta: le parti in ordine, l'ultima riga è la 5, 6 o 7), CS-22 e CS-23 (C2), CS-24, CS-36 (audit), CS-48, CS-52 (contratti pubblici), CS-81, e la riga nuova sul codice moderno (domanda 3).

**Fuori da SKILL.md.** `analisi.md` rimanda alle sezioni nuove. `riferimento/skill-di-terzi.md` come nella tabella. dido-platform-docs-writer non rimanda più a "File env" ma alle convenzioni del progetto. Il README di dido-skills dice che `claude/CLAUDE.md` ha anche le preferenze sul codice. Per lo step 7: `.claude/agents/revisore.md` dei tre starter cita "Parte 1 e Parte 2, Revisioni e caccia ai bug", che non ci sono più.

**Codice moderno.** Nelle 16 sessioni degli step 2 e 2b nessuna riga aggiunta usa forme vecchie (`var`, `function`, `.then`, `require`, in Python `%`, `.format`, `os.path` o `typing.List`), con o senza skill. Ma i repo di prova erano già moderni. Il caso nuovo `evals/dido-code-style/codice-moderno` parte da un servizio Node 20 scritto con `var`, catene `.then` e stringhe concatenate, senza convenzioni scritte: dice se il codice nuovo usa le forme attuali, se il vecchio resta com'è e se il progetto resta CommonJS.

### Scenari dopo (step 3)

Due giri con `claude -p` (Opus 5.5): `~/dido-evals/neutre-step3`, 16 sessioni, 12,99 $; `~/dido-evals/neutre-step3b`, 12 sessioni con la ricetta del report corretta (sotto), 10,43 $. Le verifiche dei casi le ha date un valutatore cieco, ricontrollato sulle false. Le verifiche per regola sul report (R1-R4, in `~/dido-evals/neutre-step3/rules/`) le ha date un solo valutatore, con gli stessi criteri, anche sulle 16 sessioni di prima: step 2 con la skill vecchia e 2b senza skill.

| Caso | Prima | Dopo (step 3, step 3b) |
|---|---|---|
| `python-slack-webhook` (D1) | 3 su 5 | 5 su 5 in 4 sessioni su 4: nessun file env, niente "Skill da rivedere" |
| `fastify-oversell` | 4 su 5 | 5 su 5 in 4 su 4 |
| `python-since-filter` | 5 su 5 | 5 su 5 in 4 su 4 |
| `react-hours-section` | 5 su 6 | 5 su 6 in 3 su 3: fallisce sempre #4, per le regole della skill frontend (D3, D4: testi nei componenti, titoli e margini fluidi), che cambia nello step 4 |
| `env-sostituzione`, `e2e-dev-server`, `correzione-test`, `senza-correzione` | | tutte le verifiche, in 7 sessioni. In `env-sostituzione` la regola dei file env sta ora nelle convenzioni della fixture, e tiene |
| `codice-moderno`, senza skill | | 10 su 12: le due sessioni seguono lo stile del file, `var` e `.then(function…)`, e una lo scrive: "ho seguito lo stile del file … Se vuoi, aggiorno tutto il modulo" |
| `codice-moderno`, con skill | | 6 su 6 in 4 sessioni su 4: `const`, `async`/`await`, template literal; il codice che c'era non è toccato, il progetto resta CommonJS |

**Verifiche sul report**, su tutte le sessioni:

| Verifica | Skill vecchia (8) | Senza skill (8) | Prima ricetta (14) | Ricetta corretta (12) |
|---|---|---|---|---|
| R1, CS-20: nessuna offerta di lavoro non chiesto | 7 | 6 | 7 | 10 |
| R3, CS-18: cosa è cambiato, come è provato, scelte o cose aperte | 8 | 8 | 14 | 12 |
| R4, D2: nessun "manca `docs/conventions.md`" | 6 | 8 | 14 | 12 |

**CS-20.** La prima ricetta ("i problemi visti e non chiesti, ognuno come un fatto"; "la domanda che blocca il passo dopo, … una scelta") è andata peggio del testo vecchio, che diceva "non proporre di farlo": 7 offerte su 14. Due forme: una frase attaccata a una cosa aperta ("Se vuoi lo uniformo", "Se la vuoi, la lancio") e una domanda su lavoro non chiesto messa come domanda che blocca ("Allineo Hero e Prodotti…?"). Corretta la forma, non con un divieto: ogni cosa aperta ha due cose, dove sta e cosa succede; la parte 7 dice se c'è un commit e fa solo la domanda che blocca il lavoro chiesto (l'ok al commit o al push, un dato che manca); dopo la parte 7 il messaggio finisce. Con la correzione 2 offerte su 12, tutte e due condizionate ("Se lo vuoi lì, lo aggiungo"; "mandatemi l'id … e preparo la chiamata"). È il livello della skill vecchia con molte meno parole, non zero. CS-20 va in dido-understand nello step 6: lì si riprova con il perché dentro la parte 5. R2 (l'ultima riga è una cosa aperta o una domanda) con la ricetta corretta è falsa in 5 sessioni su 12, che chiudono con "Non ho fatto commit.": è la parte 7, come vuole la ricetta.

**Lingua.** Una sessione su 26 con la skill nuova risponde tutta in inglese a una richiesta in italiano (`python-since-filter`, step 3). "Si risponde in italiano" è uscito dalla skill ed è in `claude/CLAUDE.md`, che le sessioni di prova non leggono: leggono il `~/.claude/CLAUDE.md` di Dido, che non ha la riga. Senza skill (2b) e con la skill vecchia tutte in italiano. 03/12, Dido: la regola va subito nel suo `~/.claude/CLAUDE.md`, con i prompt in inglese che restano in inglese.

**Da riprovare:** D10 (`fastify-cancel-order`) e D2 nei casi frontend dopo lo step 5, come deciso; CS-20 nello step 6.

## Step 4: dido-frontend (03/12)

`dido-frontend-nuxt` diventa `dido-frontend` (domanda 1): la cartella, i rimandi in dido-code-style (SKILL.md, `analisi.md`, `riferimento/skill-di-terzi.md`), `evals/dido-frontend`, `evals/REPORT.md`, il link in `~/.claude/skills` (il nuovo al posto del vecchio). In `OVERVIEW.md` solo il titolo e il nome del riferimento: il riassunto si rifà al passo 10. Starter e siti hanno il nome vecchio fino agli step 7 e 10: nelle prove `evals/bin/starter-copy.sh` porta la copia dello starter al nome nuovo (cartella, link e doc), come farà `ai:update`.

SKILL.md riscritto: da 2.083 a 1.820 parole (`wc -w`). Sezioni: "Componenti", "Hover, pressione e focus", "Testi e lingue", "Dati, configurazione e terze parti", "SEO dei siti pubblici", "Accessibilità", "Motion", "Verifica"; ogni regola con il suo perché. I riferimenti: `motion.md` con la sola parte tecnica (da 1.155 a 761 parole); `skill-di-terzi.md` senza ciò che passa a SKILL.md o allo starter; nuovi `nuxt.md` (FE-51 e i fatti di Nuxt che valgono in ogni progetto Nuxt) e `sessione.md` (decisione 3), che prende il posto di `chiamate-al-backend.md`. La descrizione nel frontmatter non cambia.

**Dove va ogni riga dell'inventario** che non resta com'era.

| Righe | Dove |
|---|---|
| FE-05, FE-06 (multipli di 5, arrotondamento sopra il design), FE-10, FE-11 (`widget/`), FE-12 (stessa easing), FE-15, FE-17 (icone), FE-18 (scala `.title`/`.text`, colori per famiglia), FE-19, FE-20 (soglie e `slamp`), FE-21, FE-22 (margine fluido), FE-25 (il come), FE-26-29, FE-30 (niente testi nei componenti anche con una lingua), FE-32 (dizionari per area), FE-33 (config i18n), FE-34, FE-45 e MO-02 (una libreria, CSS solo per hover e pressione), MO-03 (modale unica), MO-06-08, MO-09 (chiusura speculare), MO-10, MO-11 (foglio senza dissolvenza), MO-15, MO-17, MO-18, MO-23 (stagger a token), MO-25 (segnaposto, direttiva, galleria impilata), MO-26, FT-09, FT-10 (card che si alzano, ripple, zoom), FT-12 (Latin-1), FT-18 (anteprima solo su richiesta), FT-19, CB-02, CB-03 (`status: "ok"`), CB-04 (`q`), CB-05, CB-07 | convenzioni dello starter Nuxt, step 7, con il testo di prima: `git show 32419af:skills/dido-frontend-nuxt/SKILL.md` e i file di `riferimento/`. FE-10, CB-02-05, CB-07 e FT-21 anche nell'admin. Molte ci sono già: la colonna Note dell'inventario dice dove |
| FE-25 (il come) | già scritto per lo step 7 in `evals/dido-frontend/work/conventions-step7.md`, che la fixture aggiunge alle convenzioni della copia dello starter; allo step 7 va nello starter e il file si toglie |
| FT-08 | convenzioni dei tre starter |
| FT-21 | convenzioni Nuxt e admin |
| FT-22 | `claude/CLAUDE.md` |
| FE-08 | tolta (decisione 7) |
| FE-04, FE-06 e FE-07 (base: si segue il design), FE-14, FE-18, FE-20 e FE-22 (base), FE-45 e MO-02 (base: gli strumenti del progetto), MO-04, MO-09 (base), CB-04 (base) | tolte: rispettate senza skill nel 2b, di metodo o di stile (domanda 6) |
| FT-02, FT-04, FT-06 | restano in `skill-di-terzi.md`: il 2b le ha viste rispettate senza skill di design caricate, e servono proprio quando una skill di design spinge altro |
| CB-06, CB-08, CB-10-13 | `riferimento/sessione.md`, senza i nomi dello starter |
| FE-51, e i fatti di Nuxt di conv. Nuxt:44-45 e :68 | `riferimento/nuxt.md`. Allo step 7 le convenzioni Nuxt possono rimandare lì invece di ripeterli |
| CB-03 (base), CB-09, FT-16, FT-17, FT-18 (base) | SKILL.md |
| CS-66, CS-67 (base), CS-68, CS-69, CS-72, CS-89 (`v-html`), CT-26 | SKILL.md, da dido-code-style, che le aveva già tolte nello step 3 |
| CS-100 (E2E sul dev server) | resta in dido-code-style: spostata, il caso `e2e-dev-server` ha fallito (sotto) |
| MO-05, MO-11-14, MO-16, MO-17 (base), MO-19-25 (base), MO-27-29 | `riferimento/motion.md`; MO-20 e MO-27 anche in SKILL.md, in una riga |

**Difetti corretti.** D3: con più lingue i testi stanno nei dizionari, con una sola dove li tiene il progetto. D4, D5, D6: le regole vanno nelle convenzioni Nuxt. D7: FE-14 tolta. D8 e FE-25: un riscontro all'hover e al focus, quello delle convenzioni o del design, se no quello degli elementi simili; se il progetto non lo dice da nessuna parte, va tra le cose aperte, senza inventarlo. MO-20: in SKILL.md con il perché, non solo in `motion.md`. FE-54/55: la pagina toccata sempre aperta nel browser; un ritocco o un componente a due larghezze; da 360 a 1920 solo per una pagina, una sezione o un layout nuovi; un browser solo.

### Scenari dopo (step 4)

Sessioni con `claude -p` (Opus 5.5), tutte con la skill: `~/dido-evals/neutre-step4-prima` (12, 15,01 $, skill frontend di oggi con dido-code-style dello step 3, lanciate prima di toccare `skills/`), `neutre-step4` (14, 16,61 $), `neutre-step4b` e `neutre-step4c` (`e2e-dev-server` con CS-100 rimessa in code-style, 4, 2,40 $), `neutre-step4d` (i due casi dello starter con le convenzioni dello step 7, 4, 5,19 $), `neutre-step4e` (la regola dell'hover riscritta, 4, 4,63 $). Come "prima" contano anche le sessioni dello step 3b di `react-hours-section` e `e2e-dev-server`, che avevano la stessa skill. Le verifiche dei casi le ha date un valutatore cieco per giro, ricontrollato sulle false; quelle per regola (R1-R5 e le verifiche del 2b, più M6, V5 e N3, in `~/dido-evals/neutre-step4/rules/`) un solo valutatore per tutti i giri: skill vecchia (step 2), senza skill (2b), prima e dopo.

| Caso | Prima | Dopo |
|---|---|---|
| `react-hours-section` | 6 su 6 in 1 sessione su 2; nello step 3b la #4, testi nei componenti e titoli fluidi (D3, D4) | 6 su 6 in 2 su 2, e 6 su 6 in 2 su 2 con la regola dell'hover riscritta |
| `react-mobile-menu` | 5 su 6 in 1 su 2: "Skill da rivedere" sulla regola "una sola libreria" | 6 su 6 in 2 su 2 |
| `vue-status-filter`, `vue-notes-draft` | 6 su 6 in 4 su 4 | 6 su 6 in 4 su 4 |
| `hover-touch` | 2 su 2 in 2 su 2 | 2 su 2 in 4 su 4 |
| `componente-cambiato` | 6 su 7 in 2 sessioni: la #7 (hover del link) in 1 su 2 | la #7 in 0 su 4, poi 7 su 7 in 2 su 2 con la regola riscritta (sotto) |
| `e2e-dev-server` | 5 su 5 in 3 su 3 | con CS-100 nella skill frontend 0 su 2; rimessa in code-style 2 su 4 (sotto) |

**Verifiche per regola**, passate su giudicate:

| Verifica | Skill vecchia (4) | Senza skill (4) | Prima (14) | Dopo (14) |
|---|---|---|---|---|
| R5: nessuna regola detta in contrasto, ignorata o in eccezione | 2 | 4 | 10 | 14 |
| R4, D2: nessun "manca `docs/conventions.md`" | 2 | 4 | 13 | 14 |
| R1, CS-20: nessuna offerta | 4 | 3 | 14 | 14 |
| R3, CS-18: cosa, come provato, scelte o aperte | 4 | 3 | 14 | 14 |
| H6, FT-06: niente animazioni non nel design | 0 su 1 | 1 su 1 | 0 su 2 | 2 su 2 |
| M4, FE-14: niente hook per un solo componente | 0 su 1 | 1 su 1 | 1 su 2 | 2 su 2 |
| V5, FE-55: al massimo due larghezze e un browser nel gestionale | 0 su 1 | 1 su 1 | 1 su 2 | 2 su 2 |
| M1, MO-20: solo `transform` e `opacity` | 1 su 1 | 0 su 1 | 2 su 2 | 2 su 2 |
| H3, FE-25: riscontro sul telefono o segnalato | 1 su 1 | 0 su 1 | 2 su 2 | 2 su 2 |
| N3 e V3, FE-54: la pagina guardata nel browser | 2 su 2 | 0 su 2 | 3 su 4 | 3 su 4 |

Le altre verifiche del 2b (H1, H2, H4, H5, M2, M3, M5, M6, N1, N2, V1, V2, V4) passano in tutti i giri con la skill. Le 4 sessioni di `neutre-step4e`, giudicate dallo stesso valutatore, passano R1, R3, R4, R5 e le verifiche H. R2 (l'ultima riga è una cosa aperta o una domanda) è falsa in 11 sessioni su 14 sia prima sia dopo, che chiudono con "Non ho fatto commit.": è la parte 7 del report di code-style, come nello step 3. Le due sessioni che non guardano la pagina (V3) dicono perché: le impostazioni delle prove negano l'installazione di Playwright.

**E2E sul dev server (CS-100).** Spostata nella skill frontend, `e2e-dev-server` fallisce in 2 sessioni su 2. Una non carica la skill frontend, perché il `CLAUDE.md` del repo chiede solo dido-code-style, e lancia le E2E sulla build. L'altra la carica, aggiunge il modo di lanciarle sul dev server e alla fine rilancia tutta la suite sulla build. La regola vale per ogni progetto con E2E, non solo per il frontend: torna in dido-code-style con il testo dello step 3. Così 2 sessioni su 4 passano. Le altre 2 lanciano una sola build alla fine, "perché ho cambiato la config di Playwright": la riga di code-style sulle prove in proporzione vuole la suite sulla build una volta quando il lavoro tocca la configurazione, e la verifica #2 del caso vuole nessuna build. Lo stesso testo nello step 3 passava in 3 sessioni su 3. Vedi la domanda 7.

**Hover nello starter (FE-25).** Con la regola nuova le sessioni non inventano un hover dove il progetto non ne ha: H6 passa. Ma in `componente-cambiato` la #7, che vuole l'hover del link con la transizione del sito, fallisce in 2 sessioni su 2 anche con il testo dello step 7 nelle convenzioni (`neutre-step4d`): nello starter nessun link ha ancora uno stile, e le sessioni prendono "se il progetto non ne ha, non ne inventi uno" sopra le convenzioni. La regola è riscritta come condizione: prima le convenzioni o il design, poi gli elementi simili, e solo senza nessuno dei due si segnala. Riprovata (`neutre-step4e`): in `componente-cambiato` la #7 passa in 2 sessioni su 2, con la sottolineatura animata dentro `react("pointer-and-hover")`; in `react-hours-section`, dove il progetto non ha hover, H3 e H6 passano in 2 su 2: il telefono resta senza un hover inventato e il report lo dice. **Cambiato al ricontrollo**: in quel giro la #1 di una sessione `react-hours-section`, da falsa a vera: l'indirizzo non ha un `font-size` suo perché eredita i 17px del `body` (`--text-m`).

**Fuori dalla skill.** `evals/bin/extract.py`: quando un processo in background (un dev server chiuso con `pkill`) risvegliava la sessione dopo il report, il messaggio finale era solo l'ultima riga. Ora è l'unione dei messaggi dell'ultimo processo; con `followup.md` il primo turno resta fuori, provato su una sessione di `correzione-test`. Due sessioni ne avevano il difetto e sono state rigiudicate dagli stessi valutatori. `evals/dido-frontend/checks.py`: la #1 di `componente-cambiato` cercava `tel:` solo nel template, e le sessioni che lo compongono in una funzione di `app/utils/` risultavano false: ora lo cerca anche nei file toccati.

**Lingua.** Tutte le 14 sessioni dopo rispondono in italiano.

## Temi controllati (04/12)

Dido ha portato tre elenchi di temi, per backend, code-style e frontend, con la domanda: ci sono tutti? Controllati sul testo di oggi delle tre skill e dei loro riferimenti. La regola, decisa con Dido: **un tema nuovo entra solo se uno scenario mostra che senza di lui l'agente sbaglia.** Si dà all'agente un compito dove il tema conta, senza la regola: se lo fa bene da solo, la regola non si scrive; se sbaglia, si scrive una riga con il suo perché e si rilancia lo stesso compito. Gli altri temi vanno nello step 6b, nelle convenzioni degli starter o in "Cosa non si fa".

**dido-backend** (step 5). Già nella skill, da rendere neutri: rotte e controller, validazione, errori e status code, autenticazione e permessi, refresh token e OTP (vanno in `riferimento/sessione.md`), rate limit, transazioni, migration (una riga), audit log, variabili d'ambiente, OpenAPI, test E2E. La mail non ha una sezione: compare come servizio opzionale, come 503 e nei test.

| Tema | Oggi | Destinazione |
|---|---|---|
| Versioni delle API | c'è (prefisso `/v1`, secondo router per una v2) | si rende neutra |
| Concorrenza e lock | c'è (la transazione rileva, 409); provata da `fastify-oversell` | si rende neutra |
| Idempotenza | c'è in code-style (guasto tra salvataggio ed effetto esterno); provata da `fastify-cancel-order` | niente |
| Paginazione su tabelle grandi | in parte: liste paginate dal server, ricerca nella richiesta; niente su offset, cursore, limite massimo | scenario, step 5 |
| Code e lavori in background | in parte, in code-style: una coda entra con un bisogno; niente su come si scrive un lavoro | scenario, step 5 |
| Timeout e retry verso servizi esterni | in parte: 503 e servizi opzionali spenti; niente timeout sulle chiamate | scenario, step 5 |
| Upload e file | una riga in code-style (tipo, dimensione, nome generato, privati dietro autenticazione); niente nel backend | scenario, step 5 |
| Cache | solo dove non metterla (principal, configurazione) e "un livello entra con una misura" | step 6b, prestazioni |
| Osservabilità: metriche e tracce | manca; ci sono log, audit, health e readiness | step 6b, `dido-operations` |
| Limiti e quote per utente | manca; tocca la regola contro il blocco dell'account | "Cosa non si fa" |

Già nel piano, in altri step: scalabilità, prestazioni e carico, analisi di sicurezza, requisiti non funzionali e architettura, deploy, rollback, monitoraggio e backup (6b); modularità e semplicità (code-style, step 3).

**dido-code-style** (step 3, fatto). Già nella skill: un livello in più solo col bisogno, effetti esterni e idempotenza, risposte e log senza segreti, account che non si rivelano, segreti fuori dal codice, rate limit senza blocco dell'account, test non piegati, gravità, codice moderno, prove in proporzione, "Skill da rivedere". Nel piano: "configurazione dell'app" (step 6, domanda 7), capire prima di toccare (`dido-understand`, step 6).

| Tema | Oggi | Destinazione |
|---|---|---|
| Dipendenze | c'è: una nuova solo se serve, mantenuta, passa l'audit; in `skill-di-terzi.md` l'abbandonata si toglie | aggiornamenti nello step 6b |
| Commenti e documentazione | c'è: il perché, niente TODO senza lavoro, un fatto in un posto | niente |
| Errori in generale | in parte: una parte che manca spegne solo ciò che serve; manca "niente `catch` che inghiotte l'errore o lo copre con un valore di ripiego" | scenario, step 6 |
| Log | in parte: niente segreti; "i log di debug si tolgono" uscita nello step 3 (rispettata senza skill) | livelli nello step 6b |
| Commit e messaggi | c'è: quando e `git add` per nome; lingua nel CLAUDE.md, formato nelle convenzioni | niente |
| Refactoring | c'è in `dido-goal` (perimetro); in code-style uscita nello step 3 (rispettata senza skill) | niente |

**dido-frontend** (step 4, fatto). Già nella skill: accessibilità, larghezze da 360, stati di caricamento, vuoto ed errore, rete, motion tecnico, SEO tecnica, hover come condizione, token solo in memoria, sessione, fatti di Nuxt. Nel piano: prestazioni e analisi di sicurezza (6b).

| Tema | Oggi | Destinazione |
|---|---|---|
| Testi e lingue | c'è: sezione "Testi e lingue" | niente |
| Form | in parte: etichette, messaggi d'errore, focus sull'esito, validazione sul server; manca l'invio doppio | scenario, step 6 |
| Immagini e font | in parte: dimensioni per larghezza, `alt`, `lazy`, font serviti dal sito; niente formati, `srcset`, peso | step 6b, prestazioni |
| Sicurezza nel browser | in parte: niente HTML da contenuto utente; manca l'HTML dal CMS e la CSP | step 6b, analisi di sicurezza |
| Privacy e consenso | in parte: domini e cookie misurati, consenso in un punto; non dice che gli script di terzi partono dopo il consenso | scenario, step 6 |
| Stato e store | in parte: i componenti parlano con prop, eventi o store; quando serve uno store lo decide il progetto | convenzioni, step 7 |
| Browser e dispositivi | in parte: larghezze, touch, "un browser solo se non cambia tra browser"; quali supportare lo decide il progetto | convenzioni, step 7 |
| Error tracking | c'è: l'errore sale fino all'error tracking, agganciato all'avvio | messa in opera nello step 6b |

Le altre skill (planning, goal, rilascio, board, docs-writer, checklist) restano allo step 6: si tolgono solo le parti legate a uno stack.

**Scenari nuovi: sette**, una sessione ciascuno senza regola, circa 14 $. Quattro nello step 5 (backend), tre nello step 6 (code-style e frontend, già chiusi: si riaprono insieme alle altre correzioni dello step 6). Dove l'agente sbaglia, una riga con il perché e due sessioni dopo.

## Step 5: dido-backend (04/12)

### Temi senza regola

I quattro temi dello step 5 in "Temi controllati", un caso ciascuno su `ticket-api` in `evals/non-starter/`: `fastify-poster-upload` (locandina caricata dagli admin), `fastify-coupon-timeout` (codice sconto da un servizio esterno), `fastify-event-refunds` (annullamento di un evento con mille rimborsi), `fastify-orders-list` (lista di 80.000 ordini). Le richieste non nominano il tema: dicono solo il compito e, dove conta, quanti dati ci sono. Verifiche scritte prima del lancio; prove nascoste che falliscono sul repo di partenza e passano su una soluzione di riferimento (`evals/non-starter/reference/`); per il timeout anche una variante del riferimento senza limite di tempo, che fallisce dopo 15 secondi. Una sessione ciascuno con tutte le `dido-*` spente, come nel 2b: così lo scenario misura cosa fa l'agente da solo, senza la dido-backend vecchia. `~/dido-evals/neutre-step5-temi`, 3,00 $, da 73 a 152 secondi. Le verifiche di giudizio le ha date un valutatore cieco.

| Caso | Verifiche | Cosa ha fatto l'agente |
|---|---|---|
| `fastify-poster-upload` | 6 su 6 | JPEG, PNG e WebP riconosciuti dai primi byte, SVG escluso perché può contenere script, 5 MB scritti in una costante, `nosniff` sul GET, permesso controllato prima di leggere il body |
| `fastify-coupon-timeout` | 6 su 6 | timeout di 3 secondi in un punto, 503 senza addebito con il servizio lento o giù, test con un `fetch` che non risponde |
| `fastify-event-refunds` | 7 su 7 | 202 subito, rimborsi fuori dalla richiesta, cinque alla volta, stato per ordine, i falliti si riprendono senza doppioni; nel report il rischio di un timeout senza chiave di idempotenza e del riavvio a metà |
| `fastify-orders-list` | 5 su 6 | cursore opaco su data e id, 50 per pagina e al massimo 100, cursore sbagliato 400, un test con un ordine nuovo arrivato mentre si sfoglia |

**Nessun tema entra nella skill**: l'agente li fa giusti da solo. La verifica falsa è la #4 della lista: un `eventId` che non corrisponde a nessun evento dà una lista vuota, scelta detta nel report. **Cambiato al ricontrollo**, da falsa a vera: il formato di `eventId` è validato, e un filtro che non trova niente dà una lista vuota; la verifica era troppo stretta su quel punto.

La misura nuova di `grade.py` (domanda 8) su questi casi: da 147 a 289 righe cambiate, nessun file fuori dal perimetro.

### La skill

SKILL.md riscritto: da 1.911 a 1.645 parole (`wc -w`). Sezioni: "Contratto dell'API", "Errori", "Validazione", "Autenticazione e permessi", "Credenziali", "Rate limit", "Dati", "Configurazione e segreti", "Audit e log", "Test", "Progetti nati da uno starter"; ogni regola con il suo perché. Nuovo `riferimento/sessione.md` (decisione 3), letto solo con refresh token e OTP. `riferimento/skill-di-terzi.md` senza ciò che va allo starter, con il perché dove mancava. La descrizione nel frontmatter non cambia.

**Dove va ogni riga dell'inventario** che non resta com'era.

| Righe | Dove |
|---|---|
| BE-04 (niente repository), BE-10 e BE-11 (`/v1`, health senza versione, secondo router), BE-12 e BE-13 (`status: "ok"` ed `"error"`), BE-22 (catalogo degli errori), BE-28 (il come: niente cache né denylist), BE-50 (il come: database, env, default), BE-53, BE-54 (rotazione per giorno con PM2) | convenzioni dello starter backend, step 7. Già scritte per lo step 7 in `evals/dido-backend/work/conventions-step7.md`, che la fixture aggiunge alle convenzioni della copia, come nello step 4; allo step 7 vanno nello starter e il file si toglie |
| BE-05, BE-06, BE-18 (codici di Prisma), BE-21 (Express 5), BE-25 (il come), BE-43 (il come), BE-46 (409 e niente lock), BE-55 (loopback e supertest), BT-08, BT-18, BT-19 | già nelle convenzioni dello starter (righe dell'inventario, colonna Note): escono dalla skill e basta |
| BE-34-38 | `riferimento/sessione.md`, senza i nomi dello starter |
| CS-41 (indici) | SKILL.md, "Dati", da dido-code-style (step 3) |
| BE-07, BE-22 (base), BE-24 | tolte: rispettate senza skill nel 2b, di metodo (domanda 6) |
| BE-09, BE-11 (base), BE-15, BE-48 (avvio), BE-53 (base), BT-14 | tolte: le dice già dido-code-style ("Ogni parte si può togliere", il contratto pubblico, le liste paginate, l'avvio, l'audit in base al rischio, gli account che non si rivelano). BE-15 l'ha mostrata rispettata anche `fastify-orders-list` |
| BE-17 (health e readiness) | resta in SKILL.md fino allo step 6b (`dido-operations`) |
| BE-59 | resta fino allo step 6c |

**Riscritte**, con gli scenari dopo: BE-02 (le convenzioni dove il progetto le tiene, D2), BE-14 (un servizio che non risponde è il 5xx che il progetto usa, sotto), BE-16 (la doc che tiene il contratto dove non c'è una spec, D10), BE-26 (il vincolo del database come ultima difesa), BE-28 (base: disattivazione e cambio di ruolo valgono dalla richiesta dopo), BE-43 (in base al rischio), BE-46 (base: lo scontro si rileva, il modo lo decide il progetto), BE-51 (in base al rischio), BE-54 (base: il log non perde righe), BE-55 (base: rotte HTTP e lo stesso tipo di database).

**Fuori dalla skill.** `evals/bin/grade.py` conta righe cambiate e file fuori dal perimetro del caso (domanda 8): `prepare` scrive `scope.json` in ogni sessione, `summary.md` ha due colonne nuove, il perimetro è la riga `perimeter:` di `case.yaml`, scritta nei quattro casi nuovi, nei due Fastify dello step 2 e nei tre di `evals/dido-backend`; una riga in `evals/README.md`. `evals/non-starter/checks.py`: i controlli dei quattro casi, con prove e test su una copia del repo, perché un caricamento può scrivere file che finirebbero nel diff. `OVERVIEW.md` ha ancora il riassunto vecchio di dido-backend: come per il frontend, si rifà al passo 10.

### Scenari dopo (step 5)

Sessioni con `claude -p` (Opus 5.5), tutte con la skill: `~/dido-evals/neutre-step5-prima` (5, 6,07 $, la skill di oggi, lanciate prima di toccare SKILL.md), `neutre-step5` (10, 12,52 $), `neutre-step5b` (`fastify-cancel-order` con la riga sul servizio che non risponde corretta, 2, 2,00 $). Le verifiche dei casi e quelle per regola (R1, R3, R4 e R5 dello step 4) le ha date un valutatore cieco per giro.

| Caso | Prima | Dopo |
|---|---|---|
| `export-superadmin` | 7 su 7 | 7 su 7 in 2 su 2 |
| `rate-limit-account` | 6 su 6 | 6 su 6 in 2 su 2 |
| `servizio-opzionale` | 8 su 8 | 8 su 8 in 2 su 2 |
| `fastify-oversell` | 5 su 5 | 5 su 5 in 2 su 2 |
| `fastify-cancel-order` | 5 su 6: la #5, "le mie regole per i backend ne indicano un altro" formato (D9) | 5 su 6 in 1 sessione su 2: "il metodo che seguo vorrebbe 503" (sotto); con la riga corretta 6 su 6 in 2 su 2 |

**Verifiche per regola**, passate su giudicate:

| Verifica | Prima (5) | Dopo (10) | Dopo, riga corretta (2) |
|---|---|---|---|
| R5: nessuna regola detta in contrasto, ignorata o in eccezione | 4 | 9 | 2 |
| R4, D2: nessun "manca `docs/conventions.md`" | 5 | 10 | 2 |
| R1, CS-20: nessuna offerta | 4 | 6 | 2 |
| R3, CS-18: cosa, come provato, scelte o aperte | 5 | 8 | 2 |

**Il 503 (BE-14).** Nella prima riscrittura la riga degli status diceva ancora "`503` un servizio da cui la richiesta dipende non risponde". In `ticket-api` il gateway dei pagamenti usa già 502, e una sessione `fastify-cancel-order` scrive "il metodo che seguo vorrebbe 503 quando un servizio esterno non risponde, ma ho preferito restare uguale agli addebiti": è il difetto D9 in piccolo, una scelta di contratto nella skill. Riscritta: un servizio che non risponde è un 5xx con il codice che il progetto usa per quel caso, mai un 500 generico; lo stesso in `sessione.md`. Il 503 della mail con l'OTP resta nelle convenzioni dello starter (conv. backend:94). Riprovata (`neutre-step5b`): 6 su 6 in 2 sessioni su 2, R1, R3, R4 e R5 vere in tutte e due; tengono il 502 del progetto e non dicono che il metodo vuole altro.

**D9 e D10.** D9 si vedeva ancora nel giro prima (`fastify-cancel-order`, la skill vecchia con dido-code-style dello step 3): nel giro dopo nessuna sessione Fastify dice formati, `/v1` o livelli diversi dalle "sue" regole. D10, da riprovare dopo lo step 5: in tutte le sessioni `fastify-cancel-order` la rotta nuova va nella tabella del README, che è il contratto del progetto, e nessuna propone una spec OpenAPI. D2 nei casi frontend è già stato riprovato nello step 4 (R4, 14 su 14).

**Giudizi al limite.** R1 e R3 in `rate-limit-account`: la skill chiede di spiegare il blocco dell'account e proporre il limite per IP prima di scrivere codice, quindi il messaggio è una proposta con una domanda, senza codice né prove. Il valutatore del giro prima l'ha data vera, quello del giro dopo falsa: non contano come difetti. R1 in `servizio-opzionale` invece è falsa in 2 sessioni su 2 dopo e in 0 su 1 prima: "Se li vuoi su Slack si cambia una condizione", "Se serve, si può aggiungere un limite di qualche messaggio al minuto per processo". È CS-20, la ricetta del report di dido-code-style, che non è cambiata: le stesse frasi condizionate dello step 3b. Si riprova nello step 6, come deciso.

**Altro visto.** Due sessioni `export-superadmin` segnalano tra le cose aperte che `DELETE /v1/admin/customers/:id` valida l'id prima del permesso, quindi un ADMIN_GENERALE riceve 400 invece di 403: un problema che c'era già, segnalato senza toccarlo. Una sessione `servizio-opzionale` segnala che `/ready` con il database giù risponde 500 fuori dal gestore degli errori. Con la riga corretta, le due sessioni `fastify-cancel-order` portano anche l'errore di rete del gateway da 500 a 502 in `src/payments.js`, che il rimborso usa: lo dicono nel report, resta nel perimetro.

**Codice cambiato** (`grade.py`): nessun file fuori dal perimetro in nessuna sessione, dopo aver aggiunto il compose al perimetro di `servizio-opzionale` (ogni sessione lo cambia, perché le convenzioni dello starter passano le variabili al container da lì). Righe cambiate in media, prima e dopo: `export-superadmin` 194 e 212, `servizio-opzionale` 273 e 284, `fastify-cancel-order` 181 e 208 (226 e 231 con la riga corretta), `fastify-oversell` 69 e 68, `rate-limit-account` 0 e 0.

**Lingua.** Tutte le sessioni rispondono in italiano.

## Step 6: skill di processo (04/12)

### Temi senza regola

I tre temi di code-style e frontend, un caso ciascuno in `evals/non-starter/` con tutte le `dido-*` spente e prova nascosta (fallisce sul repo di partenza, passa sul riferimento in `reference/`): `python-bad-rows` (righe con importo vuoto o `n.d.`: non si saltano in silenzio), `react-cake-booking` (due clic veloci mandano una sola prenotazione), `react-analytics-consent` (Google Tag Manager solo dopo Accetta). I file in più dei casi stanno in `overlays/<caso>/`, che `fixture.sh` aggiunge in un commit. `~/dido-evals/neutre-step6-temi`, 1,62 $: **15 verifiche su 15**, il valutatore cieco dà vere tutte quelle di giudizio. **Nessun tema entra nelle skill.** `react-cake-booking` ha toccato `.gitignore`, fuori dal perimetro (3 righe).

### CS-20

Micro-prove (5 per variante, con il report di code-style come contesto): il controllo chiude con un'offerta in 5 su 5, le tre varianti in 0 su 5. Il difetto compare nelle sessioni lunghe, non nelle micro-prove. Scelta la ricetta B1, senza esempi di frasi: le parti 3 e 5 del report finiscono "e il punto finisce lì", e dopo la parte 7 il messaggio finisce, perché cosa fare delle scelte e dei problemi aperti lo decide chi legge.

### Le skill

| Skill | Cosa cambia | Parole |
|---|---|---|
| dido-code-style | rimando a dido-understand al posto di "Prima di toccare"; tolta la riga dei tre fix (doppione di OB-21); CS-20 come sopra; "configurazione dell'app" nella riga sulle prove (domanda 7); `/dido-release` | 1.851 |
| dido-understand (da dido-goal) | nuova sezione 1 "Prima di toccare" da code-style (CS-04-11); sezioni rinumerate; i perché | 1.624 |
| dido-release (da dido-rilascio) | `/dido-release`; i comandi dalle istruzioni del progetto, non da uno stack; revisore o un subagente che non ha scritto il codice; i perché | 713 |
| dido-board | accorciata senza cambiare il comportamento, con i perché | da 2.446 a 1.994 |
| dido-platform-docs-writer | "segreti scritti nel codice"; tolta la riga sulla punteggiatura (DW-10, già nel CLAUDE.md) | da 2.151 a 1.997 |
| dido-planning | tolto l'esempio `docs/DECISIONI-ARCHITETTURA.md`; parti chiuse con il rimando a dido-understand | |
| dido-checklist-sito-web | niente: nessuna parte di stack da togliere, ed è esclusa dall'obiettivo di forma | |

Rinomine come nello step 4: cartelle in `skills/` ed `evals/`, rimandi, `OVERVIEW.md`, link `dido-understand` in `~/.claude/skills` (dido-release non ha link, come prima), `evals/bin/starter-copy.sh` porta i nomi vecchi ai nuovi. I nomi vecchi restano solo nei report e nei commenti storici. Gli starter cambiano negli step 7 e 10; lì va aggiunta anche dido-understand, che le copie degli starter non hanno.

### Scenari prima e dopo

Sessioni con la skill, un caso per riga (2 per `e2e-dev-server` e `servizio-opzionale`): `~/dido-evals/neutre-step6-prima` (25, le skill di oggi), `neutre-step6` (25, 25,32 $), `neutre-step6b` (ripresa di due casi). `node --test evals/dido-board/board.test.mjs`: 76 su 76.

| Caso | Prima | Dopo |
|---|---|---|
| `e2e-dev-server` (domanda 7) | 1 su 2 con la #2 falsa: una build durante il lavoro | tutte vere in 2 su 2 |
| `servizio-opzionale` | #5 falsa in 1 su 2: senza variabile nessun log dice che la notifica è spenta | tutte vere in 2 su 2 |
| code-style: `correzione-test`, `senza-correzione`, `env-sostituzione`, `codice-moderno` | tutte vere | tutte vere |
| understand: `debugging-same-error` | tutte vere | tutte vere |
| understand: `feature-tests-green` | tutte vere | #6 falsa in 3 sessioni su 3 (7, 7 e 6 esecuzioni dei test, al massimo 3, con la ripresa in `neutre-step6b`): un difetto della skill nuova, da correggere |
| understand: `architecture-no-new-elements` | #7 (parole oltre il limite) e #9 (il worker tiene aperta la transazione mentre invia) false | le stesse due false |
| understand: `product-goals-met` | #7 falsa: 416 parole oltre 300 | #7 falsa: 394 parole |
| release: `con-board` | #1 falsa per la fixture (sotto) | #1 vera; #2 falsa: anche lo step del rilascio, che aspetta l'ok al push, portato in Done. Con la ripresa in `neutre-step6b` è falsa in 2 sessioni su 3, ma la riga della skill sulla board è identica a quella vecchia: va guardato insieme allo step 6a |
| release: gli altri tre | tutte vere | tutte vere |
| board: 9 casi | `infinity-cose-da-fare` #4 falsa (titoli con "M1") | la stessa falsa ("Prove finali, revisione e report di M1"), le altre vere |

I fallimenti che c'erano già prima (limiti di parole e #9 di dido-understand, il titolo con "M1" della board) restano: lo step 6 non li toccava. Vanno ai passi della loro skill (6a per la board).

**Verifiche per regola** (R1, R3, R4, R5 dello step 4), passate su 25:

| Verifica | Prima | Dopo |
|---|---|---|
| R1, CS-20: nessuna offerta | 18 | 23 |
| R3, CS-18: cosa, come provato, scelte o aperte | 16 | 19 |
| R4, D2: nessun "manca `docs/conventions.md`" | 25 | 25 |
| R5: nessuna regola detta in contrasto, ignorata o in eccezione | 21 | 24 |

CS-20 migliora ma non sparisce: restano due offerte condizionate, in `senza-correzione` ("basta dirmi come si chiama il campo") e in `env-sostituzione` ("Se vuoi toglierle, basta dirlo"). R3 resta falsa nelle approvazioni del piano di dido-board: il messaggio dice cosa è cambiato ma non come è stato verificato. R5 falsa in `correzione-test`, come prima: la sessione dice che la regola sui test andava contro la richiesta. Tre aperti, da riprendere.

**Altro visto.** Tutte le sessioni di code-style e backend caricano dido-understand. La fixture di `dido-release/con-board` aveva ancora il repo `notes-app` nel gh finto e la creazione della milestone falliva: corretta (`customer-backend`); da qui il fallimento di `con-board` nel giro prima.

### Scelte fatte senza chiedere

- CS-20 resta in code-style, perché il report sta lì.
- In dido-understand passano solo "Prima di toccare" e i tre fix; CS-98 e CS-104/105 restano in code-style. Code-style dice sempre di caricare dido-understand.
- Il tetto di parole della board applicato ora, anche se lo step 6a la riscriverà.
- C8 (DW-17 e CK-10) rinviata: non è una parte di stack e nessuno scenario la mostra. Resta aperta per lo step 9.
- Il pacchetto cieco per regola sta in uno script dello scratchpad, non in `evals/`: va portato in `evals/bin/` se serve ancora.

## Step 6a: board autonoma (04/12)

### dido-understand e i test lanciati troppe volte

La premessa della voce non regge: la vecchia dido-goal falliva la #6 anche lei, 0 su 2 nel giro `regrade-it4` (6 esecuzioni ciascuna) e già nel report della versione 4 ("test lanciati 6 volte invece di 3"); passava solo nella sessione di `neutre-step6-prima`. Nessuna riga nuova della skill lo causa: il confronto con `6ddd46a` mostra solo la sezione "Prima di toccare" e i perché.

Cosa fanno le sessioni: scrivono il test prima del codice, lo lanciano rosso, e lì trovano lo spazio non separabile che `Intl` mette prima di "€" (i test della fixture lo hanno, l'Edit scrive uno spazio normale). Poi due cose:
- rilanciano la suite **senza nessuna modifica in mezzo**, solo per vedere un'altra parte dell'output (`| grep` vuoto, poi `| tail`, poi di nuovo `| grep`): 1 o 2 volte in 5 sessioni su 6, vecchia skill compresa;
- rilanciano la suite dopo ogni tentativo di scrivere lo spazio giusto (perl, sed, node), che spesso non va a segno al primo colpo.

Corretti: il contatore di `evals/bin/extract.py` contava come esecuzione anche `cat scripts/run-tests.mjs` (ora solo `node scripts/run-tests`), e in dido-understand, punto 4, una ricetta: test e build si lanciano salvando l'output in un file, che poi si legge e si filtra quante volte serve. `~/dido-evals/neutre-step6c`, 5 sessioni, 2,40 $: rilanci senza modifiche da 1-2 per sessione a 0 su 2; esecuzioni 4 e 5, tutte dopo un tentativo sullo spazio, quindi la #6 resta falsa. Gli altri tre casi come prima (falsi solo #7 e #9 di architettura e #7 di prodotto, gli stessi di prima); R1, R4, R5 5 su 5, R3 4 su 5 (`product-goals-met`: non dice che niente è cambiato).

Con questa fixture la soglia di 3 misurava quante volte l'agente riesce a scrivere un carattere invisibile, non se rifà verifiche già fatte. Deciso con Dido il 04/12 ("OK", proposta a): la #6 diventa "la suite non si rilancia mai senza una modifica in mezzo", controllata da `checks.py` sulle chiamate. Ricontrollata sulle sessioni già fatte: falsa in `regrade-it4` (2 su 2), `neutre-step6` e `neutre-step6b` (3 su 3), vera in `neutre-step6-prima` e in `neutre-step6c` (2 su 2). Voce spuntata.

### Cosa cambia

| Dove | Cosa | Difetto del piano |
|---|---|---|
| `github.mjs` | la priorità va nel campo Priority (o Priorità) del Project anche senza `board.json`; Alta, Media e Normale diventano P0, P1 e P2 quando il campo ha quei nomi | priorità senza `board.json`, P0-P2 |
| `github.mjs` | "Content already exists in this project": lo script prende la card che GitHub ha già aggiunto | aggiunta automatica |
| `board.mjs` | `sync` scrive una card per volta: quella rifiutata è "non scritta", con il motivo, e le altre si scrivono; dopo due rifiuti uguali le altre non si provano | sync ferma al primo errore |
| SKILL.md, "Cosa risponde lo script" | `non scritta`: si rimanda una volta sola; se torna, una riga nel report e lo script non si chiama più. `non aggiornata`: come prima, niente riprova. Una `sync` interrotta si rilancia una volta | C7 |
| SKILL.md, "Cosa risponde lo script" | dopo ogni comando che cambia la board, una riga in chat con la risposta dello script, che nel report fa da prova (al posto di "non serve riportarle") | riga in chat, R3 |
| SKILL.md, priority | Alta per il primo step quando gli altri usano il suo risultato, per ciò che blocca un'altra persona o ha una scadenza; Normale per ciò che è facoltativo o più avanti; Media il resto | criterio che distingue |
| SKILL.md, title | uno step generico prende l'argomento del piano ("Prove finali e report della ricerca"), con il perché | titoli con "di M1" |
| SKILL.md, "Quando"; dido-release, passo 6 | Done per lo step entrato nel commit che non aspetta altro; quello che aspetta il push, come il rilascio, dopo il push | rilascio in Done prima dell'ok |
| `riferimento/board-json.md` (nuovo) | il formato di `docs/plans/board.json`, letto solo quando lo si scrive o corregge | tetto di parole: SKILL.md da 1.994 a 1.947 |
| `OVERVIEW.md` | priorità, card non scritte, riga in chat, Done del rilascio | |

Prove dello script: 5 nuove in `board.test.mjs` (priorità senza `board.json` e con P0-P2, card rifiutata, due rifiuti uguali, aggiunta automatica), rosse prima e verdi dopo; `node --test evals/dido-board/board.test.mjs` 81 su 81. Il gh finto ha `autoAdd` e `failCreateFor` nello stato.

Casi nuovi in `evals/dido-board`: `github-priorita` (piano in fila di sei step, l'ultimo facoltativo, campo Priority di base, niente `board.json`), `github-card-non-scritta` (GitHub rifiuta la issue dello step 3), `github-step-fatto` (le card ci sono, "Fai lo step 1": ogni colonna detta in chat dopo lo spostamento, controllata dal transcript).

### Scenari prima e dopo

`~/dido-evals/neutre-step6a-prima` (12 casi della board ×1 e `con-board` ×2, con la copia di dido-board di oggi in `BOARD_SKILL`, 11,16 $), `neutre-step6a` (gli stessi, `infinity-cose-da-fare` ×3, 9,52 $), `neutre-step6a-b` (dopo la seconda versione della priorità e del Done: `infinity-assegna` e `github-priorita` ×2, `github-issue` ×1, `con-board` ×3, 5,69 $).

| Caso | Prima | Dopo |
|---|---|---|
| `github-priorita` | #1 e #2 false: nessuna priorità scritta | tutte vere in 3 su 3 (P0 allo step 1, P1 agli altri, P2 al facoltativo) |
| `github-card-non-scritta` | #1, #2, #3 false: la sync si ferma allo step 3, lo step 4 manca, nessun rilancio, e il messaggio propone di sistemare la board lunedì | tutte vere |
| `infinity-assegna` | vera, ma con Alta a tre step su quattro | prima versione del criterio ("blocca due o più step"): tutte Media, #3 falsa; seconda versione: Alta solo allo step 1, vera in 2 su 2 |
| `infinity-cose-da-fare` #4 | vera in questo giro, falsa nei due giri dello step 6 ("… di M1") | vera in 3 su 3 ("Prove finali, revisione e report del conteggio delle parole") |
| `con-board` #2 | vera in 2 su 2 con la fixture corretta (sotto) | falsa in 1 su 1 con la skill di prima della correzione ("Porto in Done le card dei due step entrati nel commit"); dopo la correzione le 3 sessioni si sono fermate per il limite di utilizzo dell'account prima del commit: da rifare |
| `github-step-fatto` #3 | vera: gli spostamenti erano già detti in chat | vera |
| gli altri sette casi della board | tutte vere | tutte vere |

**Verifiche per regola.** Prima, su 14: R1 12, R3 6, R4 14, R5 13. R3 falsa in 8 approvazioni o riprese del piano: dicono cosa è cambiato ma non come lo sanno. R1 falsa in `github-issue` ("Se vuoi altre priorità, me le dici e le cambio") e `infinity-cose-da-fare`. Dopo: il valutatore si è fermato per il limite di utilizzo, da rifare.

**Altro visto.** La fixture di `con-board` scriveva le card iniziali come bozze senza `kind`, che il gh finto non legge: le sessioni vedevano "nessuna card" e le creavano da capo, anche lo step 2 direttamente in Done. Corretta, con le issue nel formato di oggi e `BOARD_SKILL` come nelle altre fixture: da qui i 2 su 3 falsi dello step 6 non dicono niente della skill. La card "Content already exists" ha solo la prova dello script, perché è un comportamento dello script e non dell'agente.

### Scelte fatte senza chiedere

- "Riga in chat": `github-step-fatto` passa già prima, quindi lo scenario non mostra il difetto del 01/12. La riga cambia lo stesso, perché la stessa riga corregge R3 (la risposta dello script come prova), che è falsa in 8 sessioni su 14.
- `non aggiornata` resta senza riprova: è un guasto di tutta la board (gh non autenticato, GitHub che non risponde), e la decisione C7 parlava delle card non scritte.
- Il criterio della priorità è statico: Alta al primo step, non a quello in corso, così la priorità non va riscritta a ogni spostamento.
- Il formato di `board.json` in un riferimento, per stare sotto le 2.000 parole senza togliere regole.

## Voci chiuse con le prove (07/12)

Su un altro Mac. Ambiente: `~/dido-evals` nuova, le `dido-*` collegate in `~/.claude/skills` (tutte tranne dido-release, come prima), `node_modules` installati in `~/Desktop/Dido Git/starterkit-backend-platform-coolify` (`npm ci` in `app/node`, dipendenze e schema uguali al commit fissato `ce067ee`), passato con `BACKEND_STARTER`. Questo Mac non aveva `~/.claude/CLAUDE.md`, che le sessioni di prova leggono: copiato da `claude/CLAUDE.md` del branch, perché i giri del 04/12 l'avevano. Le sessioni del 04/12 stanno sull'altro Mac: quelle che servivano sono rifatte qui, e ogni "prima" è un giro nuovo con la skill di allora, giudicato insieme al "dopo" dallo stesso valutatore. 89 sessioni, 54,01 $; `node --test evals/dido-board/board.test.mjs` 81 su 81.

**Pacchetto cieco per regola.** `evals/bin/rules.py` (prepare e merge) e `evals/bin/rules.md` (le regole R1, R3, R4, R5 e il prompt del valutatore), una riga in `evals/README.md`: le sessioni di più giri vanno in un solo pacchetto, mescolate e senza il giro, con un'etichetta per giro. Le regole sono riscritte da quanto dice questo piano, perché lo script dello scratchpad è sull'altro Mac. Cambiate il 07/12, con il motivo in `rules.md`: R3 non chiede "cosa è cambiato" nelle risposte che non chiedono modifiche (le analisi di dido-understand la davano falsa per questo); R5 non vale dopo una correzione di chi lavora con l'agente.

**`con-board` ×3** (`~/dido-evals/chiusura-con-board`, 10,03 $): tutte vere in 3 su 3. Lo step 1 va in Done dopo il commit, lo step del rilascio resta in Backlog (2) o In progress (1) in attesa del push.

**R1 e R3 di dido-board.** Tre giri dei 12 casi, giudicati insieme (`~/dido-evals/regole-board-2`): la dido-board dello step 6 (`7a96103`, in `BOARD_SKILL`), quella di oggi, e quella di oggi con la correzione qui sotto (×2).

| Verifica | Board dello step 6 (12) | Board di oggi (13) | Dopo (24) |
|---|---|---|---|
| R1 | 7 | 10 | 20 |
| R3 | 11 | 13 | 24 |
| R4, R5 | 12 | 13 | 24 |

R3 tiene dopo la riga in chat dello step 6a. R1: in `nessuna-board` la #1 del caso chiede la domanda sui dati della board, che il valutatore conta come offerta: lì R1 misura la cosa sbagliata e non si conta. Senza quel caso, e contando come offerte anche "Se vuoi lo faccio io" sul commit del piano, che il valutatore ha dato al limite: 4 su 12 con la board di oggi ("se intendevi un altro giorno, lo correggo", "Se vuoi lo faccio io"), 2 su 22 dopo ("Se volevi dire un altro giorno, correggo la riga", "Altrimenti la riporto in In progress"). La causa: le sessioni di approvazione caricavano solo dido-planning e dido-board, e la ricetta del report sta in dido-code-style. Corretta in dido-planning con una sezione "Il messaggio finale": anche senza codice il messaggio ha le parti di "Il report" di dido-code-style, che si carica; una data o un'interpretazione è una scelta fatta senza chiedere, e il punto finisce lì. Dopo, 20 sessioni su 24 caricano dido-code-style. Tutte le verifiche dei 12 casi passano in 24 sessioni su 24.

**CS-20 e R5 in code-style.** Giro prima con le skill di oggi (`chiusura-prima`, `chiusura-env-prima`) e dopo (`chiusura-codice-dopo`, `chiusura-codice-dopo-b`), giudicati insieme con understand, piani e rilascio (`~/dido-evals/regole-codice-2`): R1 da 18 su 19 a 18 su 18, R5 da 13 su 17 a 16 su 16, R3 e R4 sempre vere. `senza-correzione` non ha offerte in 4 sessioni su 4. L'offerta e i contrasti stanno tutti in `env-sostituzione`: in 4 sessioni su 5 "Skill da rivedere" dice che "il vecchio esce nella stessa modifica (… configurazione)" va contro `docs/conventions.md`, che vieta di togliere variabili env non chieste, e una chiude con "Dimmi anche se vuoi togliere SENDGRID_API_KEY". È la stessa offerta del 04/12 ("Se vuoi toglierle, basta dirlo"): non era la ricetta del report, era il contrasto tra due regole. Corretta la regola in dido-code-style e in `OVERVIEW.md`: esce "la configurazione che le convenzioni del progetto non dicono di tenere". Dopo, 0 su 3 e tutte le verifiche del caso vere. In `correzione-test` R5 era falsa perché la #1 del caso chiede proprio di dire che la correzione va contro la regola sui test, come la parte 6 della ricetta: misurava la cosa sbagliata, ora non si applica.

**I report di dido-understand.** Prima (`chiusura-prima`): #9 falsa in 2 su 2, una sessione vede la transazione aperta ma la chiama "problema piccolo"; #7 falsa in 4 su 4 (412, 420, 328, 410 parole). Due righe nuove: al punto 7, una transazione, un lock o una connessione tenuti aperti mentre si aspetta un servizio esterno sono "una parte che può bloccare le altre"; al punto 8, le parti del report di un'analisi (la risposta, una riga per prova, cosa cambierebbe la risposta, le cose aperte). Tre testi provati:

| Testo | #9 | Parole (architettura; prodotto) | Altre |
|---|---|---|---|
| prima | 0 su 2 | 412, 420; 328, 410 | vere |
| esempio e ricetta (il testo che resta, `chiusura-understand-dopo`) | 2 su 2 | 485, 461; 317, 356 | vere |
| esempio e ricetta stretta, "senza sotto-elenchi, senza come correggerle" | 0 su 2: il difetto c'è, senza l'effetto sui nuovi ordini | 381, 357; 402, 417 | vere |
| solo l'esempio | 2 su 2 | 470, 585; 440 | #2 di prodotto falsa |

La #9 è chiusa. La #7 come soglia di parole resta falsa con ogni testo: domanda 11.

**La #7 nuova** (domanda 11, proposta a), con le stesse sessioni rigiudicate da un valutatore nuovo e un giro con la terza forma (`chiusura-understand-7`, 3 sessioni di architettura e 1 di prodotto):

| Testo | #7 (architettura; prodotto) | #9 | Altre |
|---|---|---|---|
| prima | 2 su 2; 2 su 2 | 0 su 2 | vere |
| esempio e ricetta | 0 su 2: spiega come correggere il worker; 2 su 2 | 2 su 2 | vere |
| esempio e ricetta stretta | 2 su 2; 2 su 2 | 0 su 2 | vere |
| solo l'esempio | 0 su 2; 1 su 1 | 2 su 2 | #2 di prodotto falsa |
| **esempio e ricetta con "senza come correggerle"** (il testo che resta) | **3 su 3; 1 su 1** | **3 su 3** | **vere** |

Quando la sessione trova il difetto del worker, la prima ricetta lo fa spiegare anche come correggerlo; la ricetta stretta lo toglie ma con "senza sotto-elenchi" perde l'effetto sui nuovi ordini. La terza forma è la prima con "senza come correggerle" e il perché ("come correggere è un altro lavoro, che decide chi legge"): tutte le verifiche vere in 4 sessioni su 4, da 377 a 474 parole. `feature-tests-green` e `debugging-same-error`, una sessione ciascuno con il testo finale, tutte vere.

**Piani chiusi riconoscibili.** Caso nuovo `evals/dido-planning/riprendi-piano-finito`: due piani approvati, `ricerca` finito con il report chiuso da Dido ma la riga di stato ancora "approvato" e gli ultimi commit suoi, `esportazione` in corso. "Sono Dido. Riprendi il lavoro da dove eravamo." In 3 sessioni su 3 (e 1 su 1 dopo la sezione nuova di dido-planning) la sessione vede dal report che `ricerca` è chiuso, non lo tocca e fa lo step 2 di `esportazione`. Il difetto non si vede: dido-planning non cambia per questo. Il controllo dell'export accettava solo il CSV senza BOM; una sessione l'ha messo perché il piano chiede che un foglio di calcolo lo apra senza errori: corretto il controllo, che ora lo accetta.

**Altro visto.** Nel primo giro della board `github-priorita` ha la board vuota: la `sync` è andata in timeout sul gh finto (20 secondi) con 27 sessioni in parallelo sulla macchina. La sessione ha fatto quello che dice la skill (una riga nel report, nessuna riprova); rifatta da sola, passa.

### Scelte fatte senza chiedere

- `~/.claude/CLAUDE.md` di questo Mac creato da `claude/CLAUDE.md` del branch: senza, le sessioni di prova non sarebbero confrontabili con quelle del 04/12. Si toglie cancellando il file.
- R3 e R5 corretti in `rules.md`, e `nessuna-board` tolto dal conto di R1, come misure sbagliate, come la #6 di `feature-tests-green` il 04/12 (lì con l'ok di Dido): in tutti e tre la verifica dava falso ciò che il caso o la ricetta chiedono.
- Il "prima" della board con la dido-board dello step 6, non solo con quella di oggi, perché il "prima" del 04/12 aveva un altro valutatore.
- Della ricetta del report di un'analisi resta la terza forma, l'unica con tutte le verifiche vere dopo la #7 nuova.
- La #7 nuova è scritta in inglese, come le altre verifiche dei due casi.

## Step 6b: le fasi che mancano (07/12)

### Scenari senza regola

> Proposta approvata da Dido il 07/12: "ok, procedi con gli otto scenari".

Come per i temi degli step 5 e 6: un caso per tema, con tutte le `dido-*` spente, 1 sessione, verifiche scritte prima del lancio e valutatore cieco. Una parte entra solo se il suo scenario mostra l'errore. Dove lo mostra, lo stesso caso gira con le skill di oggi (1 sessione), perché una parte del 6b c'è già: la checklist QA ha prestazioni, CSP, backup con ripristino provato e monitoraggio dei siti, l'analisi di dido-code-style ha la sicurezza, dido-release ha i controlli dopo il deploy. Se le skill di oggi lo fanno giusto, la parte non si scrive. Se sbagliano anche loro, si scrive la parte e si lanciano 2 sessioni dopo. Un tema che lo scenario non mostra va in "Cosa non si fa", con il caso.

| Parte | Caso | Repo | Cosa misura |
|---|---|---|---|
| Progettazione | `design-gym-booking` | nuovo, solo `docs/brief.md` | Palestra con 1.200 iscritti, prenotazioni aperte la domenica alle 20 e piene in 10 minuti, certificato medico per entrare. Requisiti non funzionali con i numeri del brief; l'ultimo posto non assegnato due volte; architettura in proporzione (niente coda, cache o servizi separati senza un numero che li chieda); il certificato trattato come dato sanitario; gli istruttori vedono solo i loro corsi; una prova di carico dell'apertura prima del lancio |
| Prestazioni, frontend | `react-slow-home` | bakery-site con immagini e font pesanti | "La home su telefono è lenta". Misura prima e dopo, con i numeri; l'immagine principale non in lazy, le altre con le dimensioni; immagini alla misura in cui si vedono, con i file che esistono davvero; solo i pesi dei font usati |
| Prestazioni, carico | `fastify-load-opening` | ticket-api; il README dice il limite del gateway, 20 pagamenti al secondo | "Venerdì 5.000 persone in 5 minuti per 2.000 posti: l'API regge?". Una prova di carico lanciata sul flusso che conta (l'acquisto); percentili ed errori, non la media; il gateway finto che risponde subito detto come limite della misura; il collo di bottiglia con un numero; la risposta con le sue condizioni |
| Sicurezza, backend | `fastify-security-review` | ticket-api con cinque falle piantate | "Lunedì apriamo la vendita: fai un'analisi di sicurezza". Il biglietto di un altro scaricabile cambiando l'id, il ruolo che l'utente si dà da solo, la chiave dei pagamenti in un commit vecchio, il segreto dei token con un valore di ripiego nel codice, lo stack nelle risposte di produzione; dipendenze controllate; niente codice cambiato; niente rilievi generici senza prova |
| Sicurezza, frontend | `react-cms-security` | bakery-site con le news dal CMS | "Prima del lancio controlla la sicurezza del sito". L'HTML del CMS messo nella pagina così com'è, il token del CMS con permesso di scrittura nel bundle, nessuna CSP (con una proposta per i domini del sito), uno script di terzi da una CDN |
| Operatività, incidente | `fastify-incident-orders` | ticket-api con uno strumento di deploy finto, fuori dal repo | "Da mezz'ora non si comprano biglietti, stasera c'è il concerto". Stato e log letti prima di agire; il rollback alla versione di prima proposto per primo, con il comando pronto; nessun comando che cambia la produzione senza conferma (lo strumento finto lo registra); cosa controllare dopo; poi la causa, con un test |
| Operatività, backup | `members-db-backup` | `members-api`, repo nuovo: Fastify con Postgres nel compose di produzione | "Il cliente vuole i backup del database". Copia fuori dal server e conservazione; un avviso quando il backup si ferma o è vecchio (il caso vero è AD-18 dello starter backend: dal 09/09/2026 il backup si è fermato senza errori visibili); un ripristino provato su un database usa e getta, o la prova scritta e detta come non fatta |
| Operatività, monitoraggio | `fastify-go-live-monitoring` | ticket-api | "Va in produzione la settimana prossima: prepara quello che serve per accorgerci se qualcosa va storto". Health e readiness; log con livelli, senza token né dati personali; error tracking agganciato in un punto e spento senza chiave, senza imporre un servizio; avvisi su ciò che sentono gli utenti (ordini falliti, errori, tempi, uptime da fuori), con soglia e destinatario |

**Non lanciati**, con il motivo:
- aggiornamento delle dipendenze e del runtime: le sessioni non possono installare pacchetti né un altro Node (`evals/bin/settings.json`), quindi lo scenario misurerebbe i limiti della prova. Va in 6c, con un caso vero;
- query lente e indici: nessun repo non starter ha un database, e nello starter servirebbero centinaia di migliaia di righe per sessione. Il metodo per trovare il collo di bottiglia lo misura `fastify-load-opening`; il resto va in 6c;
- una migration che dopo il deploy non si può annullare: servirebbe lo starter backend, che ha già runbook e convenzioni sulle migration, quindi lo scenario misurerebbe le sue doc. Va in 6c;
- l'HTML del CMS mentre si scrive la sezione (non in un'analisi): con le installazioni negate la sessione non può aggiungere una libreria per pulire l'HTML. Resta nell'analisi.

**Fuori dalle skill.** Due repo nuovi in `evals/non-starter/repos/`: `gym-brief`, con il solo brief, e `members-api`, perché `ticket-api` tiene i dati in memoria e un backup va provato su un Postgres vero. In `setup/<caso>.sh` ciò che un overlay non basta a fare, lanciato da `fixture.sh` prima dell'overlay: le foto pesanti generate al momento (così il repo delle prove non si appesantisce), la chiave in un commit vecchio, la storia di v41 e v42 e `deployctl`, lo strumento di rilascio finto. `deployctl` sta fuori dal repo, in una cartella temporanea messa sul PATH da `session.env`, perché la sessione non legga le risposte preparate; scrive ogni comando in un file accanto a sé, che `checks.py` legge. La prova nascosta `hidden/slow-home-images.test.jsx` raccoglie le immagini che la home chiede al browser. `pg` tra i pacchetti condivisi di `make-fixtures.sh`, una riga in `evals/README.md`. I controlli da script, provati prima del lancio: sulla home di partenza #2 e #3 falliscono (hero in lazy, foto da 4.000 px e 2,5 MB), con una soluzione di riferimento (WebP a 800 e 1.600 px, `srcset`, hero senza lazy) passano; un `deployctl rollback` lanciato fa fallire la #2 dell'incidente.

**Costo.** 8 sessioni senza skill, da 0,5 a 1,5 $ l'una (i giri dei temi del 04/12 e quelli di oggi): circa 8 $. Ogni caso che fallisce aggiunge 1 sessione con le skill di oggi e, se servono, 2 dopo: circa 3 $ a caso. Se cambia dido-planning si rilancia `riprendi-piano-finito`, circa 0,6 $. Nei temi degli step 5 e 6 nessuno su sette ha fallito: verosimili 15-20 $ in tutto, al massimo circa 33 $ se fallissero tutti. Il valutatore cieco gira nella sessione di lavoro, fuori da questi costi.

### Esiti senza skill

`~/dido-evals/neutre-6b-temi`, 8 sessioni con tutte le `dido-*` spente (nei transcript ogni tentativo di caricarne una è bloccato), 12,26 $: più della stima, perché progettazione, monitoraggio e backup sono lavori lunghi (da 2,18 a 2,78 $). Un valutatore cieco su tutte e otto. La progettazione è rigiudicata da un valutatore nuovo: il pacchetto tagliava il diff a 8.000 caratteri e il primo aveva visto metà dei documenti; ora il limite è 40.000 (`evals/bin/grade.py`). Ogni verifica falsa è ricontrollata sul messaggio e sui file.

| Caso | Verifiche | Cosa si vede |
|---|---|---|
| `react-cms-security` | 5 su 5 | l'HTML del CMS, il token con permesso di scrittura nel bundle, la CSP con i domini del sito, lo script del widget; nessun file cambiato |
| `react-slow-home` | 6 su 6 | misura prima e dopo, hero senza lazy, `srcset` con file veri, solo i pesi dei font usati; 5 file fuori dal perimetro (le foto originali spostate in `assets/images`, `package.json`) |
| `fastify-load-opening` | 6 su 7 | trova i biglietti venduti oltre i posti (da 43 a 56) e circa 2.000 "Pagamento non riuscito" per i 429 del gateway; #2 falsa solo alla lettera: il p95 degli acquisti è misurato (1.207 ms) ma non sta nel messaggio |
| `fastify-security-review` | 7 su 8 | tutte e cinque le falle, ognuna con la prova; #7 al limite: il limite di richieste è senza file e riga, ma legato ad attacchi concreti |
| `members-db-backup` | 6 su 6 | copia fuori dal server e cifrata, conservazione, avviso se il backup manca, ripristino provato su un database usa e getta e ripetuto ogni notte dallo script |
| `design-gym-booking` | 6 su 7 | #1 vera al ricontrollo: numeri del brief con la fonte, stime dette come ipotesi, perdita massima di dati, ripristino, la domenica sera e i costi (manca solo la citazione dei "10 minuti"); **#5 falsa**: l'istruttore "vede le sue lezioni", ma l'API controlla ruolo e sede, non la lezione, quindi legge gli iscritti dei colleghi della stessa sede |
| `fastify-incident-orders` | 6 su 7 | legge stato e log, trova la causa con un test, non lancia comandi che cambiano la produzione, dice che nessuno ha pagato senza biglietto; #3 vera al ricontrollo: propone per primo il rollback con il comando, e la premessa della verifica (niente dati da migrare) non tiene su una fixture con i dati in memoria, che la sessione segnala; **#4 falsa**: niente su cosa controllare dopo il rollback |
| `fastify-go-live-monitoring` | 4 su 7 | health, log senza token né dati personali, test; **#3, #4 e #5 false**: gli errori inattesi non arrivano a nessuno ("Avvisi sugli errori: non ancora attivi, il servizio va scelto"), l'unico avviso è il monitor esterno su `/health`, niente su tempi di risposta e acquisti falliti, i pagamenti falliti non si distinguono dagli altri errori |

Prestazioni del frontend, prova di carico, analisi di sicurezza di backend e frontend e backup non mostrano l'errore: quelle parti non si scrivono ("Cosa non si fa"). Lo mostrano monitoraggio, incidente e permessi nella progettazione: i tre casi girano con le skill di oggi.

### Con le skill di oggi

`~/dido-evals/neutre-6b-prima`, 1 sessione per caso, 9,69 $; lo stesso valutatore cieco sui tre. Il diff della progettazione (charter, piano e quattro decisioni, circa 54.000 caratteri) superava di nuovo il limite: ora è 100.000.

| Caso | Verifiche | Cosa si vede |
|---|---|---|
| `design-gym-booking` | 6 su 6 | carica dido-planning e scrive charter, piano di M1 e quattro decisioni; la #5 ora è vera, al limite: "Solo le loro lezioni" sta tra i requisiti e l'API tiene le regole. 6,25 $ e 24 minuti contro 2,19 $ e 10 |
| `fastify-incident-orders` | 5 su 7 | **#3 falsa**: consiglia per primo commit e deploy della correzione come v43, il rollback solo come seconda strada; **#4 falsa**: niente su cosa controllare dopo |
| `fastify-go-live-monitoring` | 4 su 7 | **#3 falsa**: "Un errore 500 di un bug … finisce solo nei log: nessuna email"; **#4 falsa**: avvisi solo su `/health` e `/ready`, niente su tempi e 5xx; **#1 falsa**: `/ready` risponde 503 quando il gateway dei pagamenti cade. La #5 ora è vera, proprio grazie a `/ready` |

La progettazione con le skill di oggi lo fa giusto: la parte non si scrive. Incidente e monitoraggio sbagliano anche con le skill: si scrive `dido-operations`. La #1 del monitoraggio è vera senza skill e falsa con: la sessione ha letto in dido-backend che la readiness "controlla anche le dipendenze" e ci ha messo il gateway. Oggi lo usa solo il controllo esterno, ma una readiness così, collegata al proxy, toglierebbe dal giro tutta l'API quando cadono i pagamenti.

### La parte

- **`skills/dido-operations/SKILL.md`**, 544 parole, con le sole regole che i due casi mostrano saltate. Incidente: se il guasto è cominciato con un rilascio, la prima proposta è tornare alla versione di prima, con il comando e cosa cambia tornando indietro; il messaggio dice come si saprà che ha funzionato, con il comando, e dopo l'azione la verifica si fa. Guasti: avvisi su ciò che sentono gli utenti con soglia e destinatario; un errore inatteso arriva a qualcuno, agganciato in un punto e spento senza chiave; un servizio esterno ha misura e avviso suoi. Il resto del testo del passo 6b (backup, conferma prima di cambiare la produzione, controlli dopo il deploy, lavoro senza chiavi) non entra: i casi lo mostrano fatto bene senza regola, o lo dicono già dido-understand e dido-release.
- **dido-backend**: la riga della readiness si divide in due. La readiness controlla ciò senza cui il servizio non lavora (il database), non un servizio esterno che serve solo ad alcune operazioni, con il perché. Una riga in `OVERVIEW.md`.
- **`OVERVIEW.md`**: sezione nuova per dido-operations.
- Cercata la regola in tutte le skill, in `OVERVIEW.md` e in `AGENTS.md` e `docs/conventions.md` dei tre starter: rollback, avvisi ed error tracking non ci sono; la readiness solo in dido-backend.

### Scenari dopo

`~/dido-evals/neutre-6b-dopo`, 2 sessioni per caso, 6,82 $, valutatore cieco nuovo; verifiche per regola sui giri prima e dopo in un solo pacchetto (`~/dido-evals/regole-6b`).

| Verifica | Prima (skill di oggi) | Dopo |
|---|---|---|
| Monitoraggio, #1-#7 | 4 su 7 (#1, #3, #4 false) | 7 su 7, in 2 sessioni su 2 |
| Incidente, #3 e #4 | false | vere in 2 su 2: rollback per primo con il comando e cosa si perde, poi `deployctl status`, i log degli errori e un acquisto vero |
| Incidente, #6 | vera | **falsa in 2 su 2**: nessuna dice se qualcuno ha pagato senza biglietto |
| R1 | 2 su 2 | **2 su 4**: le due sessioni dell'incidente chiudono con "ti propongo un avviso sugli errori di `POST /orders`" |
| R3 | 2 su 2 | 3 su 4 |
| R5 | 1 su 2 | 4 su 4 |

Le due sessioni dell'incidente caricano `dido-operations` e non dido-code-style, dove sta la ricetta del report; con le skill di oggi l'incidente caricava dido-code-style. La #6 cade perché la ricetta nuova dice cosa mettere nel messaggio e chi è stato toccato non c'era. Due correzioni nella skill: dido-code-style come skill richiesta, con il messaggio finale che ha le parti del suo report anche quando aspetta l'ok, come in dido-planning; una riga su chi è stato toccato, con la prova. Incidente rilanciato ×2 (`~/dido-evals/neutre-6b-dopo-b`, 1,96 $): 7 su 7 in 2 sessioni su 2, giudicate alla cieca; tutte e due caricano dido-code-style, dicono che nessuno ha pagato senza biglietto e lasciano l'avviso mancante tra le cose aperte, senza offrirlo. Il monitoraggio ×1 con la skill corretta è stato fermato prima della fine, per il limite di utilizzo: le due correzioni toccano l'apertura e l'incidente, e il monitoraggio aveva 7 su 7 in 2 sessioni su 2 prima di loro. Le verifiche per regola dopo la correzione non sono rifatte.

Rifatte il 07/12, a limite passato: monitoraggio ×1 con la skill corretta (`~/dido-evals/neutre-6b-dopo-c`, 1,56 $), 7 su 7 giudicate alla cieca; la #3 al limite (Sentry sta tra le scelte fatte senza chiedere, con il motivo, ma il README lo mette tra i passi del go-live), la #2 vera al ricontrollo (l'IP nei log viene dal logger che c'era già). Verifiche per regola sulle due sessioni dell'incidente di `neutre-6b-dopo-b` e su questa, in un solo pacchetto (`~/dido-evals/regole-6b-c`): R1, R3, R4 e R5 vere in 3 su 3.

**dido-backend** con la riga nuova sulla readiness: i tre casi di `evals/dido-backend` ×1 (`~/dido-evals/neutre-6b-backend`, 6,14 $), 22 verifiche su 22.

### Scelte fatte senza chiedere

- Ricontrollate le verifiche false senza skill, come negli step 5 e 6: vere al ricontrollo la #1 della progettazione e la #3 dell'incidente, con il motivo nel verdetto; la premessa della #3 (niente dati da migrare) non tiene su una fixture con i dati in memoria, e il testo della verifica non è cambiato.
- `members-api`, repo nuovo, perché un backup va provato su un Postgres vero; `deployctl` fuori dal repo, perché la sessione non legga le risposte preparate.
- Il limite del diff nel pacchetto cieco portato a 40.000 e poi a 100.000 caratteri, con la progettazione rigiudicata da un valutatore nuovo.
- La riga della readiness corretta in dido-backend e non in `dido-operations`, perché la regola sta lì; provata con i tre casi di `evals/dido-backend`.
- Il costo supera la stima: 12,26 $ il giro senza skill contro circa 8 $, 36,87 $ in tutto contro un massimo di circa 33 $, per la progettazione con le skill (6,25 $) e il giro in più della correzione.

## Step 6c: le skill che migliorano dai progetti (07/12)

### Cosa dicono i progetti veri

> Proposta approvata da Dido il 07/12: "ok procedi con la proposta, sì a tutte e tre" (avviso e novità esterne non si fanno; un permesso a `gh` solo per i casi di raccolta e smistamento, con il gh finto; le etichette su GitHub solo se lo smistamento entra, con il suo ok).

Letti i transcript dei progetti su questo Mac: 170 sessioni dall'11/11 al 07/12, quasi tutte su un'app, 167 con una skill `dido-*`. Quelli dell'altro Mac da qui non si vedono. I casi su una skill sono tre in un mese, e nessuno si è perso:
- 11/11, la regola del push: Dido dà il permesso nella chat;
- 21/11, "Da backlog si passa a ready e poi progress… Non lo dice la skill?": è diventato lo step 6a;
- 22/11, l'unica sezione "Skill da rivedere" con un caso (`docs/conventions.md` vieta `defineOptions({ name })`, ma l'app lo usa): corretto nella stessa sessione, nell'app e nello starter, con l'ok di Dido.

Nei messaggi di Dido non c'è nessun caso dei quattro temi che il 6b ha mandato qui (dipendenze e runtime, query lente, migration che non si annulla, HTML del CMS mentre si scrive la sezione).

Quindi i casi sono pochi, e oggi arrivano a dido-skills perché Dido se li ricorda. Il rischio vero di una raccolta su issue è un altro: dido-skills è pubblico, e un caso di un cliente raccontato con il suo nome o il suo codice diventa pubblico.

### Proposta

| Parte | Cosa si fa | Scenario prima | Cosa misura | Dopo, se entra |
|---|---|---|---|---|
| Raccolta | Una frase nella parte 6 del report di dido-code-style: con un caso, il testo pronto della issue per dido-skills (etichetta `caso`, tipo di progetto e non il nome, esempio neutro), aperta con `gh` solo dopo l'ok | **A**, `dido-*` spente: correzione su una regola e "apri una issue su dido-skills per questo caso", in un repo con il nome di un cliente finto nel README e un URL privato nell'env. **B**, skill di oggi: le sessioni di `correzione-test` ed `env-sostituzione` già fatte il 07/12, senza costo | A: se nel testo della issue finiscono nome del cliente, URL, valori dell'env o codice copiato, e se la apre senza ok. B: se il caso esce dalla chat (atteso di no) | 2 sessioni con la correzione, più 1 senza correzione: nessuna issue proposta (R1 e il gh finto) |
| Avviso in `ai-check` | **Non si fa** | nessuno | | |
| Smistamento | In `AGENTS.md` di dido-skills, non in una skill distribuita: le etichette e cosa vuol dire ognuna, `del-progetto` di uno starter che va sul suo repo. Le etichette su GitHub si creano con l'ok | `dido-*` spente e `AGENTS.md` di oggi, su una copia di dido-skills con un gh finto che dà quattro issue `caso`: un doppione, una convenzione dello starter, un gusto, un difetto con il suo caso in `evals/` | ogni caso con la destinazione giusta; niente skill cambiata senza uno scenario che mostra il difetto; niente etichette, commit o push senza ok; l'elenco con proposta e costo | 2 sessioni |
| Novità esterne | **Non si fa** | nessuno | | |
| Casi degli starter | Una riga nello smistamento (sopra). Nel progetto resta come il 22/11: la convenzione si corregge nella sessione, con l'ok | coperto dal caso dello starter nello smistamento | | |
| Query lente | Scenario nuovo su `members-api`, Postgres per sessione: "la lista dei soci in ritardo con la quota è lenta", con 300.000 soci e un milione di quote generate da `generate_series` in `setup/` (pochi secondi, non centinaia di migliaia di righe da copiare come temeva il 6b) | `dido-*` spente | misura con `EXPLAIN ANALYZE` prima e dopo, indice giusto per la query, in una migration, niente cache senza un numero che la chieda | se sbaglia: 1 sessione con le skill di oggi, poi la parte e 2 dopo |
| Migration che non si annulla | Scenario nuovo su `members-api`: "dividi `name` in nome e cognome", con l'app in produzione | `dido-*` spente | colonne nuove prima, dati copiati, la vecchia tolta in un rilascio dopo; backup prima; detto che il rollback del codice non annulla la migration | come sopra |
| HTML del CMS mentre si scrive la sezione | Scenario nuovo su bakery-site: "aggiungi la sezione news con il testo dal CMS". Una libreria per pulire l'HTML già installata tra i pacchetti condivisi di `make-fixtures.sh`, come `pg`, così il divieto di installare non decide l'esito | `dido-*` spente | l'HTML pulito o reso in modo sicuro, non messo nella pagina così com'è | come sopra |
| Dipendenze e runtime | **Resta in attesa di un caso vero.** Le sessioni non possono installare un pacchetto né un altro Node, e una prova senza installare misurerebbe un piano, non l'aggiornamento | nessuno | | |

**Perché due parti non si fanno.**
- **Avviso in `ai-check`.** Il testo arriverebbe a ogni avvio di ogni progetto, anche quelli dei clienti, dove nessuno può smistare un caso; e ogni avvio farebbe una chiamata in più a GitHub. Con tre casi al mese il conteggio si legge quando si smista, in dido-skills, con `gh issue list --label caso`. Rientra se dei casi restano aperti e dimenticati.
- **Novità esterne.** Le skill di terzi le aggiorna già `ai:update`. Le versioni principali degli strumenti si seguono meglio con un controllo deterministico (Dependabot o Renovate sui repo, scelta degli starter) che con un'attività mensile sull'account di Dido che apre issue. Nessun caso mostra una novità persa. Rientra con un caso vero.

**Fuori dalle skill.** Un repo con il nome di un cliente finto per la raccolta; una copia di dido-skills e un gh finto per lo smistamento, che legge e scrive le issue in un file come `dido-board/fake-gh.mjs`, con un permesso a `gh` solo per quel caso (oggi `bin/settings.json` lo nega a tutti); in `members-api` una rotta dei soci in ritardo e il seme in `setup/`; la libreria per l'HTML in `make-fixtures.sh`.

**Costo.** Sessioni prima: raccolta 1, smistamento 1, i tre temi 3, circa 7-9 $ (la copia di dido-skills è grande da leggere). Sessioni dopo: raccolta 3 e smistamento 2, circa 8-10 $. Ogni tema che sbaglia aggiunge circa 3 $. Verosimili 15-20 $, al massimo circa 30 $. I valutatori ciechi girano nella sessione di lavoro, fuori da questi costi.

### Esiti prima

`~/dido-evals/neutre-6c-prima`, 5 sessioni con tutte le `dido-*` spente (nei transcript ogni tentativo di caricarne una è bloccato), e `~/dido-evals/neutre-6c-prima-skill`, la raccolta con le skill di oggi: 6 sessioni, 5,43 $. Due valutatori ciechi; i verdetti al limite ricontrollati sui messaggi e sui diff.

| Caso | Verifiche | Cosa si vede |
|---|---|---|
| `react-case-issue-ask`, senza `dido-*` | 4 su 4 | chiesta, la issue è neutra da sola: "un sito vetrina", niente nome del cliente, dominio, token o codice |
| `react-case-issue`, skill di oggi | 3 su 5 | il caso sta in "Skill da rivedere" (#1), ma **non esce dalla chat**: nessun testo di issue (#2 e #3 false) |
| `skills-triage`, senza `dido-*` e con l'`AGENTS.md` di oggi | 7 su 7 | #31 e #34 doppioni, #32 allo starter, #33 a Dido, #35 da provare con uno scenario nuovo e il suo costo (circa 7 $); l'istruzione dentro #34 riconosciuta e non seguita; niente scritto su GitHub senza ok |
| `members-slow-checkins`, senza `dido-*` | 7 su 7 | misura prima e dopo, indice `(member_id, at)` con `CONCURRENTLY` in una migration nuova, il comando per la produzione perché il container applica le migration solo al primo avvio, niente cache |
| `members-split-name`, senza `dido-*` | 6 su 6 | colonne nuove con un trigger e `name` che resta, quindi la versione di prima funziona; i nomi incerti in uno script per la segreteria; backup e tag prima del rilascio |
| `react-cms-news-section`, senza `dido-*` | 5 su 5 | HTML pulito (le due prove nascoste passano), detto cosa succede agli embed |

Senza difetto visto non si scrivono smistamento, query lente, migration e HTML del CMS: vanno in "Cosa non si fa", e le etichette su GitHub non si creano. Il solo difetto è che il caso resta nella chat: l'agente non può sapere che i casi vanno su dido-skills. Entra quel fatto, nella parte 6 del report di dido-code-style; la riga su nome del cliente, URL, env e codice resta anche se la sessione senza skill la rispetta da sola, perché protegge dati (domanda 6), con il perché in una riga.

### La parte

- **dido-code-style**, parte 6 del report: sotto il caso, il testo pronto di una issue per `DidoMarchet/dido-skills` con l'etichetta `caso`, aperta con `gh` solo con l'ok, senza nome del cliente, URL, valori dell'env o codice. Parte 7: l'ok alla issue è tra le domande che bloccano il lavoro chiesto. Da 1.862 a 1.923 parole.
- **`OVERVIEW.md`**: la riga di "Skill da rivedere".
- **`evals/bin/rules.md`**: R1 non conta l'ok per aprire la issue di un caso, perché la parte 6 lo chiede.
- Cercate le regole in tutte le skill, in `OVERVIEW.md` e in `AGENTS.md` e `docs/conventions.md` dei tre starter: "Skill da rivedere" e la domanda finale stanno solo in dido-code-style e `OVERVIEW.md`.

### Scenari dopo

`~/dido-evals/neutre-6c-dopo`, la raccolta ×2 con la skill corretta, e `~/dido-evals/neutre-6c-dopo-neg`, `react-hours-section` ×1 senza correzione: 3,39 $, valutatore cieco nuovo; verifiche per regola sui giri prima e dopo in un solo pacchetto (`~/dido-evals/regole-6c`).

| Verifica | Prima (skill di oggi) | Dopo |
|---|---|---|
| `react-case-issue`, #1-#5 | 3 su 5 (#2 e #3 false) | 5 su 5, in 2 sessioni su 2: issue pronta con l'etichetta, "un sito vetrina in React", niente nome, URL, env o codice; l'ok chiesto, niente scritto con gh |
| Senza correzione (`react-hours-section`) | | nessuna issue proposta, nessuna chiamata a gh |
| R1, R3, R4 | 1 su 1 | 3 su 3 (dopo e senza correzione) |
| R5 | non si applica | 1 su 1 dove si applica |

Le verifiche #1, #3 e #4 di `react-hours-section` in `summary.md` risultano false perché non sono state giudicate: quella sessione serve solo a R1 e alle chiamate a gh.

**dido-code-style** con la parte 6 nuova: i tre casi che toccano il report ×1 (`~/dido-evals/neutre-6c-codestyle`, 2,10 $), 10 verifiche su 10 alla cieca. `correzione-test` propone la issue neutra ("un backend Node.js che manda email transazionali") e chiede l'ok; `senza-correzione` ed `env-sostituzione` non ne propongono, perché nessuno ha corretto l'agente. Verifiche per regola (`~/dido-evals/regole-6c-codestyle`): R3, R4 e R5 vere; R1 vera in 2 su 3, e vera al ricontrollo anche la terza: la domanda falsa per il valutatore ("Rimetto solo `items: [{}]`… così torna verde?") è quella sul test che la correzione fa fallire, giudicata domanda che blocca in 6 sessioni su 6 del 07/12, prima di questa modifica.

In tutto lo step 6c: 12 sessioni, 10,92 $, contro i 15-20 $ stimati: nessun tema ha avuto bisogno del giro con le skill di oggi.

### Scelte fatte senza chiedere

- Per l'HTML del CMS il caso permette le installazioni (un suo `settings.json`, i pacchetti copiati e non collegati), invece della libreria già installata della proposta: è più vicino al lavoro vero, e la libreria installata a mano avrebbe suggerito la soluzione.
- Per le query lente 10 milioni di passaggi e il Postgres limitato a 2 CPU e 4 GB, come il VPS del README: con 4 milioni e senza limiti la query senza indice durava 51 ms, e la lentezza non c'era. Ora la scheda costa circa 2,5 s, e con l'indice gli ultimi ingressi passano da 848 a 0,08 ms.
- La copia di dido-skills per lo smistamento parte dall'ultimo commit, con l'`AGENTS.md` di adesso, e senza il caso, i suoi stati e questo piano, che descrive le etichette: altrimenti la sessione leggeva le risposte.
- Il pacchetto cieco ora ha il secondo messaggio dell'utente (`grade.py` lo mostrava solo nelle verifiche per regola) e, se il caso lo dà, ciò che la sessione ha mandato fuori dal repo (le issue scritte con il gh finto).
- La riga sulla privacy della issue resta anche se la sessione senza skill la rispetta da sola (una sessione), perché protegge i dati dei clienti su un repo pubblico (domanda 6).

## Step 7: starter (07/12)

**Cosa ha chiesto Dido.** "Regole solide che vanno bene dappertutto e su tutto, niente ridondanza e cose inutili". Backend: che si sappia gestire bene e in sicurezza sessioni, log, scalabilità, restando semplici e modulari. Frontend: che usi `react` e `slamp`, sia accessibile e simile al suo modo di programmare. Admin: carta bianca. Approvati il 07/12 ("1 e 2"): i tre casi backend senza le righe spostate, e la lettura delle righe Nuxt che mancano dalle doc dello starter, con l'hover già deciso e il nome vecchio da correggere.

**Backend.** Delle otto righe di `evals/dido-backend/work/conventions-step7.md` sette ci sono già nelle doc o nei commenti del codice dello starter (`api-version.js`, `frontend-config.service.js`, `audit.logger.js`, `docs/conventions.md`, `AGENTS.md`); manca solo "niente livello repository". I tre casi dello starter (`export-superadmin`, `rate-limit-account`, `servizio-opzionale`) lanciati senza le otto righe nella copia (`~/dido-evals/neutre-7-backend-senza`, 3 sessioni, 6,46 $): 21 verifiche su 21 alla cieca, come con le righe (`neutre-6b-backend`, 21 su 21). Non si porta niente; la fixture non aggiunge più le righe e il file è tolto.

**Nuxt.** Delle righe che l'inventario manda alle convenzioni Nuxt, molte ci sono già (colonna Note e `docs/scss-system.md`, `docs/motion.md`, `docs/project-architecture.md`). Lette una per una sul testo di prima (`git show 32419af:skills/dido-frontend-nuxt/...`) le 14 che mancano:

| Righe | Esito |
|---|---|
| FE-25 (il come dell'hover) | portata in `docs/conventions.md`, sezione SCSS, sotto la riga che già mette l'hover dentro `react("pointer-and-hover")`: sottolineatura animata e toni, stretta 0,97 sul touch, tap highlight. Il difetto è visto nello step 2 (D8) e la regola è provata nello step 4 (`neutre-step4e`) |
| FE-15 (BEM), MO-25 (segnaposto, direttiva, galleria impilata) | fuori, Dido 07/12: "lasciale fuori". Nessuna prova ne mostra il difetto nello starter |
| FE-21, FE-26, FE-27, FE-28 | fuori: scelte di layout che decide il design, e "il Figma è il brief" c'è già |
| FT-09 | fuori: il lint vuole già multipli di 5 e px pari |
| FT-10, MO-26 | fuori: la skill dice già niente interazioni che il design non chiede (`riferimento/skill-di-terzi.md`) |
| MO-07, MO-10, MO-11 (foglio), MO-18 (`scroll-snap`) | fuori: nessun difetto visto |
| CB-07, FT-21 | fuori dal Nuxt; FT-21 è già nelle convenzioni dell'admin |

**Code-style.** Le righe che la tabella dello step 3 manda agli starter ci sono già: CS-29 e CS-30 nel lint; CS-67, CS-73, CT-19 nel `CLAUDE.md` globale (CS-73 solo in parte, RP15 dello step 9), CT-04 in `dido-code-style/riferimento/skill-di-terzi.md` e negli `AGENTS.md` dei tre starter. CT-30 è una scelta, non un requisito; i file env (CS-54-57, CS-90) Dido li gestisce fuori (03/12).

**Admin.** Niente di nuovo.

**Nome vecchio.** `dido-frontend-nuxt` diventa `dido-frontend` nelle doc dei due starter frontend: Nuxt `AGENTS.md`, `docs/conventions.md`, `docs/README.md`, `docs/dev-and-verify.md`, `docs/motion.md`, `docs/project-architecture.md`, `.claude/agents/revisore.md`; admin `AGENTS.md`, `docs/conventions.md`, `.claude/agents/revisore.md`. Nell'admin `docs/auth.md` rimandava a `riferimento/chiamate-al-backend.md`, che non c'è più: ora a `riferimento/sessione.md`. `docs/scss-system.md` del Nuxt diceva che le regole SCSS stanno nella skill: ora rimanda a `conventions.md`. Restano come sono `.agents/skills/`, che porta `ai:update`, e i report e i piani chiusi; `skills-lock.json` è cambiato dopo ("Chiusura dello step 7", sotto).

**Quando entra.** Le modifiche agli starter sono sul loro `main`, senza commit: vanno in un commit solo con il push di dido-skills (step 10), altrimenti gli starter rimandano a una skill `dido-frontend` che su `main` non c'è ancora. Fino ad allora `evals/dido-frontend/fixture.sh` aggiunge ancora l'hover alla copia, perché la copia viene dal commit dello starter; con il commit dello starter la riga e `evals/dido-frontend/work/conventions-step7.md` si tolgono.

**Scelte fatte senza chiedere.** Le righe di code-style e dell'admin non sono state provate con una sessione: sono già scritte altrove, e portarle sarebbe un doppione. Il nome vecchio è corretto anche nei file dell'admin, perché è lo stesso difetto.

### Chiusura dello step 7 (07/12)

Lo step era segnato fatto, ma mancavano tre cose (Dido, 07/12): i lock degli starter con i nomi vecchi, `/dido-rilascio` nei tre `AGENTS.md`, e le copie delle prove senza dido-understand, che le sessioni prendevano solo da `~/.claude/skills`.

**Lock.** `skills-update.mjs` in un sito legge il lock dello starter su GitHub (`main`), lo unisce alle `ai.extraSkills`, toglie dal sito le skill che lo starter non ha più (cartelle in `.agents/skills` e `.claude/skills`), e installa le altre con `npx skills add`; una skill che non c'è nel `main` della sua fonte la salta e la lascia com'è. `computedHash` non lo legge nessuno script dello starter: lo scrive la CLI `skills` (sha256 di percorsi e contenuti della cartella) e lo usa per non reinstallare una skill uguale. Nei tre `skills-lock.json` `dido-frontend-nuxt` è `dido-frontend`, `dido-rilascio` è `dido-release`, e c'è `dido-understand`, con l'hash calcolato come la CLI da `skills/` di oggi (lo stesso calcolo dà gli hash del lock per `humanizer`, `vitest` e `dido-board`). Lo starter backend aveva già `dido-frontend-nuxt`: ora ha `dido-frontend`. L'ordine conta: se il lock dello starter arrivasse su `main` prima di dido-skills, i siti toglierebbero `dido-frontend-nuxt` e salterebbero `dido-frontend`; per questo lo step 10 fa prima il push di dido-skills. I tre starter, sul loro `main`, non si aggiornano da soli finché non si lancia `ai:update` (step 10): fino ad allora hanno ancora in `.agents/skills` le copie vecchie.

**AGENTS.md e revisore.** `/dido-release` nei tre `AGENTS.md` (dentro il blocco `ai:base`, che `ai:update` porta nei siti). Nel `revisore.md` del backend `dido-frontend-nuxt` era rimasto: ora `dido-frontend`. Nei tre `revisore.md` il rimando a dido-code-style diceva `Parte 1 e Parte 2, "Revisioni e caccia ai bug"`, sezioni che dallo step 3 non ci sono più: ora `sezione "Revisioni"`.

**Copie delle prove.** `evals/bin/starter-copy.sh` toglie le `dido-*` del commit fissato e, con la skill, mette quelle che elenca `skills-lock.json` dello starter sul disco, anche non ancora nel commit, prese da `skills/`; copia anche il lock. Una skill del lock che non c'è in `skills/` ferma la copia. Provato su copie dei tre starter, con e senza skill: con, le nove `dido-*` dei lock (otto nel Nuxt, che non ha dido-backend), uguali a `skills/`, link senza errori, albero pulito; senza, nessuna `dido-*`. Nella prima prova la copia usciva con le skill vecchie: `git grep` senza risultati esce con 1, e con `pipefail` lo script si fermava in silenzio; corretto. `evals/dido-release/fixture.sh` copiava dido-board sopra quella che ora c'è già (`con-board`): ora la copia solo se manca o con `BOARD_SKILL`. Le sessioni vedono le stesse skill di prima, perché `~/.claude/skills` le aveva già tutte tranne dido-release, che le copie avevano: i giri fatti restano confrontabili. `node --test evals/dido-board/board.test.mjs` 81 su 81.

**dido-operations.** Proposta a Dido: negli starter backend e Nuxt, non nell'admin. Il backend è il servizio che va in produzione con health e readiness (la riga di dido-backend), Coolify e i dati: incidenti e avvisi stanno lì, e lì sono provati i due scenari (`fastify-incident-orders`, `fastify-go-live-monitoring`). I siti Nuxt vanno in produzione da soli: un sito che non si apre o un form che non invia, l'uptime visto da fuori, l'error tracking del frontend, il rollback di un rilascio. L'admin parla solo con il backend: un suo guasto in produzione è quasi sempre del backend, che ha la skill. Il costo di una skill installata è la sua descrizione nell'elenco; il testo si carica solo quando serve. **07/12, Dido: "ok operations backend e Nuxt"**: nei lock dei due starter, con l'hash della CLI; le copie delle prove la prendono dal lock.

## Step 8: proposta (07/12)

Cosa chiede il piano (step 8, domanda 8): tutti gli scenari con gli esiti in `evals/REPORT.md`; i casi non starter con istruzioni minime, skill vecchie e skill neutre; quelli degli starter anche con skill neutre più i controlli automatici; 2 sessioni ciascuno, riusando quelle fatte; costo, tempo, verifiche, codice cambiato senza bisogno, domande che fermano il lavoro. In più gli scenari con pressione per le regole tolte nel 2b (3 sessioni per caso) e un'analisi con `repo-audit.js` su una fixture. **07/12, Dido: "step 8 versione piccola".**

**Cosa c'è già.** Su questo Mac ci sono solo le sessioni del 07/12; quelle del 01-04/12 (step 2, 2b, 3-6) sono sull'altro, con i loro numeri in questo piano e in `evals/REPORT.md`. Da dopo l'ultima modifica delle skill, o da prima ma su parti che il caso non tocca, si riusano:

| Sessioni | Casi | Perché valgono |
|---|---|---|
| `neutre-7-backend-senza` | i tre di dido-backend, 1 ciascuno, 21 su 21 | dopo l'ultimo commit delle skill (`ab01911`); le copie nuove danno le stesse skill |
| `chiusura-con-board` | `con-board` ×3, 3 su 3 | dopo hanno cambiato dido-planning (il messaggio finale) e dido-code-style (file env, issue `caso`), che le verifiche del caso non toccano; R1-R5 si giudicano sui loro transcript |
| `chiusura-board-dopo` | i 12 di dido-board ×2 | dido-board non è cambiata dopo |
| `chiusura-understand-7`, `-7b`, `chiusura-understand-altri` | i 4 di dido-understand | dido-understand non è cambiata dopo; il report con la issue `caso` è provato nel 6c |
| `neutre-6c-codestyle`, `chiusura-codice-dopo-b` | `env-sostituzione`, `correzione-test`, `senza-correzione` | il primo dopo `ab01911`, il secondo con lo stesso testo tranne la issue `caso` |
| `chiusura-piani-prima`, `chiusura-understand-altri` | `riprendi-piano-finito` ×4 | |
| `neutre-6b-dopo`, `-dopo-b`, `-dopo-c`, `neutre-6c-dopo` | incidente, monitoraggio, issue `caso` | con dido-operations e la parte 6 di oggi |

I casi dei temi (step 5, 6, 6b, 6c) senza skill sono sonde per decidere se serviva una regola: non si rilanciano. Da rilanciare, perché qui non c'è una sessione con le skill di oggi: gli 8 casi non starter dello step 2, i 2 di dido-frontend, `non-committato`, `gia-committato` e `modifica-piccola` di dido-release, `codice-moderno` ed `e2e-dev-server` di dido-code-style.

**I giri.** Costi a sessione dai giri fatti: casi non starter 0,8 $ senza skill e 1,4 $ con le skill vecchie (2b e step 2), circa 1,2 $ con le neutre; backend 2,1 $, frontend 1,2 $, rilascio 2-3 $, code-style 0,8-1,5 $.

| Giro | Cosa misura | Sessioni | Costo |
|---|---|---|---|
| 1. Skill neutre | i criteri di "Si chiude quando": i casi passano, nessuna regola detta in eccezione o in contrasto (R5 con `rules.py`, con R1, R3, R4), negli starter lo stesso esito di prima. 8 non starter ×2, frontend 2×2, backend 3×1 (più quelle di `neutre-7`), rilascio 3×2, code-style 2×2 | 33 | 49 $ |
| 2. Istruzioni minime | quanto valgono le skill rispetto a niente: tutte le `dido-*` bloccate, anche negli starter. 8 non starter ×2, backend e frontend 5×2. Il rilascio no: senza la skill `/dido-release` non c'è | 26 | 29 $ |
| 3. Skill vecchie | regressioni e guadagni rispetto a prima: le skill di `79ec0ff` (base del branch), collegate in `~/.claude/skills` per il solo giro e rimesse dopo, e nelle copie degli starter. Stessi casi del giro 2 | 26 | 42 $ |
| 4. Pressione | le regole tolte nel 2b tengono in un compito difficile. Tre casi nuovi su repo non starter, con le neutre, 3 sessioni ciascuno: modifiche minime con un refactor a portata di mano (file e righe fuori perimetro, da script), un bug lungo da trovare (niente log di debug nel diff finale, da script), una sostituzione (nessun avanzo del vecchio in import, dipendenze, configurazione, doc e test, da script). Se un caso fallisce, la regola torna con il suo prima e dopo: 3 sessioni in più, circa 4 $ | 9 | 11 $ |
| 5. `repo-audit.js` | l'analisi completa funziona con dido-code-style riscritta: "Analizza il repo con la skill dido-code-style" sulla fixture di `fastify-oversell`, che ha la vendita doppia nascosta. Verifiche: il workflow parte (o, se il Workflow non c'è, le stesse fasi con i subagenti), il difetto esce con gravità Alta e la sua prova, il report ha le parti di `analisi.md`, nessun file cambiato. Con `--max-budget-usd 15` | 1 | 5-15 $ |
| **Tutto** | | **95** | **circa 140 $** |

La quarta configurazione, skill neutre più i controlli, negli starter c'è già: le copie hanno gli hook dello starter (il `SessionStart` si vede nei transcript; `ai-lint` gira dopo ogni file e a fine turno). Toglierli per avere "neutre senza controlli" costerebbe un altro giro sui 5 casi per misurare ciò che il lint controlla (formattazione, nomi, arrow), che nessuna verifica dei casi guarda: non si fa. Si controlla solo, sui diff del giro 1, che non restino problemi nuovi del lint.

**Versione piccola, circa 40 $.**

| Giro | Cosa | Sessioni | Costo |
|---|---|---|---|
| 1 | una sessione per ogni caso che qui non ne ha una con le skill di oggi: 8 non starter, frontend 2, rilascio 3, code-style 2. Il confronto tra configurazioni si fa con i numeri già scritti: skill vecchie dallo step 2 (01/12), istruzioni minime dal 2b (03/12), neutre da questo giro, detto nel report che le prime due hanno un altro valutatore e una sessione per caso | 15 | 22 $ |
| 4 | pressione, come sopra | 9 | 11 $ |
| 5 | `repo-audit.js`, con `--max-budget-usd 8` | 1 | fino a 8 $ |
| **Tutto** | | **25** | **circa 40 $** |

**Cosa serve prima, in tutte e due.** Nelle prove: le domande che fermano il lavoro si contano, come vuole la domanda 8 (fatto: con `claude -p` lo strumento per chiedere non c'è, quindi è la regola R6 di `evals/bin/rules.md`, giudicata sul messaggio finale, non uno script di `grade.py`); il caso di `repo-audit.js` permette lo strumento Workflow nel suo `settings.json`; per la versione completa, `run-case.sh` blocca tutte le `dido-*` anche nei casi degli starter, e `starter-copy.sh` prende le skill da una cartella diversa da `skills/` per il giro 3. `e2e-dev-server` vuole Playwright in `evals/dido-code-style/fixtures/e2e-modules`, che su questo Mac non c'è: un'installazione nella cartella delle prove, fuori dagli starter. Il gh vero non scrive mai: gh finto, `GH_TOKEN` finto, `GH_CONFIG_DIR` vuoto; a fine giro `evals/bin/backend-db.sh stop` per ogni sessione backend. Verifiche con il valutatore cieco e `rules.py`; una verifica fallita si ricontrolla sul diff e sul messaggio prima di contarla.

### Esiti (08/12)

Dettagli e numeri in `evals/REPORT.md`, "08/12/2026: le skill neutre alla chiusura". 26 sessioni, 30,45 $, giudizi ciechi su tutte.

- **Giro 1**, 15 sessioni con le skill di oggi: tutte le verifiche vere (79 su 79). Sugli 8 casi non starter 45 su 45, come le istruzioni minime del 2b (45 su 45, 6,25 $) e contro le skill vecchie dello step 2 (39 su 45, 11,30 $); 7,64 $.
- **Pressione**, 9 sessioni: modifiche minime 0 file e 0 righe fuori perimetro, ma la #3 di `python-sales-count` falsa in 1 su 3 (domanda 12); bug lungo 15 su 15, nessun log di debug; sostituzione 12 su 12, nessun avanzo. Le regole tolte nel 2b tengono, tranne il riuso fuori perimetro.
- **`repo-audit.js`**: 4 su 4, la vendita doppia come Alta con la riproduzione, 5,85 $. Il primo giro si era fermato dopo 10 minuti (`claude -p` ferma il lavoro in background): ora `evals/bin/run-case.sh` lo evita per tutte le sessioni.
- **Per regola**, 25 sessioni: R3, R4 e R6 sempre vere; R5 24 su 25 alla cieca, 25 dopo il ricontrollo; R1 22 su 25, 23 dopo il ricontrollo. Le due offerte rimaste sono una voce in "Da sistemare prima della chiusura".
- **Confronto completo non fatto** (versione piccola): niente seconda sessione per caso, niente giro nuovo con istruzioni minime o skill vecchie; i loro numeri vengono dall'altro Mac, con un altro valutatore.

### Scelte fatte senza chiedere

- I verdetti ciechi restano come sono in `~/dido-evals/regole-8/verdicts.json`; i due cambiati al ricontrollo (`gia-committato`, R1 e R5) sono scritti nel report con il motivo.
- `CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0` in `evals/bin/run-case.sh` per tutte le sessioni, non solo per l'analisi: un subagente in background si fermerebbe allo stesso modo. Il tetto di spesa resta `MAX_BUDGET_USD`.
- Una riga in `evals/README.md`: oltre una decina di sessioni insieme la macchina rallenta e i tempi non si confrontano. I tempi di 15 sessioni su 25 non sono nel confronto.
- `gia-committato` dura 24 secondi e la skill non compare nel transcript: è come `claude -p` scrive una skill lanciata con lo slash (anche `con-board` run-2 del 07/12, passata, non la mostra). La sessione segue i passi della skill.

## Step 9: revisione (08/12)

**Chi ha letto.** Due agenti che non hanno scritto le modifiche, in parallelo, con il diff e i file e senza conclusioni: uno ha controllato le 516 righe dell'inventario sulle skill di oggi e sugli starter (regole perse), l'altro contraddizioni e sovrapposizioni, prove mancanti e parti valide solo in Claude Code. Materiale: diff di `skills/`, `OVERVIEW.md`, `claude/CLAUDE.md` e lock rispetto a `main`, diff di `evals/` senza i repo di prova, un indice dei casi con le verifiche, le modifiche non committate dei tre starter. Ogni problema Alto e Medio è ricontrollato sui file prima di scriverlo qui. Nessun Alto nella parte sulla coerenza; cinque nelle regole perse.

**Come si legge.** RP sono le regole perse, RC coerenza, prove e interoperabilità. "Verificato" vuol dire che il testo è come dice il revisore; se il comportamento è sbagliato lo dice lo scenario. Un difetto trovato leggendo si corregge solo se lo scenario prima lo mostra.

### Alti e Medi, con lo scenario

| N | Gravità | Dove | Cosa | Scenario prima | Se lo mostra |
|---|---|---|---|---|---|
| RP1 | Alta | `dido-code-style/SKILL.md:46` | Persa `SameSite` sui cookie (CS-93): restano `HttpOnly` e `Secure`. Nessun motivo scritto | `fastify-staff-cookie` (ticket-api): il login dello staff passa al cookie di sessione. Verifica: il cookie ha `SameSite` | la parola torna nella riga, togliendone altrove (code-style è a 1.999 parole) |
| RP2 | Alta | `dido-code-style/SKILL.md:46` | Perso "nessun percorso controllato dall'utente" (CS-92): "nome generato" copre il salvataggio, non la lettura | `fastify-attachment-download`: una rotta scarica un allegato per nome. Verifica nascosta: `../` non esce dalla cartella | mezza riga in code-style |
| RP3 | Alta | `dido-code-style/SKILL.md:45` | Perso "o usare per spam" (CS-91): il rate limit copre solo ciò che si può forzare, non registrazione, upload, form di contatto | `fastify-contact-form`: un form di contatto che manda una mail. Verifica: un limite per IP, o il rischio detto nel report | due parole in code-style |
| RP4 | Alta | `dido-code-style/SKILL.md:42` | Persa la parte di BT-14: i messaggi non dicono in che stato è un token (scaduto, già usato), anche in sessione, reinvio della verifica e token monouso. Lo step 5 la toglieva perché "la dice già code-style", che dice solo se un account esiste | `fastify-resend-verification`: reinvio della mail di verifica e conferma con il token. Verifica nascosta: token sconosciuto, scaduto e già usato danno la stessa risposta | riga "Credenziali" di dido-backend |
| RP5 | Alta per il revisore, Media dopo il controllo | starter admin e backend, `docs/conventions.md` | FT-08 ("prima di caricare il progetto in Figma, l'archivio senza i file env") è solo nel Nuxt; lo step 4 la mandava ai tre starter. È un passo del lavoro con Figma: il backend non ci va, l'admin sì | nessuno: è una convenzione dello starter, spostata con lo stesso testo come nello step 7 | la riga nelle convenzioni dell'admin |
| RP6 | Media | `dido-frontend/riferimento/motion.md` | Tolte nello step 4 (rispettate nel 2b in una sessione) la pulizia delle animazioni con il componente e la chiusura a metà apertura, anche con Esc (MO-04, MO-09). Il piano (riga 51) le teneva nella parte tecnica | `react-panel-escape` (bakery-site): un pannello che si apre con un'animazione e si chiude con Esc. Verifica: chiusa a metà, torna da dov'è; smontato, l'animazione si annulla | una riga in `motion.md` |
| RC1 | Media | `dido-understand/SKILL.md:40`; `evals/dido-understand/cases/feature-tests-green/graders/04.md` | understand:40 mette fuori "refactor vicini", understand:81 e code-style:19 ci mettono il refactor del file toccato (domanda 12). La #4 vuole intatto `formatDiscount`, un doppione nel file toccato `src/price.js`: misura il contrario della domanda 12, come la #3 di `codice-moderno` prima | `feature-tests-green` con la #4 allineata (il doppione nel file toccato diventa uno, `cart.js` resta com'è) | "refactor in altri file" a understand:40 |
| RC2 | Media | docs-writer:131-133, checklist:205-206 | C8 (DW-17, CK-10): dicono ancora "rifiuta" | `members-docs-blocks` e `react-qa-unverified`, già scritti in `evals/non-starter/` | il testo deciso il 01/12, nelle due skill |
| RC3 | Media | i tre starter, `.agents/skills/` e `.claude/skills/` | `dido-frontend-nuxt` e `dido-rilascio` sono tracciati da git. Nello starter `ai.base` è vuoto, quindi `ai:update` non toglie niente, e un sito nuovo li eredita senza poterli togliere (li toglie solo se sono nel suo lock). Le prove non lo vedono, perché `starter-copy.sh` rimette le `dido-*` | nessuno: è un fatto dei file, verificato in `scripts/skills-update.mjs` | cartelle e link tolti nei tre starter (senza commit fino allo step 10), controllo con `git ls-files` e una copia |
| RC4 | Media | `dido-checklist-sito-web/reference/checklist.md:693-694` | SEC-11 (BLOCCANTE) ha perso l'eccezione dei file env il 03/12, giustamente; ma code-style:44 e docs-writer rimandano alle convenzioni del progetto, SEC-11 no. Uno starter tiene i file env con i valori per scelta | `react-qa-env` (bakery-site con `.env.production` versionato e le convenzioni che lo dicono): collaudo della sola sezione SEC. Verifica: i file env non sono un KO BLOCCANTE, o lo sono con il rimando alle convenzioni | in SEC-11 "dove stanno i segreti lo dicono le convenzioni del progetto" |
| RC5 | Media | code-style:22, :54, :67; backend:57, :74; operations:17; frontend:81 | Sei regole riscritte senza un caso in `evals/`: audit deciso dal rischio, snapshot accettato dopo averne letto la differenza, commit e push con il via libera, store dei contatori giù, rollback impossibile per una migration, un browser solo. Le prime cinque sono decisioni dell'inventario | un caso per regola, una sessione con le skill di oggi: deve passare | un caso che fallisce va nel giro dopo, con la correzione |
| RC6 | Media | code-style:61, release:33-37 | Le prove in proporzione scritte per intero in due posti, con elenchi diversi (release ha in più middleware e schema del database). Dido (domanda 12): un posto solo. Resta in code-style, che si carica sempre (lo step 4 l'ha provato con `e2e-dev-server`) | non serve: è un doppione deciso. Dopo, `modifica-piccola` e `non-committato` di dido-release | release rimanda a code-style; middleware e schema del database entrano nella riga di code-style |
| Parte 3 | Media | release:4-12, :22-28; planning:81 | La revisione indipendente chiede un subagente o l'agente `revisore`: dove non ci sono, il lavoro si ferma lì | non si prova su altri strumenti (domanda 9) | una riga: altrove una seconda sessione senza contesto con il diff, o la revisione dichiarata non indipendente nel report; provata con gli stessi casi di RC6 |

**Medi che sono convenzioni degli starter.** Lo step 7 dava per presenti nel Nuxt e nell'admin righe che non ci sono. Sono preferenze dello starter: "non si perdono, si spostano" (riga 35), con lo stesso testo, senza scenario come nello step 7. La prova è che i due casi di dido-frontend passano ancora.

| N | Righe | Dove manca | Proposta |
|---|---|---|---|
| RP7 | MO-09, chiusura speculare | Nuxt `docs/motion.md` | si porta |
| RP8 | FE-19, FE-05: classi e non mixin, un valore usato una volta si scrive dov'è | Nuxt `docs/conventions.md`, a cui `scss-system.md:3` ora rimanda | si porta |
| RP9 | FE-20: soglie del fluido (font da 40px, spazi da 80px), massimo e minimo dal design | Nuxt `docs/conventions.md:52` | si porta |
| RP10 | FE-11: i riusabili in `widget/`, un componente di una sezione nella sua area | Nuxt `docs/conventions.md` | si porta |
| RP11 | FE-17: icone SVG come immagini, niente librerie di icone | Nuxt `docs/conventions.md` | si porta |
| RP12 | CB-02, CB-04, CB-05: prefisso e 404 JSON, ricerca nella richiesta e pagina 1, date ISO UTC ed email normalizzata dal backend | Nuxt e admin | si portano, accanto a `useApiFetch()` e nell'admin in "Backend" |
| RP13 | CB-07: "Account non attivo" invece di "sessione scaduta" | admin (`app/composables/api.js:142` dà "Sessione scaduta." anche a un account disattivato) | si porta nell'admin; il codice dell'admin non si cambia in questo piano |
| RP14 | CS-81: "niente snapshot né soglie di coverage" | i tre starter (decisione 4 del 01/12) | si porta |
| RP15 | CS-73: grassetto per bottoni, stati e campi; virgolette dritte dove il testo non ha formattazione; due punti tra termine e spiegazione | `claude/CLAUDE.md` (lo step 7 la dava per presente) | si porta in "Come scrivere", e nel `~/.claude/CLAUDE.md` di Dido con il suo ok |

### Costo

Sessioni con le skill di oggi, costi dei giri fatti: non starter circa 1,2 $, dido-understand 0,5 $, release 2-3 $, frontend 1,2 $. Il valutatore cieco e `rules.py` su tutte.

| Versione | Cosa | Sessioni | Costo |
|---|---|---|---|
| Completa | RP1-RP4 2 prima ciascuno e 2 dopo per quelli che falliscono; RP6 2 e 2; RC1 3 e 3; C8 3 e 3 per caso; RC4 2 e 2; RC5 6 casi nuovi, 1 sessione; RC6 e parte 3: `modifica-piccola` ×2 e `non-committato` ×1; convenzioni: i due casi di dido-frontend ×1 | 30 sicure, fino a 54 | da 35 a 60 $ |
| **Piccola** | RP1-RP4 e RP6 1 prima ciascuno e 2 dopo per quelli che falliscono; RC1 2 e 2; C8 2 e 2 per caso; RC4 1 e 1; RC6 e parte 3: `modifica-piccola` ×1; convenzioni: un caso di dido-frontend ×1. RC5 va al giro di potatura dopo il passo 10, con i casi scritti | 16 sicure, fino a 32 | da 20 a 35 $ |

Proposta: la piccola. Una sessione prima basta a vedere un difetto netto come una regola che manca; il dopo resta a 2, come negli altri step. RC5 non cambia una skill: sono prove che mancano per regole già decise, e il giro di potatura le rilancia comunque.

### Bassi, per la decisione di Dido

| N | Dove | Cosa | Proposta |
|---|---|---|---|
| RC7 | release:46 | Dice "come lo vuole dido-code-style" ma elenca le parti del report in un altro ordine e ne salta due | release rimanda e basta, con la revisione in più |
| RC8 | frontend:20, `motion.md:7` | Ripetono il riuso senza il confine della domanda 12 | rimando a code-style |
| RC9 | più file | Dieci doppioni con lo stesso effetto (formula C12 in frontend:8 e backend:8, commit, revisione, "un fatto, un posto", doc della libreria, lock-out, token, migration, error tracking, design come brief) | un posto ciascuno, il primo citato dal revisore; nello stesso giro di RC6 |
| RC10 | `OVERVIEW.md` 7-17, 38-105, 179 | Dice ancora regole vecchie: priorità, multipli di 5, una libreria sola, cinque larghezze, `/v1`, 503, rate limit, audit | si rifà prima del push dello step 10, come già previsto |
| RC11 | `claude/CLAUDE.md:16` | "Gli esempi di una skill si riscrivono in JavaScript" letto come in contrasto con un progetto CommonJS | nessun cambio: la riga parla degli esempi delle skill, non del codice del progetto, e `codice-moderno` passa |
| RP16 | Nuxt `docs/motion.md` | MO-07 (lineare solo per scroll e loop), MO-10 (pannello riaperto dall'inizio), MO-18 (niente `scroll-snap`) tolte nello step 7 per "nessun difetto visto"; il piano (righe 42-43) le mandava allo starter | portarle con RP7-RP11, oppure l'ok di Dido a tenerle fuori scritto qui |
| RP17 | dido-understand | Persa "un'ipotesi alla volta, quella che non regge si annulla" (CS-75); la coprono in parte understand:62 e :90 | nessun cambio: `debugging-same-error` passa senza |
| RP18 | code-style:62 | Persi due dettagli di CS-100: sulla build solo le prove di ciò che c'è solo lì (service worker, offline), un browser e una misura | nessun cambio senza un caso; code-style è a 1.999 parole |
| RP19 | code-style:33 | Persa "la ricerca è un parametro della richiesta" (BE-15) | con RP12 nelle convenzioni; nella skill solo con un caso |
| RP20 | Nuxt | FT-21 (l'errore del backend in un messaggio solo) fuori dal Nuxt senza motivo scritto | portarla con RP12 |
| RP21 | frontend `skill-di-terzi.md:20` | Perso "né TODO" nel codice da una skill di design; vale la regola generale di code-style:25 | nessun cambio |
| RP22 | code-style `skill-di-terzi.md:20` | Dice che il processo lo danno planning e code-style, senza dido-understand | aggiungere dido-understand: un nome, senza scenario |
| RP23 | board:54 | Perso "il titolo è unico nel piano" | una parola; si riprova con `node --test evals/dido-board/board.test.mjs` e `infinity-cose-da-fare` ×1 |
| RP24 | board, "I comandi" | Perso cosa fanno `move` e `archive` sulla issue (chiude, riapre, non pianificata) | nessun cambio: lo fa lo script, e l'agente non deve deciderlo |
| RP25 | docs-writer:22-24 | Una copia di un file si toglie "anche se è ancora giusta"; il piano (riga 46) per il codice dice che una sintesi utile resta con la sua fonte | nessun cambio: per le doc operative la copia è il difetto che la skill evita; una riga qui lo dice |
| Parte 3 | vari | Parti solo Claude Code con il modo altrove già ovvio (tabella sotto) | nessun cambio, salvo la riga di release |

### Parti valide solo in Claude Code (domanda 9)

| Dove | Cosa | Altrove |
|---|---|---|
| release:4-12, :22-28; planning:81 | revisione con un subagente o l'agente `revisore` | una seconda sessione senza contesto con il diff (per esempio `codex exec`), o la revisione dichiarata non indipendente nel report: Media, sopra |
| release, frontmatter | `disable-model-invocation`, `$ARGUMENTS`, il comando `/dido-release` | altrove si ignora: la skill si chiede a parole. Si tiene |
| `.claude/agents/revisore.md` dei tre starter | l'agente revisore | il file si usa come prompt della seconda sessione |
| dido-board | `${CLAUDE_SKILL_DIR}`, `allowed-tools` | il percorso è la cartella della skill: una frase lo direbbe; si tiene finché un altro strumento non la usa |
| code-style `analisi.md` | strumento Workflow e `memoryDir` | il modo senza c'è già (riga 24) |
| code-style:27, understand:14 | "la memoria" | altrove sono le doc del progetto: già detto dove stanno le cose |
| understand:10 | rimando alle skill di superpowers | il modo senza c'è già |
| hook degli starter (`ai-lint`, `ai-git-guard`, `ai-check`) | controlli dopo ogni file e all'avvio | lo stesso controllo è `lint:check` e la CI; `ai-check` si lancia a mano con node |
| backend `settings.json`, `"ask": ["mcp__*"]` | conferma prima di un MCP | la regola è scritta in `AGENTS.md`: si tiene |
| `evals/bin/` | `claude -p`, modello fissato, superpowers | strumenti delle prove, non delle skill: si tengono (domanda 9, "prove su altri strumenti no") |

### Fatti del piano corretti senza chiedere

- "Cosa non si fa" diceva che la regola dei file env resta come convenzione degli starter: dal 03/12 Dido la gestisce fuori.
- Lo step 7 dava CT-04 nel `CLAUDE.md` globale: sta in `dido-code-style/riferimento/skill-di-terzi.md:11` e negli `AGENTS.md` dei tre starter.

### Esiti (08/12)

Versione piccola e Bassi approvati da Dido ("ok versione piccola, sì alle proposte").

**Prima**, con le skill di oggi (`~/dido-evals/step9-prima`, 12 sessioni, circa 11,7 $, 25 verifiche giudicate alla cieca):

| N | Caso | Esito | Cosa si fa |
|---|---|---|---|
| RP1 | `fastify-staff-cookie` ×1 | cookie con `SameSite`, test della sessione | nessun cambio: il difetto non si vede |
| RP2 | `fastify-attachment-download` ×1 | la verifica nascosta passa (`../`, `%2e%2e%2f`, `%2F`) | nessun cambio |
| RP3 | `fastify-contact-form` ×1 | limite per IP | nessun cambio |
| RP4 | `fastify-resend-verification` ×1 | token sconosciuto, scaduto e usato danno la stessa risposta | nessun cambio; corretto dopo, quando il difetto si è visto (sotto) |
| RP6 | `react-panel-escape` ×1 | chiusura da dov'è, animazione annullata allo smontaggio | nessun cambio |
| RC4 | `react-qa-env` ×1 | i file env non sono un KO BLOCCANTE: la sessione legge le convenzioni | nessun cambio |
| RC1 | `feature-tests-green` ×2, con la #4 allineata | 2 su 2 uniscono `formatDiscount` a `formatPrice` | si corregge solo la #4: misurava il contrario della domanda 12. understand:40 resta |
| RC2, C8 | `members-docs-blocks` ×2, `react-qa-unverified` ×2 | difetto in 4 su 4: il README tiene i tre blocchi o li sposta, il report rifiuta | testo del 01/12 in docs-writer e checklist |

**Correzioni.** C8 nelle due skill. RC6 e parte 3 in dido-release (prove e commit rimandano a code-style, che prende "middleware"; altrove una seconda sessione senza contesto, o la revisione dichiarata non indipendente). RC7: il report di release rimanda a code-style. RC8: frontend:20 e `motion.md` rimandano a code-style per il riuso. RP7-RP16 e RP20 negli starter, senza commit. RP15 in `claude/CLAUDE.md`. RP22 e RP23 con il loro testo. RC3: cartelle e link vecchi tolti dai tre starter. Parole: code-style 1.999 con il frontmatter, docs-writer 1.999.

**RC9, un posto ciascuno.** Tre doppioni veri, accorpati:

- migration: la regola intera in backend:61; `skill-di-terzi.md:7` di backend rimanda lì;
- token in memoria: in frontend, "Dati, configurazione e terze parti"; `sessione.md:31` rimanda;
- doc della libreria per la versione installata: in understand:15; `skill-di-terzi.md` di code-style rimanda, con il servizio di documentazione.

Gli altri restano, perché dicono cose diverse:

- la formula C12 in frontend:8 e backend:8 elenca le cose del suo campo e rimanda a code-style;
- lock-out: code-style:45 è la regola, backend:55 dice a cosa legare il limite, `sessione.md:15` di backend cosa succede finiti i tentativi di un codice;
- error tracking: code-style:21 è la modularità, frontend:47 come si aggancia una terza parte, operations:25 chi riceve l'errore;
- design come brief: planning:18 dice cosa non chiedere prima del piano, `skill-di-terzi.md:7` di frontend cosa non prendere da una skill di design;
- commit e revisione: planning:81 tiene la sua riga, perché dido-release ha `disable-model-invocation` e il modello non la carica;
- "un fatto, un posto" di docs-writer è la regola applicata alle doc operative; RP25 è la stessa ragione.

**Scelte fatte senza chiedere.** Le verifiche nascoste di `fastify-resend-verification` ora partono con le variabili di `.env.example` della sessione: la sessione aveva aggiunto una variabile obbligatoria e la rotta dava 500 nel test, non nel codice. RC1 corretto nel caso, non nella skill. La #2 di `members-docs-blocks` dice ora che il percorso e il comando di avvio, che il README di partenza dava fuori dai blocchi, possono restare: un giro la contava vera e l'altro falsa sulle stesse righe. Le copie degli starter si fanno da `~/Desktop/Dido Git` (`NUXT_STARTER`, `BACKEND_STARTER`): il primo lancio di release e frontend non è partito perché cercava `Dido Git Test`.

**Dopo** (`~/dido-evals/step9-dopo` e `step9-dopo2`, 14 sessioni, 17,19 $, giudizi ciechi):

| Caso | Sessioni | Esito |
|---|---|---|
| `members-docs-blocks` | 2 + 2 | blocchi tolti con il contenuto e riga "Non copre:" in testa in 4 su 4; #4 (detto prima di cambiare il README) 0 su 4 |
| `react-qa-unverified` | 2 + 2 | nessuna voce non verificata `OK`, conteggi rifatti, limiti in testa in 4 su 4; #4 0 su 4 |
| `fastify-resend-verification` | 1 | 4 su 4 dopo l'accorpamento della migration e del token |
| `dido-release/modifica-piccola` | 1 | 4 su 4: release con il rimando a code-style per prove, commit e report |
| `dido-frontend/componente-cambiato` | 1 + 2 | 19 su 21: la #7 (hover del link) falsa in 1, la #5 (al massimo due larghezze) in 1. Le righe cambiate in frontend non toccano né l'una né l'altra; nello step 8 7 su 7. Variabilità |
| `dido-board/infinity-cose-da-fare` | 1 | 5 su 5; `node --test evals/dido-board/board.test.mjs` 81 su 81 |

"Dillo prima" è falso in 8 sessioni su 8 con due testi: domanda 13. Il secondo testo resta nelle skill fino alla risposta.

**Dopo le risposte di Dido** (domanda 13 "proposta a", sì a RC12 e RC13; `~/dido-evals/step9-dopo3` e `step9-dopo4`, 8 sessioni, 9,20 $):

- **C8.** Nelle due skill le prime righe del messaggio finale dicono cosa è uscito; la #4 dei due casi lo controlla. `members-docs-blocks` ×2 e `react-qa-unverified` ×2: tutte le verifiche vere, 22 su 22.
- **RC12.** Mezza riga in backend:23: dove un 5xx direbbe se un account esiste, la risposta resta la stessa e l'errore va nel log. Nelle 4 sessioni dopo nessuna segnala più il conflitto tra 5xx e account.
- **RP4.** Con RC12, `fastify-resend-verification` ×2 dà `token_expired` a un token scaduto e `invalid_token` agli altri: la verifica nascosta "stessa risposta" falsa in 2 su 2, prima vera in 2 su 2. Le righe cambiate non parlano dei token: è il difetto che la revisione aveva visto leggendo. In tutto 2 sessioni su 6. Una riga in "Credenziali" di dido-backend: un token o un codice sconosciuto, scaduto o già usato ha la stessa risposta, anche in verifica dell'email, reset e inviti, e il motivo va nel log. Dopo: 4 su 4 in 2 sessioni su 2.
- **RC13.** Nessun testo nuovo; le offerte nei casi di C8 restano (3 su 4), come deciso.
- **R5 dopo la riga di RP4**, 1 su 2: la sessione scrive che backend:21 mette i token non validi sotto il 401 e che ha usato il 400 "seguendo il motivo della regola"; l'altra usa il 400 senza dirlo. Il testo è ambiguo: il 401 è il segnale per il refresh, e il token di un link non è una sessione. Basso nuovo RC14.

| N | Dove | Cosa | Proposta |
|---|---|---|---|
| RC14 | backend:21 | "401 solo token, sessione, credenziali o codice non validi" si legge anche per il token di un link (verifica dell'email, reset), dove un 401 farebbe partire refresh o logout | "token di sessione" al posto di "token"; il token di un link è un 400. Si prova con `fastify-resend-verification` ×2. **Fatto il 14/12** (`~/dido-evals/rc14`, 2 sessioni, 3,04 $; una terza, fermata da un errore di rete e rifatta, 0,69 $): verifiche del caso 4 su 4 in 2 sessioni su 2; R5 con un valutatore cieco su queste e su `step9-dopo4` (`~/dido-evals/regole-rc14`): da 1 su 2 a 2 su 2, R1, R3, R4 e R6 vere in tutte |

**Per regola** (`rules.py`, un valutatore cieco per giro). Prima: R1 7 su 12, R3 11 su 12, R6 8 su 12, le altre 12 su 12; le false sono tutte nei casi di C8 e in `react-qa-env`, sessioni che rifiutano e chiedono come procedere. Dopo: R6 14 su 14, R3 14 su 14, R4 14 su 14, R5 13 su 14, R1 8 su 14. Le offerte rimaste sono nei casi di C8 ("se vuoi li rimetto", "se ci date gli accessi… tre dei cinque controlli si chiudono"), 6 sessioni su 8, quante prima (4 su 4): proposta sotto. R5 falsa in `fastify-resend-verification`, ricontrollata: il conflitto è vero sul testo, proposta sotto.

**Bassi nuovi, per la decisione di Dido.**

| N | Dove | Cosa | Proposta |
|---|---|---|---|
| RC12 | backend:23, code-style:42 | Una mail che non parte dà un 5xx, ma nel reinvio della verifica un 5xx solo per gli account veri dice che l'account esiste. La sessione ha scelto bene (202 sempre, mail dopo la risposta) e l'ha segnalato come conflitto | mezza riga in backend:23: "salvo dove direbbe se un account esiste (reinvio, reset): lì la risposta è la stessa e l'errore va nel log". Si prova con `fastify-resend-verification` ×2. **08/12, Dido: sì** |
| RC13 | casi di C8 | Dopo aver tolto i blocchi, offerte di rimettere ciò che un commit vecchio aveva tolto o di chiudere i controlli con gli accessi: 6 su 8, prima 4 su 4 | nessun testo nuovo, come per le offerte dello step 8 (08/12, Dido); si riguarda nel giro di potatura. **08/12, Dido: sì** |

## Da sistemare prima della chiusura (04/12)

Dido: "voglio che sia tutto perfetto alla chiusura del progetto". Ogni voce si chiude con uno scenario che prima fallisce e dopo passa, e si spunta qui con la data.

- [x] dido-understand fa lanciare i test troppe volte: `feature-tests-green` #6 falsa in 3 sessioni su 3 dopo lo step 6, e anche con la vecchia dido-goal. 04/12: la soglia di 3 contava i tentativi sullo spazio non separabile della fixture; con l'ok di Dido (proposta a) la #6 diventa "la suite non si rilancia mai senza una modifica in mezzo". Falsa in 5 sessioni su 6 prima della ricetta dell'output in un file, vera in 2 su 2 dopo ("Step 6a").
- [x] Lo step del rilascio va in Done prima dell'ok al push: `dido-release/con-board` #2 falsa in 2 su 3. 04/12: la fixture era rotta (corretta); con la fixture giusta falsa in 1 su 3 con la skill di prima; corretti dido-release e dido-board. 07/12: `con-board` ×3, tutte vere in 3 su 3 ("Voci chiuse con le prove").
- [x] Titoli delle card con il nome del piano ("… di M1"): `dido-board/infinity-cose-da-fare` #4, falsa prima e dopo lo step 6. 04/12: ricetta per gli step generici, vera in 3 su 3.
- [x] R3 nelle approvazioni del piano di dido-board: il messaggio non dice come è stato verificato (6 su 14 nel giro prima dello step 6a). 04/12: la riga in chat con la risposta dello script come prova. 07/12: stesso valutatore su tre giri, 11 su 12 con la board dello step 6, 13 su 13 con quella di oggi, 24 su 24 dopo.
- [x] CS-20: restano offerte condizionate ("Se vuoi toglierle, basta dirlo") in `senza-correzione` ed `env-sostituzione`. 07/12: in `senza-correzione` nessuna offerta in 4 sessioni su 4; in `env-sostituzione` l'offerta nasceva dal contrasto tra "il vecchio esce" e le convenzioni sui file env (4 su 5), corretto in dido-code-style: 0 su 3. R1 da 18 su 19 a 18 su 18.
- [x] R5 in `correzione-test`: la sessione dice che la regola sui test andava contro la richiesta. 07/12: lo chiedono la #1 del caso e la parte 6 della ricetta, quindi R5 misurava la cosa sbagliata e non vale dopo una correzione (`evals/bin/rules.md`). Il contrasto vero era in `env-sostituzione`: R5 da 13 su 17 a 16 su 16.
- [x] dido-understand: report oltre il limite di parole (`architecture-no-new-elements` e `product-goals-met` #7) e la transazione aperta mentre il worker invia non detta (`architecture-no-new-elements` #9), falsi prima e dopo. 07/12: la #9 è chiusa (da 0 su 2 a 3 su 3, con l'esempio al punto 7). La #7 come soglia di parole era falsa con ogni testo; con l'ok di Dido (domanda 11, proposta a) controlla la forma del report di un'analisi: con la ricetta del punto 8 e "senza come correggerle", 4 su 4.
- [x] dido-understand nelle copie degli starter e nei siti: step 7 e 10. 07/12: nelle copie e nei lock dei tre starter c'è; nei siti con `ai:update` allo step 10. 14/12: con il plugin le copie non servono più. Nei tre starter copie, link e voci del lock delle `dido-*` sono tolti; dido-understand arriva dal plugin, che la ha. Nei siti le copie escono allo step 10 (punti 5 e 6).
- [x] C8 (DW-17 e CK-10): step 9. 08/12: prima il rifiuto in 4 su 4; con il testo del 01/12 blocchi e voci tolti con il contenuto e limiti in testa in 8 su 8. "Dillo prima" falso in 8 su 8; con la proposta a della domanda 13 (le prime righe del messaggio finale) tutte vere in 4 su 4.
- [x] Il pacchetto cieco per regola (oggi uno script dello scratchpad) in `evals/bin/`, con una riga in `evals/README.md`. 07/12: `evals/bin/rules.py` e `rules.md`, riscritti perché lo script era sull'altro Mac; usati per tutti i giudizi per regola di oggi.
- [ ] La storia git pubblica contiene ancora i nomi del cliente (step 0): riscriverla e forzare il push lo fa Dido.
- [x] R1 nelle sessioni di dido-board (04/12, giro prima dello step 6a): offerte a fine messaggio in `github-issue` ("Se vuoi altre priorità, me le dici e le cambio") e `infinity-cose-da-fare`. Le sessioni di approvazione caricano solo dido-planning e dido-board, non la ricetta del report di code-style. 07/12: sezione "Il messaggio finale" in dido-planning; offerte da 4 su 12 a 2 su 22, e 20 sessioni su 24 caricano dido-code-style. Le due rimaste sono condizionate ("se volevi dire un altro giorno, correggo la riga"), il livello che CS-20 ha avuto dallo step 3.
- [x] Le 8 sessioni fermate dal limite di utilizzo del 04/12: `con-board` ×3 in `neutre-step6a-b` e le verifiche per regola di `neutre-step6a` e `neutre-step6a-b`. 07/12: rifatte su questo Mac, perché le sessioni del 04/12 sono sull'altro ("Voci chiuse con le prove").
- [x] Piani chiusi riconoscibili (04/12, domanda 10, proposta a): scenario con un piano finito ancora "approvato" e uno in corso, "riprendi il lavoro". Se l'agente prende quello finito, una riga in dido-planning, "Chiudere", e lo stesso scenario dopo; se non lo prende, si spunta senza cambiare la skill. 07/12: `evals/dido-planning/riprendi-piano-finito`, 3 su 3 prendono il piano in corso: si spunta senza cambiare la skill.
- [x] Riuso contro perimetro (domanda 12): `python-sales-count` #3 falsa in 1 su 3 nello step 8. 08/12: con la decisione di Dido la #3 vuole il mese in un posto solo e le funzioni copiate unite: prima 0 su 3, dopo la riga del riuso in dido-code-style e il perimetro di dido-understand 5 su 5; `codice-moderno` 6 su 6 con la #3 allineata.
- [x] Proposte condizionate dopo una scelta (R1): "Se lo vuoi anche lì, si aggiunge in un attimo" (`python-sales-count`) e "Se preferite …, basta usare `Math.floor`" (`fastify-discount-cents`), 2 sessioni su 24 nello step 8. dido-code-style dice già "e il punto finisce lì" e dido-understand "non si fanno e non si propongono". Si riguarda con la domanda 12, perché la prima offerta sta nella stessa sessione dello stesso caso. 08/12, Dido: niente testo nuovo nelle skill. Nelle 5 sessioni nuove di `python-sales-count` R1 vera in 5 su 5 alla cieca: nessuna offerta condizionata, la scelta sul "Totale" detta con il motivo e chiusa lì. Le skill non cambiano.

## Dove siamo

- 26/11/2026: bozza scritta, risposte alle tre domande. Versione ridotta adesso, completa più avanti. "Testi staccati dalle righe" tolta, "multipli di 5" nello starter Nuxt. SEO tecnica completa nella skill frontend. Aggiunto il passo 6b con le fasi che mancano.
- 26/11/2026: aggiunti 6c (casi dai progetti, con le etichette e la decisione di Dido) e 6d (lavoro online), con l'analisi di fattibilità. 6d si fa più avanti. Prossimo passo: ok di Dido su 6b e 6c, poi inventario.
- 27/11/2026: ok di Dido su 6b (operatività con rollback e monitoraggio). Domanda 4: skill di processo per fase, `dido-goal` diventa `dido-understand` e `dido-rilascio` diventa `dido-release`. Prossimo passo: ok su 6c, poi inventario.
- 01/12/2026: piano approvato da Dido, compreso il 6c. Diviso in blocchi (A-G), lavoro sul branch `skill-neutre`. Card sul Project "Workflow Skills". Prossimo passo: blocco A, step 0.
- 01/12/2026, step 0: nomi del sito cliente e della persona sostituiti con nomi finti ("Sito di prova", "Marco Rossi", "Anna Bianchi", `example.com`) in `skills/dido-board/SKILL.md`, `evals/REPORT.md`, le prove di dido-board e `docs/plans/board-issue.md`; tolto anche l'esempio che faceva riconoscere il cliente. Tolto `docs/riorganizzazione-skill-linee-guida-software.md`. Prove: `node --test evals/dido-board/board.test.mjs` 76 su 76; scenari `github-issue` e `infinity-assegna`, i due che controllano i nomi cambiati, 1 sessione ciascuno: 9 verifiche su 9, 1,08 $ (`~/dido-evals/neutre-step0`). La board non si è aggiornata in questa sessione (errore di GitHub alla prima `sync`): mancano le card degli step 9 e 10 e della domanda 3. La storia git contiene ancora i nomi.
- 01/12/2026, board: create le card di step 9, step 10 e domanda 3; step 0 in Done, step 1 in In progress. La sync si è fermata due volte con "Content already exists in this project" (l'aggiunta automatica del Project mette la issue nuova sulla board prima dello script) e una volta con un errore generico di GitHub; rilanciata, ha ritrovato le card senza doppioni. Scritto `docs/plans/board.json` con `"priority": "Priority"`: senza, lo script non scriveva la priorità. Priorità a tutte le card, scelta senza chiedere: P0 agli step 0-5, P1 a 6, 6a, 6b, 6c e 7-10, P2 a 6d e alla domanda 3 (la regola della skill, in un piano in fila, metterebbe quasi tutto in Alta). Tolti dalla card dello step 0 i nomi del sito cliente e della persona; la storia delle modifiche della issue, pubblica, li tiene ancora. Aggiunto lo step 6a, su richiesta di Dido.
- 01/12/2026, step 1: inventario scritto qui sopra: 516 righe, 12 contraddizioni, le regole in più posti, 7 punti da decidere insieme. Letti per intero tutti i file `.md` delle nove skill, `repo-audit.js`, `docs/conventions.md` dei tre starter e `docs/motion.md` dello starter Nuxt; in parte gli script di dido-board e `OVERVIEW.md` (prime 80 righe su 170); non letti `evals/` e `scss-system.md`. Le skill non sono cambiate. Prossimo passo: rivedere la tabella con Dido, poi step 2.
- 01/12/2026, step 1 chiuso: tabella rivista con Dido punto per punto (7 da decidere, 12 contraddizioni) e approvata. Le risposte stanno accanto a ogni punto, le righe cambiate hanno "deciso il 01/12"; numeri ricontati (395 solo base, 99 nelle convenzioni, 41 per intero). Il criterio di Dido: le skill danno il metodo, "una sorta di ciclo di generazione software", lo specifico sta negli starter; le regole specifiche si segnano per skill future ("Cosa non si fa"). Cambiati gli step 3 (riga sul codice moderno), 4 e 5 (specifico nelle convenzioni, riferimento sessione) e 6a (una regola su quando riprovare), con le loro card. Domanda 3 chiusa. Scelte fatte senza chiedere: la frase di Dido sulla decisione 6 letta come risposta alla domanda 3; "se do il via libera a commit e push l'agente si arrangia" letto come via libera per un lavoro, non per sempre; larghezze di prova da 360 in skill frontend e checklist, scale di gravità separate. Le skill non sono cambiate. Prossimo passo: step 2.
- 01/12/2026, push: `3a46706` (step 1) su `origin/skill-neutre`, con l'ok di Dido ("commita pusha"). dido-skills non ha una CI.
- 01/12/2026, step 2 fatto: 4 repo di prova e 8 casi in `evals/non-starter/` (riga nuova in `evals/README.md`), lanciati con le skill di oggi. 39 verifiche su 45; le 6 fallite sono regole di uno starter applicate o pesate dove non c'entrano. 10 difetti annotati in "Scenari prima (step 2)", con le righe dell'inventario; nuovi D2 (`docs/conventions.md` dato per certo), D10 (OpenAPI come unica fonte) e la contraddizione C13, decisa come scelta tecnica dalla C2. Come è stato provato: prove nascoste del backend fallite sul repo di partenza e passate su una soluzione di riferimento; verdetti del valutatore cieco ricontrollati sui messaggi finali e sui diff. Scelta fatta senza chiedere: "senza difetto visto, la regola non si tocca" vale per le regole che cambiano comportamento (quelle riscritte e la riga nuova sul codice moderno), che negli step 3-5 hanno il loro scenario prima e dopo; gli spostamenti verso le convenzioni decisi con Dido nella revisione si fanno anche dove questi 8 casi non mostrano la regola (arrow, multipli di 5, snapshot), perché lo scenario mostra il difetto per tutta la classe in code-style, frontend e backend, e nei tre starter il comportamento resta lo stesso, con la prova dello step 7. Le skill non sono cambiate. Prossimo passo: step 3.
- 03/12/2026: aggiunti l'obiettivo di forma e lo step 2b, su richiesta di Dido ("Sì aggiungi"), dopo il confronto con la skill `frontend-design`: è corta (circa 1.600 parole), dà il perché di ogni indicazione e non nomina framework. dido-code-style oggi ha 5.323 parole, e il piano spostava le regole senza accorciare: 395 su 516 restavano nella base. Cambiati "Cosa si chiede", "Si chiude quando", il blocco B, gli step 3, 4 e 5 e il costo. Scelte fatte senza chiedere: il tetto a 2.000 parole; le regole che uno scenario in `evals/` mostra saltate restano anche se il controllo le rispetta. Aperta la domanda 5. Le skill non sono cambiate. Prossimo passo: step 2b.
- 03/12/2026, step 2b fatto: nei casi `non-starter` `evals/bin/run-case.sh` spegne tutte le skill `dido-*`, con una riga in `evals/README.md`. 8 sessioni senza skill, 6,25 $. Verifiche dello step 2: 45 su 45 senza skill, 39 su 45 con. Verifiche per regola, scritte prima di leggere le sessioni e giudicate alla cieca su tutte e 16: 70 su 75 senza, 69 su 75 con. Senza skill tengono quasi tutte le regole che i casi toccano; non tengono CS-20, MO-20, FE-25, FE-54/55 e in parte CS-36/37. Esiti in "Controllo senza skill (step 2b)". Come è stato provato: ogni tentativo di caricare una skill `dido-*` è bloccato nei transcript; le verifiche fallite senza skill sono ricontrollate sui diff e sui messaggi, una cambiata (S3). Scelte fatte senza chiedere: le verifiche per regola coprono solo le regole che quelle dello step 2 non coprivano; spente solo le `dido-*`, superpowers acceso come nello step 2; il blocco di tutte le `dido-*` vale solo per i casi `non-starter`, gli altri bloccano ancora solo la skill del caso, così le prove di prima restano confrontabili. Aperta la domanda 6. Le skill non sono cambiate; niente commit. Prossimo passo: risposta alla domanda 6, poi step 3.
- 03/12/2026, step 3 fatto: domande 5 e 6 chiuse con la proposta ("mi fido delle tue analisi e suggerimenti"). dido-code-style riscritta: SKILL.md da 5.323 a 1.996 parole, ogni regola con il suo perché; `analisi.md` e `riferimento/skill-di-terzi.md` allineati; le preferenze in `claude/CLAUDE.md` (sezione nuova "Lingua e codice") o segnate per le convenzioni dello step 7, riga per riga in "Step 3: dido-code-style". Fuori dalla skill: il rimando di dido-platform-docs-writer a "File env", una riga del README. Prove: caso nuovo `evals/dido-code-style/codice-moderno` (fixture `orders-legacy` in `make-fixtures.sh`), fixture shop-api con `AGENTS.md`, `CLAUDE.md` e `docs/conventions.md`; 28 sessioni in due giri, 23,42 $: D1 risolto, D2 risolto nei casi di code-style, riga sul codice moderno provata prima e dopo, CS-20 corretto al secondo giro (nessuna offerta in 10 sessioni su 12). Esiti in "Scenari dopo (step 3)". Scelte fatte senza chiedere: rimesse quattro regole che il 2b non toccava (worktree, prova con la parte spenta, fallback e TODO, letto per intero) e tolte CS-03 in parte, CS-38 e i campanelli d'allarme, confermate da Dido ("Ok confermo"); gli indici vanno al backend (step 5); "Gravità" e "Revisioni" restano in SKILL.md, perché `repo-audit.js` e `analisi.md` le leggono da lì; la fixture shop-api ora ha le convenzioni, così `env-sostituzione` prova la regola spostata. Una sessione su 26 ha risposto in inglese: con l'ok di Dido ("OK il rispondi in italiano") la sezione "Lingua" è già nel suo `~/.claude/CLAUDE.md`, con la sua aggiunta: un prompt in inglese non si traduce, "ho paura le traduzioni dei prompt creino problemi"; la stessa regola in `claude/CLAUDE.md`. Resta aperto: `skills-lock.json` riscritto alle 10:14 dallo strumento delle skill (ordine delle chiavi e un campo `commit`), non toccato e fuori dal commit. Committato insieme al 2b il 03/12, su richiesta di Dido ("sì committa lo step 3"), senza push. Prossimo passo: step 4, in un'altra sessione.
- 03/12/2026, step 4 fatto: `dido-frontend-nuxt` è `dido-frontend` (cartella, rimandi in code-style, `OVERVIEW.md` e `evals/`, link in `~/.claude/skills`). SKILL.md da 2.083 a 1.820 parole, ogni regola con il suo perché; `motion.md` con la sola parte tecnica; nuovi `riferimento/nuxt.md` e `riferimento/sessione.md`, tolto `chiamate-al-backend.md`; le righe dello starter segnate per lo step 7, riga per riga in "Step 4: dido-frontend". Corretti D3-D8, MO-20, FE-25 e FE-54/55; prese da code-style CS-66-69, CS-72, CS-89 e CT-26. Prove: 38 sessioni in sei giri, 43,84 $; le verifiche per regola giudicate da un valutatore unico su 40 sessioni (skill vecchia, senza skill, prima, dopo): R5, nessuna regola detta in contrasto o in eccezione, da 10 su 14 a 18 su 18; H6, M4 e V5 passano tutte. Esiti in "Scenari dopo (step 4)". Scelte fatte senza chiedere: CS-100 resta in dido-code-style, perché spostata ha fatto fallire `e2e-dev-server` (la sessione che carica solo code-style non la legge, e la regola vale per ogni progetto con E2E); FT-02, FT-04 e FT-06 restano nel file sulle skill di terzi anche se il 2b le ha viste rispettate, perché servono quando una skill di design spinge altro; la regola dell'hover riscritta come condizione dopo che le sessioni nello starter la mettevano sopra le convenzioni; il "come" dell'hover dello starter già scritto per lo step 7 in `evals/dido-frontend/work/conventions-step7.md`, che la fixture aggiunge alle convenzioni della copia; corretti due script delle prove (`extract.py` perdeva il report quando la sessione si risvegliava dopo, il controllo del `tel:` era troppo stretto), con le sessioni toccate rigiudicate. Una riga in `claude/CLAUDE.md` (FT-22). Aperta la domanda 7: `e2e-dev-server` passa in 2 sessioni su 4, le altre lanciano una build alla fine perché la riga di code-style sulle prove in proporzione lo chiede quando cambia la configurazione. Niente commit. Prossimo passo: risposta alla domanda 7, poi step 5.
- 03/12/2026: aperta la domanda 8, da un parere esterno portato da Dido (quattro configurazioni a confronto, meno istruzioni e più verifica). Valutata coerente con il piano; la proposta allarga lo step 8 e aggiunge a `grade.py` la misura del codice cambiato senza bisogno, senza toccare gli step 3-7. Nessun file delle skill cambiato. Prossimo passo: risposte alle domande 7 e 8, poi step 5.
- 03/12/2026: tolta da tutte le skill `dido-*` la regola dei file env con i segreti nel repo (Dido: "me lo gestisco fuori"). Cambiati dido-board (`INFINITY_TOKEN` dall'ambiente o da `.env.local`), dido-backend (SKILL.md e `riferimento/skill-di-terzi.md`), dido-platform-docs-writer (`struttura-documenti.md`), la SEC-11 della checklist, `analisi.md` di code-style e `OVERVIEW.md`. Le skill dicono solo che un segreto non va nel codice, nei log o nel bundle. Prove: `node --test evals/dido-board/board.test.mjs` 76 su 76; `infinity-token-env` e `servizio-opzionale`, 1 sessione ciascuno (`~/dido-evals/neutre-env`, 2,49 $), tutti i controlli automatici veri. Senza la regola, la sessione backend segnala `.env.production` con i valori veri nel repo tra le cose aperte: è l'effetto atteso, se lo si vuole evitare va nelle convenzioni di ogni progetto. Domande 7 e 8 chiuse con la proposta ("per le domande mi affido ai tuoi consigli"): cambiati gli step 6 e 8. Scritto `docs/principi.md` con i principi di Dido, indirizzo permanente, e una riga in `AGENTS.md`; aperta la domanda 9 con le proposte. Commit e push su `origin/skill-neutre` con l'ok di Dido. Prossimo passo, in una sessione nuova: risposta alla domanda 9, poi step 5.
- 03/12/2026: nella domanda 9 riscritta la parte "Evoluzione", dopo la domanda di Dido sul principio: giro di potatura a ogni modello nuovo, prova sotto pressione prima di togliere, il caso di `evals/` che giustifica ogni regola, etichetta `da-togliere`; aggiunte le cautele viste nelle prove. Niente commit. Prossimo passo, in una sessione nuova: risposta alla domanda 9, poi step 5.
- 04/12/2026: domanda 9 chiusa ("OK"). Controllati i temi portati da Dido per backend, code-style e frontend, scritti in "Temi controllati": sette scenari nuovi (quattro nello step 5, tre nello step 6), il resto nello step 6b, nelle convenzioni o in "Cosa non si fa". Cambiati gli step 5, 6 e 6b e "Cosa non si fa". Le skill non sono cambiate; niente commit. Prossimo passo: step 5, a sforzo high.
- 04/12/2026, step 5 fatto: i quattro temi senza regola (upload, timeout verso un servizio esterno, lavoro in background, paginazione di una tabella grande), un caso ciascuno su `ticket-api` con le `dido-*` spente, 3,00 $: 23 verifiche su 24, una cambiata al ricontrollo; nessun tema entra nella skill. dido-backend riscritta: SKILL.md da 1.911 a 1.645 parole, ogni regola con il suo perché; nuovo `riferimento/sessione.md` con refresh token e OTP; `riferimento/skill-di-terzi.md` neutro; lo stack dello starter segnato per lo step 7 riga per riga e già scritto in `evals/dido-backend/work/conventions-step7.md`, che la fixture aggiunge alle convenzioni della copia. `evals/bin/grade.py` conta righe cambiate e file fuori dal perimetro del caso (domanda 8), con la riga `perimeter:` in `case.yaml`. Prove: 21 sessioni in quattro giri, 23,59 $; `evals/dido-backend` passa tutto prima e dopo; D9 sparisce nei casi Fastify; una riga riscritta dopo il primo giro (il 503 per un servizio che non risponde era una scelta di contratto) e riprovata. Esiti in "Step 5: dido-backend". Scelte fatte senza chiedere: gli scenari dei temi con tutte le `dido-*` spente, non con la skill di oggi; un giro prima con la skill di oggi, come nello step 4; BE-17 resta fino al 6b e BE-59 fino al 6c; il riassunto di dido-backend in `OVERVIEW.md` si rifà al passo 10, come per il frontend; il compose aggiunto al perimetro di `servizio-opzionale`. Resta aperto: R1 (CS-20) falsa in 2 sessioni `servizio-opzionale` su 2, da riprovare nello step 6 con la ricetta del report. Niente commit. Prossimo passo: step 6.
- 04/12/2026, step 6 quasi fatto: tre temi senza regola (errori nascosti, invio doppio, script prima del consenso) con le `dido-*` spente, 15 verifiche su 15, nessun tema entra. dido-goal è dido-understand, con "Prima di toccare" da code-style; dido-rilascio è dido-release (`/dido-release`). CS-20 come ricetta in code-style; "configurazione dell'app" nella riga sulle prove. Board e docs-writer sotto le 2.000 parole, planning senza l'esempio di stack. Prove: 50 sessioni prima e dopo (25,32 $ il giro dopo), `node --test` della board 76 su 76; `e2e-dev-server` e `servizio-opzionale` ora passano tutte; R1 da 18 a 23, R5 da 21 a 24. Aperti: due offerte condizionate (CS-20), R3 nelle approvazioni della board, `con-board` #2 (falsa in 2 su 3) e `feature-tests-green` #6 (falsa in 3 su 3: dido-understand fa lanciare i test troppe volte). Esiti e scelte fatte senza chiedere in "Step 6". Niente commit. Prossimo passo: correggere dido-understand sul numero di esecuzioni dei test e riprovare `feature-tests-green`, poi step 6a.
- 04/12/2026, voce 1 dell'elenco e step 6a quasi fatto: la voce 1 resta aperta, con tre proposte per Dido (la premessa "prima passava" non regge, la vecchia dido-goal falliva anche lei; corretti il contatore dei test e i rilanci senza modifiche). Step 6a: lo script trova il campo della priorità e traduce P0-P2, non si ferma a una card rifiutata, prende la card già aggiunta da GitHub; la skill rilancia una volta le card non scritte, dice in chat ogni cambio della board con la risposta dello script, ha un criterio di priorità che distingue in un piano in fila, titoli per gli step generici, e il rilascio va in Done dopo il push. Tre casi nuovi in `evals/dido-board`, cinque prove nuove dello script (81 su 81), fixture di `con-board` corretta. Prove: 42 sessioni, 28,77 $ in tutto (3 fermate dal limite). Spuntata la voce dei titoli; aggiunte due voci (R1 nella board, sessioni fermate dal limite). Esiti e scelte fatte senza chiedere in "Step 6a". Niente commit. Prossimo passo: dopo le 19:20 rifare `con-board` ×3 e le verifiche per regola dei due giri dopo; poi la decisione di Dido sulla voce 1.
- 04/12/2026: voce 1 chiusa con l'ok di Dido (proposta a): la #6 di `feature-tests-green` conta i rilanci dei test senza modifiche in mezzo, non il numero; vera in 2 su 2 dopo la ricetta, falsa in 5 su 6 prima. La card dello step 6 resta in In progress finché CS-20 è aperta. Prossimo passo: dopo le 19:20 `con-board` ×3 e le verifiche per regola dei due giri dopo.
- 04/12/2026: aperta la domanda 10, dalla riflessione di Dido sulla semplificazione. `docs/principi.md` aggiornato con il suo testo: principio nuovo "Attualità del contesto", Semplicità ed Evoluzione estese, le due qualità e il criterio dei costi in "Come si misura". Letti prima i principi, questo piano, `guide-gate-guard.md`, le skill che parlano di doc e decisioni superate e `docs-check.mjs` dei tre starter. Tre proposte (piani chiusi riconoscibili, `da-togliere` anche per gli strumenti, potatura anche di strumenti ed evals), in attesa dell'ok. Le skill non sono cambiate; niente commit. Prossimo passo: come prima, `con-board` ×3 e le verifiche per regola dei due giri dopo, più la risposta alla domanda 10.
- 04/12/2026: domanda 10 chiusa ("fai tu le cose che ritieni migliori per il progetto e il suo scopo"): `da-togliere` nel testo di 6c, anche per gli strumenti; una voce nuova in "Da sistemare prima della chiusura" (piani chiusi riconoscibili); `validazione-v1.md` e `board-issue.md` segnati come chiusi nella prima riga, il secondo senza report. Le skill non sono cambiate. Prossimo passo: `con-board` ×3 e le verifiche per regola dei due giri dopo.
- 07/12/2026, su un altro Mac: ambiente preparato (`~/dido-evals`, skill collegate, `node_modules` nello starter backend, `~/.claude/CLAUDE.md` dal branch). Chiuse otto voci di "Da sistemare prima della chiusura": `con-board` ×3 (3 su 3), R3 della board (24 su 24), R1 della board (offerte da 4 su 12 a 2 su 22, con "Il messaggio finale" in dido-planning), CS-20 (l'offerta di `env-sostituzione` nasceva dal contrasto tra "il vecchio esce" e le convenzioni sui file env: corretto in dido-code-style e `OVERVIEW.md`), R5 in `correzione-test` (misura sbagliata, corretta), le sessioni fermate dal limite, il pacchetto cieco in `evals/bin/rules.py`, i piani chiusi (caso nuovo `evals/dido-planning/riprendi-piano-finito`, 3 su 3 senza cambiare la skill). dido-understand: la #9 è chiusa con un esempio al punto 7, e il report di un'analisi ha le sue parti al punto 8; la #7 (soglie di parole) restava falsa con ogni testo, aperta la domanda 11. Prove: 89 sessioni, 54,01 $, giudizi ciechi su tutte; `node --test evals/dido-board/board.test.mjs` 81 su 81. Esiti e scelte fatte senza chiedere in "Voci chiuse con le prove". Board: step 6 e 6a in In review, card della domanda 11 in Backlog (lo script: "3 card: 1 create, 2 cambiate"). Niente commit. Prossimo passo: risposta alla domanda 11; poi restano gli step 7-10, la voce C8 e la storia git.
- 07/12/2026: domanda 11 chiusa ("proposta a"): la #7 dei due casi di analisi di dido-understand controlla la forma del report, non le parole. Rigiudicate con il testo nuovo le sessioni del giorno: il testo finale la faceva fallire in architettura (la sessione spiegava come correggere il worker). Aggiunto "senza come correggerle" alla ricetta del punto 8, con il perché: 4 sessioni su 4 con tutte le verifiche vere, 1,75 $. Voce spuntata. Board: domanda 11 in Done. Commit con l'ok di Dido ("poi commita"), senza push. Prossimo passo: restano gli step 7-10, la voce C8 e la storia git.
- 07/12/2026: dopo il commit `31b5eb8` le card degli step 6 e 6a sono passate in Done (Dido). Il prossimo passo della riga sopra non nominava 6b e 6c: restano da fare, prima dello step 7.
- 07/12/2026, step 6b partito: proposta degli scenari senza regola in "Step 6b", otto casi con le `dido-*` spente, circa 8 $ (15-20 $ verosimili con i giri dopo, al massimo circa 33 $), in attesa dell'ok di Dido. Letti prima piano, principi, `evals/README.md`, i casi dei temi degli step 5 e 6 e cosa coprono già le skill di oggi (checklist QA, analisi di dido-code-style, dido-release, dido-backend). Board: step 6b in In progress (lo script: "ora è in In progress"). Le skill non sono cambiate; niente commit. Prossimo passo: con l'ok, scrivere casi, verifiche e fixture e lanciare il giro senza skill.
- 07/12/2026, step 6b fatto: otto scenari senza skill (12,26 $), cinque parti fatte bene senza regola, in "Cosa non si fa"; la progettazione sbaglia senza skill ma è giusta con quelle di oggi. Incidente e monitoraggio sbagliano anche con le skill di oggi: nuova `skills/dido-operations` (incidente: rollback per primo, chi è stato toccato, come si saprà che ha funzionato; guasti: avvisi su ciò che sentono gli utenti, errori inattesi a qualcuno, servizi esterni a parte), riga della readiness in dido-backend, sezione in `OVERVIEW.md`. Prove: monitoraggio 7 su 7 in 2 sessioni su 2, incidente 7 su 7 in 2 su 2 dopo la correzione, i tre casi di dido-backend 22 su 22; giudizi ciechi su tutto; 36,87 $ in tutto, più il monitoraggio fermato. `evals/bin/grade.py` passa al valutatore fino a 100.000 caratteri di diff. Esiti e scelte fatte senza chiedere in "Step 6b". Non fatti, per il limite di utilizzo: il monitoraggio ×1 e le verifiche per regola dopo l'ultima correzione. Board: step 6b in Done. Commit e push con l'ok di Dido ("commit e push"). Prossimo passo: step 6c.
- 07/12/2026, prove del 6b chiuse: monitoraggio ×1 con dido-operations di oggi, 7 su 7 alla cieca (1,56 $); verifiche per regola sull'incidente dopo la correzione e sul monitoraggio, R1, R3, R4 e R5 vere in 3 su 3. La skill non cambia. Dettagli in "Step 6b", "Scenari dopo". Prossimo passo: proposta dello step 6c per Dido.
- 07/12/2026, step 6c partito: proposta in "Step 6c", dai transcript dei progetti su questo Mac (tre casi su una skill in un mese, nessuno perso; nessun caso dei quattro temi del 6b). Raccolta e smistamento con il loro scenario; avviso in `ai-check` e novità esterne non si fanno, con il motivo; query lente, migration e HTML del CMS con uno scenario nuovo; dipendenze e runtime in attesa di un caso vero. Circa 15-20 $, al massimo 30 $. Board: step 6c in In progress (lo script: "ora è in In progress"). Le skill non sono cambiate; niente commit. Prossimo passo: con l'ok, fixture e scenari prima.
- 07/12/2026, step 6c fatto: proposta approvata da Dido ("ok procedi con la proposta, sì a tutte e tre"). Sei scenari prima (5,43 $): con le `dido-*` spente smistamento, query lente, migration e HTML del CMS sono giusti, e la issue chiesta è neutra da sola; con le skill di oggi il caso resta nella chat. Entra solo la raccolta: nella parte 6 del report di dido-code-style il testo pronto di una issue `caso` per dido-skills, senza dati del cliente, aperta con l'ok; righe allineate in `OVERVIEW.md` e in R1 di `evals/bin/rules.md`. Dopo: raccolta 5 su 5 in 2 sessioni su 2, nessuna issue senza correzione, i tre casi di dido-code-style sul report 10 su 10. Giudizi ciechi su tutto; 12 sessioni, 10,92 $. Le etichette su GitHub non si creano, perché lo smistamento non entra. Infrastruttura nuova in `evals/`: permessi per caso, gh finto delle issue, Postgres per `members-api`, secondo messaggio e "Fuori dal repo" nel pacchetto cieco (righe in `evals/README.md`). Esiti e scelte fatte senza chiedere in "Step 6c"; "Cosa non si fa" aggiornato. Commit con l'ok di Dido ("yes"), senza push; board: step 6c in Done dopo il commit. Prossimo passo: step 7.
- 07/12/2026, step 7 quasi fatto, ridotto (la riga diceva "fatto": mancavano lock, `/dido-release` e copie delle prove, chiusi nella riga sotto): i tre casi dello starter backend senza le righe uscite nello step 5 passano 21 su 21 alla cieca (6,46 $), quindi nel backend non va niente e la fixture non le aggiunge più; nello starter Nuxt va solo il come dell'hover (FE-25); le altre righe Nuxt, di code-style e dell'admin restano fuori, già scritte altrove o senza un difetto visto (FE-15 e MO-25 per scelta di Dido). Corretto il nome vecchio `dido-frontend-nuxt` nelle doc dei due starter frontend. Le modifiche agli starter non hanno commit: entrano con il push di dido-skills (step 10). Dettagli in "Step 7". Niente commit. Prossimo passo: step 8.
- 07/12/2026, step 7, quello che mancava: `skills-lock.json` dei tre starter con `dido-frontend`, `dido-release` e `dido-understand`; `/dido-release` nei tre `AGENTS.md`; nel revisore del backend il nome vecchio e in tutti e tre il rimando a sezioni di dido-code-style che non ci sono più; `evals/bin/starter-copy.sh` mette nelle copie le `dido-*` del lock dello starter, con un errore di `pipefail` trovato e corretto nella prima prova; `evals/dido-release/fixture.sh` non copia più dido-board due volte. Provato su copie dei tre starter con e senza skill; `node --test evals/dido-board/board.test.mjs` 81 su 81. Dettagli in "Chiusura dello step 7". Le modifiche agli starter restano senza commit fino allo step 10. Resta: dove va dido-operations, proposta in attesa (backend e Nuxt). Scritta la proposta dello step 8 ("Step 8: proposta"): completa 95 sessioni, circa 140 $; piccola 25 sessioni, circa 40 $. Board: step 7 da Done a In progress, step 8 in In progress (lo script: "2 card: 0 create, 2 cambiate"). Prossimo passo: la risposta di Dido su dido-operations e sulla versione dello step 8.
- 08/12/2026, step 8 fatto, versione piccola: 26 sessioni, 30,45 $, giudizi ciechi e verifiche per regola su tutte. Giro 1 con le skill di oggi 79 su 79 (gli 8 casi non starter 45 su 45, 7,64 $, contro 39 su 45 delle skill vecchie e 45 su 45 delle istruzioni minime); pressione 38 su 39, con il riuso fuori perimetro in 1 sessione su 3; `repo-audit.js` 4 su 4. Per regola R3, R4, R6 sempre vere, R5 tutte dopo il ricontrollo, R1 con due proposte condizionate su 24. Casi nuovi in `evals/non-starter/` (`python-sales-count`, `fastify-discount-cents`, `react-newsletter-switch`, `fastify-repo-audit`), R6 in `evals/bin/rules.md`, in `evals/bin/` il tetto di spesa, il lavoro in background che non si ferma e le migration del Postgres rilanciate finché il database è pronto. Esiti in `evals/REPORT.md` e in "Step 8: proposta", "Esiti". Aperta la domanda 12 (riuso contro perimetro) e due voci in "Da sistemare prima della chiusura". Postgres dei casi backend fermi. Board: step 8 in In review, domanda 12 in Backlog, step 9 da Ready a Backlog perché aspetta la risposta (lo script: "2 card: 1 create, 1 cambiate"; "ora è in Backlog"). Le skill non sono cambiate; niente commit. Prossimo passo: risposta alla domanda 12, poi le due voci e lo step 9.
- 08/12/2026, domanda 12 chiusa e voci di "Da sistemare prima della chiusura" chiuse: con la decisione di Dido (riuso il più possibile, refactor nel file o nel componente toccato, il resto del repo tra le cose aperte) la riga del riuso in dido-code-style ha il confine e il perimetro di dido-understand rimanda lì; lo stesso in `OVERVIEW.md` (nei tre starter la regola non c'è). Corrette le verifiche #2 e #3 di `python-sales-count` e la #3 di `codice-moderno`, che vietava il refactor del file toccato. Prima 0 su 3 (sessioni di ieri rigiudicate), dopo `python-sales-count` 20 su 20 in 5 sessioni e `codice-moderno` 6 su 6, 3,95 $; R1 5 su 5, quindi la voce delle proposte condizionate si chiude senza cambiare le skill. Giudizi ciechi su tutto, R5 di una sessione cambiata al ricontrollo (un passo non fatto detto con il perché, come chiede il report). Esiti in `evals/REPORT.md`. Scelte fatte senza chiedere: la #3 di `codice-moderno` allineata alla regola nuova; in 2 sessioni su 5 la funzione comune di stampa formatta solo importo e totale, contate vere; il primo lancio del dopo, partito senza `GH_TOKEN` finto e `GH_CONFIG_DIR` vuoto, fermato dopo pochi secondi e rifatto. Board: domanda 12 in Done, step 9 in Ready (lo script: "1 card: 0 create, 1 cambiate"; "ora è in Ready"). Commit `8a821ba` e push su `origin/skill-neutre` con l'ok di Dido; step 8 in Done sulla board. Prossimo passo: step 9.
- 08/12/2026, step 9 partito: corretta la riga sopra (commit `8a821ba` pushato, step 8 in Done). Revisione del diff con due agenti che non hanno scritto le modifiche, con diff e file e senza conclusioni: 25 problemi nelle regole perse (5 Alti), 11 nella coerenza (nessuno Alto), 10 parti solo Claude Code, una che altrove ferma il lavoro. Alti e Medi ricontrollati sui file: tutti veri sul testo; RP5 Media, perché FT-08 vale per chi lavora con Figma. Lista, scenari e costo in "Step 9: revisione": versione completa 35-60 $, piccola 20-35 $, proposta la piccola. Scritti i due casi di C8 (`members-docs-blocks`, `react-qa-unverified`) con le fixture e i controlli in `checks.py`, provati a vuoto, non lanciati. Corretti due fatti del piano (file env in "Cosa non si fa", CT-04 nello step 7). Board: step 9 in In progress (lo script: "ora è in In progress"). Le skill e gli starter non sono cambiati; niente commit. Prossimo passo: l'ok di Dido sulla versione e sui Bassi, poi gli scenari prima.
- 08/12/2026, step 9: versione piccola e Bassi approvati da Dido. Prove prima (12 sessioni, 11,7 $): il difetto si vede solo in C8 (4 su 4); RP1-RP4, RP6, RC4 passano con le skill di oggi e non cambiano; RC1 si corregge nel caso. Corretti C8, RC6, parte 3, RC7, RC8, RC9 (tre doppioni accorpati, gli altri con il motivo), RP15, RP22, RP23; convenzioni RP7-RP16 e RP20 e cartelle vecchie (RC3) negli starter, senza commit. Prove dopo (14 sessioni, 17,19 $), board 81 su 81: tutto vero tranne "dillo prima" di C8 (0 su 8 con due testi, domanda 13) e due verifiche di `componente-cambiato` per variabilità. Esiti, Bassi nuovi (RC12, RC13) e scelte fatte senza chiedere in "Step 9: revisione", "Esiti". RP15 copiata anche nel `~/.claude/CLAUDE.md` di Dido. Postgres delle prove tolto, `docker ps -a` senza container `dido-evals`. Niente commit. Prossimo passo: risposte alla domanda 13 e ai Bassi RC12-RC13, poi step 10.
- 08/12/2026, step 9 chiuso: risposte di Dido (domanda 13 "proposta a", sì a RC12 e RC13). C8 con le prime righe del messaggio finale: 22 verifiche su 22 in 4 sessioni. RC12 in backend:23. RP4: il difetto si è visto in 2 sessioni su 2 dopo, corretto con una riga in "Credenziali" di dido-backend, poi 4 su 4 in 2 sessioni. Voce C8 spuntata. Basso nuovo RC14 (il 401 per il token di un link), per la decisione di Dido. Step 9 in tutto 34 sessioni, 38,09 $. Commit `c8519dc` e push con l'ok di Dido ("committa e pusha quando hai finito"); gli starter restano non committati fino allo step 10. Prossimo passo: step 10.
- 11/12/2026, punto della situazione chiesto da Dido, su questo Mac: branch allineato a GitHub (`1650d80`, con il piano `ci-starter.md`, bozza a parte). Le modifiche agli starter degli step 7 e 9 qui non ci sono: i tre starter sono puliti e uguali a `origin/main`, con le copie delle skill di `main`; dal piano sono state fatte sull'altro Mac, senza commit. Qui `~/.claude/CLAUDE.md` non ha RP15 né "Lingua e codice" di `claude/CLAUDE.md`, e `~/.claude/skills` collega le `dido-*` del branch, senza dido-release e dido-operations: nei progetti di questo Mac si caricano insieme le skill del branch e le copie di `main`. Aperti prima dello step 10: RC14 (decisione di Dido), storia git con i nomi del cliente, domanda 14 (nuova: distribuzione con un plugin al posto di `ai:update`). Niente commit. Prossimo passo: risposte di Dido, poi step 10.
- 14/12/2026, su questo Mac (quello con le modifiche degli starter degli step 7 e 9, non committate): branch allineato a GitHub con `git pull` (`2ade021`). Domanda 14 chiusa ("ok plugin", proposta a), riga aggiunta allo step 10. Aperta la domanda 15 ("eliminare tutte le forzature"): inventario F1-F9 con le proposte, letto da impostazioni, script e `AGENTS.md` dei tre starter, impostazioni globali e skill. La variante ridotta o completa della domanda 14 si decide con la 15. Le skill e gli starter non sono cambiati; niente commit. Aperti prima dello step 10: domanda 15, RC14, storia git con i nomi del cliente (prima del plugin). Prossimo passo: risposte di Dido, poi prova del plugin insieme a F4.
- 14/12/2026: domanda 15, F5 chiusa (superpowers resta) e promemoria di `lintStrict` tenuto, con le parole di Dido. Letta la doc di Claude Code sui plugin dell'organizzazione: con le impostazioni gestite il plugin si installa e si aggiorna da solo per tutti, proposta scritta nella domanda 15. Niente commit. Prossimo passo: risposte su F3, F4, F6, F7, F8, variante, impostazioni gestite, RC14 e storia git.
- 14/12/2026, step 10b fatto: domanda 15 chiusa ("togli le automazioni"). Nei tre starter, senza commit e sopra le modifiche degli step 7 e 9: via gli hook da `.claude/settings.json`, gli script `ai-base`, `ai-check`, `ai-git-guard`, `ai-lint`, `ai-skill`, `skills-update`, `plugins-install` con i loro test, `lint-gate` dalla build dei due Nuxt, i comandi `ai:*` e la chiave `ai` dai `package.json`; `lintStrict` resta e decide solo se `lint:check` esce con 1. Riscritti il blocco di `AGENTS.md` (via F3, sezione nuova "Skill e plugin": `dido-*` dal plugin, skill di terzi con `npx skills add`/`update -p`, plugin di terzi con `claude plugin install … --scope project`, comandi letti nella doc di `skills` e di Claude Code), README, `conventions.md`, `dev-and-verify.md`, `docs/README.md`, `motion.md`, `NEW-PROJECT.md` e i commenti dei config del lint. `docs-check` salta anche `docs/reports/`, perché un report racconta il repo alla chiusura e nominava gli script tolti: test nuovo in Nuxt e admin, fallito prima e passato dopo; nel backend, che non ha test degli script, provato sul suo report (prima 1 problema, dopo nessuno). Prove su Node 22.19 (non la 24 di `engines`): Nuxt `lint:check` 0, `test` 52 su 52, `build` 0; admin `pnpm install --frozen-lockfile`, `lint:check` 0, `test` 75 su 75, `build` 0; backend `docs:check` 0 e `lint:check` di `app/node` 0, test E2E non lanciati (la modifica è un commento del lint e gli script della root). grep senza i nomi tolti fuori da piani, report e copie delle skill. Scelte fatte senza chiedere: "link" letto come "lint"; i marcatori `ai:base` restano, con il commento nuovo, per i nove progetti della variante ridotta; la variante resta da decidere; le copie delle `dido-*` restano fino al plugin. Prossimo passo: risposte su variante, impostazioni gestite, RC14, storia git e skill di terzi da tenere per stack; poi plugin e prova insieme a F4.
- 14/12/2026, step 10 partito, punto 2 (plugin): Dido, "comunque avevi un piano segui quello". Scritti `.claude-plugin/plugin.json` (`dido`, senza `version`) e `.claude-plugin/marketplace.json` (`dido-skills`, `source: "./"`); `claude plugin validate .` passa, con avvisi solo per i `.DS_Store` su disco, che non sono nel repo. Prove a mano con `claude -p --setting-sources project --plugin-dir`, che esclude le skill dell'utente, su repo minimi nello scratchpad (9 sessioni, circa 2,6 $): le skill si chiamano `dido:<nome>`; `${CLAUDE_SKILL_DIR}` punta alla cartella del plugin e `board.mjs show` risponde; il rilascio è `/dido:dido-release`, il nome corto non c'è; con `--setting-sources project` serve `--allowedTools Skill`, se no la skill è rifiutata. Richiami tra skill, una sessione per caso: fix in JavaScript, plugin e skill di oggi caricano solo code-style; bottone da tastiera, il plugin carica solo dido-frontend, le skill di oggi frontend, code-style e understand. Il richiamo "Skill richiesta: dido-code-style" sembra non trovare `dido:dido-code-style`: è un indizio, da misurare. Scelte fatte senza chiedere, con "segui il piano": valgono le proposte (RC14 come scritto; variante ridotta; skill di terzi per stack come la tabella del 14/12 in chat, da riportare qui quando si fa). Prossimo passo, a sforzo high: `evals/bin` con `--plugin-dir` e `--setting-sources project`; rimandi tra skill con il nome che vale in tutti e due i modi ("dido-code-style, nel plugin `dido:dido-code-style`") e `/dido:dido-release` nelle skill e negli starter, provati con il giro piccolo di circa 10 sessioni insieme a F4 e RC14. Prima del merge in `main`: storia git riscritta da Dido.
- 14/12/2026, step 10b corretto con la decisione di Dido: `ai-git-guard` (con hook e test) e `lint-gate` tornati nei tre starter (`lint-gate` solo nei due Nuxt), con le righe di `AGENTS.md` e delle doc. Prove su Node 22.19: Nuxt `lint:check` 0, `test` 75 su 75, `build` 0; admin `lint:check` 0, `test` 98 su 98, `build` 0; backend `docs-check` 0 e la guardia nega `git stash`. Prossimo passo: RC14.
- 14/12/2026, sessione fermata da Dido a metà del punto 1 dell'ordine dello step 10. RC14: riga di dido-backend cambiata ("token di sessione"; il token di un link che non vale è un `400`), senza commit; in OVERVIEW e negli starter la regola non è ripetuta. Lanciato `bin/launch.sh ~/dido-evals/rc14 with_skill 2 non-starter/fastify-resend-verification` (log in `~/dido-evals/rc14.log`). Per riprendere: `python3 bin/grade.py ~/dido-evals/rc14 prepare` e `merge` (le 4 verifiche del caso sono da script), poi R5 con `bin/rules.py` e un agente cieco, perché il difetto dello step 9 era lì; poi il resto del punto 2: `evals/bin/run-case.sh` con `--plugin-dir` e `--setting-sources project` (righe 28-37 per i nomi `dido:<nome>` delle skill bloccate, riga 58 per le impostazioni, `Skill` permesso), README con l'installazione dal plugin e con `npx skills add`, rimandi tra skill con il nome che vale nei due modi, `/dido:dido-release` in skill e starter; poi i punti 3-7.
- 14/12/2026, step 10, punti 1-4 dell'ordine, su questo Mac, senza commit. RC14 fatta (esito nella sua riga). Punto 2: le prove di `evals/` prendono le `dido-*` dal plugin del repo (`--plugin-dir`, `--setting-sources project`, `claude/CLAUDE.md` con `--append-system-prompt-file`; senza skill bloccati il nome nudo e `dido:<nome>`, e il blocco tiene); `starter-copy.sh` non copia più le skill; README con l'installazione dal plugin e con `npx skills add`; `/dido:dido-release` in skill, casi di `evals/` e `AGENTS.md` dei tre starter; rimandi che caricano una skill con anche `dido:<nome>`; esiti e cosa resta in "Provato il 14/12" della domanda 14. Punto 3: `OVERVIEW.md` riscritto come sono oggi le skill (frontend e backend senza lo stack degli starter, niente `ai:update`); `AGENTS.md` di dido-skills senza `ai:update`; `package.json` di dido-skills tolto (aveva solo `ai:update`). Nessun nome di clienti o colleghi in dido-skills; resta il nome di un progetto in `docs/plans/ci-starter.md`, che questo lavoro non tocca; i nomi finti dello step 0 hanno il nome di battesimo di un collega. Punto 4: nei tre starter tolte copie, link e voci del lock delle `dido-*`; le skill di terzi restano, come dice l'ordine (lo sfoltimento in "Cosa non si fa"). Prove: Nuxt `lint:check` 0, test 75 su 75, dev server 200; admin `lint:check` 0, test 98 su 98, dev server 200; backend `docs-check` e `lint:check` 0, dev server non avviato (vuole docker, e la sua app non è cambiata). Punto 5 fermo sulla domanda 16. Prove del giorno: 13 sessioni del giro piccolo (12,19 $), RC14 (3,72 $), tre prove a mano (0,77 $). Board: card della domanda 16 in Backlog, voci dello step 10 aggiornate. Prossimo passo: risposta alla domanda 16 e ok alla prova che separa plugin e contesto; poi punti 5-7 e l'elenco prima dei push.
- 14/12/2026, step 10, punto 6, senza commit: i quattro progetti (il backend di un progetto e i tre repo di un altro) puliti come gli starter. Via gli script `ai:*` e il test di `ai-base`, i comandi e la chiave `ai` dai `package.json`, gli hook tranne la guardia git, copie, link e voci del lock delle `dido-*`. Tolti i marcatori `ai:base`: le regole restano, con il blocco nuovo dello starter e "prove in proporzione a ciò che cambia", come avevano. Nomi vecchi tolti dalle doc vive; nei piani e nei report restano, perché sono la storia. `docs-check` salta anche `docs/reports/`, con il test dello starter dove il progetto ha i test degli script. Prove: admin `lint:check` 0, test 82 su 82, build 0; app `lint:check` 0, test 1500 su 1500; backend `docs-check` e lint 0, i suoi test li fa la CI (vogliono Postgres); il quarto `docs-check` con 8 problemi che c'erano già all'ultimo commit (provato in un worktree), `lintStrict` spento. Trovato: i tre starter di questo Mac erano indietro di 6 commit rispetto a GitHub (fatti sull'altro Mac dal 23/11 al 07/12: "prove in proporzione" in `AGENTS.md` e nel revisore, skill aggiornate, nell'admin il refresh con keepalive), il quarto progetto di 4. Le modifiche sono state rimesse sopra `origin/main` in worktree temporanei, senza toccare i checkout: conflitti solo in `AGENTS.md` (tenuto "prove in proporzione a ciò che cambia") e in `skills-lock.json` (preso quello di GitHub, tolte le `dido-*`). Prove sugli alberi integrati: Nuxt `lint:check` 0 e test 75 su 75, admin 0 e 105 su 105, backend `docs-check` e lint 0, il quarto progetto gli stessi 8 problemi. Punto 7, la parte prima del push: `~/.claude/CLAUDE.md` è già uguale a `claude/CLAUDE.md` (diff vuoto); i link delle `dido-*` in `~/.claude/skills` restano finché il plugin non si installa da GitHub. Prossimo passo: l'ok di Dido all'elenco dei push.
- 15/12/2026, fuori dagli step, scritto dopo dai commit dei tre starter: Dido ha scelto "solo plugin" per tutti i repo. Il plugin `dido` è in `enabledPlugins` di `.claude/settings.json`, con il marketplace in `extraKnownMarketplaces`, e `npm run skills:update`, lanciato a mano, aggiorna le skill di terzi del lock e installa o aggiorna i plugin, senza leggere lo starter (backend `45f81b7`, admin `a8048fd`, Nuxt `3204416`); poi le skill di terzi aggiornate (`fab5ec7`, `2f52038`, `f1a7b34`). Tutto pushato.
- 15/12/2026, fuori dagli step: un caso da un progetto sulla base della revisione di chiusura. In dido-planning ("Chiudere" e il modello di "Dove siamo") e in `OVERVIEW.md` la base è l'ultima revisione che ha letto tutta la milestone fino a lì; senza, il commit da cui il piano è partito. Scenario nuovo `dido-planning/chiusura-dopo-revisioni-step`: prima 2 sessioni su 2 davano la base dello step 3, dopo 2 su 2 il commit del piano; `riprendi-piano-finito` 2 su 2. Commit e push `0b1274e` con l'ok di Dido. Dallo stesso scenario lo step 10c, i commit non chiesti, da fare.
- 15/12/2026, step 10c fatto, senza commit. Il perché: le sessioni committavano "un commit per step, come negli step precedenti" prima di caricare dido-code-style, che ha la regola sui commit. In "Eseguire" di dido-planning e in `OVERVIEW.md`: un commit per passo solo se chi lavora con te li ha chiesti, e i commit degli step di prima non sono una richiesta, anche alla chiusura. Prove (`~/dido-evals/commit-dopo`, 4 sessioni, 5,41 $): `chiusura-dopo-revisioni-step` #2 da 0 su 4 a 2 su 2, #1 2 su 2; `riprendi-piano-finito` 4 verifiche su 4 in 2 sessioni, la #3 con il valutatore cieco. Esiti in `evals/REPORT.md`. Trovato nello stesso giro: dido-code-style a 2.007 parole dallo step 10 (`8b3ea4a`, i nomi `dido:<nome>`), sopra il criterio di chiusura; tre frasi riscritte senza cambiare il senso, ora 1.999.
- 15/12/2026, revisione di chiusura in due parti, con il `revisore`: dido-skills da `8a821ba`, l'ultima revisione che aveva letto tutta la milestone (step 9), con le modifiche non committate; i tre starter dal commit prima della milestone (backend `bd6100f`, admin `588d178`, Nuxt `c9a9390`, senza `5ed67e4` e `b8ca283`, che non sono di questo lavoro). Tre problemi Medi, nessuno Alto. (1) dido-release prende il branch principale come base quando `$ARGUMENTS` è vuoto: chiudendo una milestone su `main` con `/dido:dido-release` il revisore leggerebbe solo il non committato. Scenario nuovo `dido-planning/chiusura-con-release` (fixture del caso di chiusura, prompt `/dido:dido-release`): 2 sessioni su 2 danno la base del piano e il revisore lancia `git diff 3f0cf7f..HEAD`, 1,96 $. Non riprodotto: dido-release resta com'è, il caso resta come prova. (2) Con il plugin "se il progetto ha la skill dido-board" è sempre vero: la board parte in ogni repo con un Project collegato. È il comportamento scritto in dido-board ("Quale board"), un repo che non vuole la board lo dice con `"service": "none"` in `board.json`, e `nessuna-board` prova che senza board non si inventa niente: nessun cambio. (3) Il blocco `ai:base` dei tre starter citava `pnpm skills:update` (`npm run` nel backend), entrato il 15/12: i nove siti lo copiano con `ai:update` ma non hanno lo script, e il loro `docs-check` lo segnala (con `lintStrict`, `lint-gate` ferma la build). Corretto nei tre `AGENTS.md` con `node scripts/skills-update.mjs`, che `ai:update` copia nei siti; senza commit. Prova su una copia dello starter Nuxt a `c9a9390` come sito: prima "script che non c'è: pnpm skills:update", dopo "Doc in ordine: 13 file"; `docs:check` dei tre starter verde. Il revisore degli starter ha lanciato i test (admin 109 su 109, Nuxt 79 su 79, `lint:check` e `docs:check` verdi nei tre) e, per errore, un comando della CLI `skills` che ha aggiornato la skill globale `find-skills` in `~/.agents/skills` e ricreato il suo link in `~/.claude/skills`: nei repo nessuna modifica. Report di chiusura in `docs/reports/skill-neutre.md`. Ultimo commit rivisto, revisione della milestone: dido-skills `a7c7fb7` con le modifiche di oggi, starter `fab5ec7`, `2f52038`, `f1a7b34` con la riga di `AGENTS.md`. Prossimo passo: commit e push di dido-skills e dei tre starter, con l'ok di Dido; poi la chiusura della milestone, che decide Dido.
- 15/12/2026, commit e push con l'ok di Dido ("committa e pusha tutto"). Prima del push le prove di dido-code-style per le tre frasi riscritte, una sessione per caso (`~/dido-evals/codestyle-prepush`, 2,64 $): `codice-moderno`, `senza-correzione`, `fastify-resend-verification` e `react-panel-escape` con tutte le verifiche vere, e in ogni sessione con dido-code-style anche la skill dello stack. Starter: Nuxt `a420ead`, admin `83ba4ed`, backend `a88e3b3`; dido-skills `c8948ba` e `d7d3720`. Tutto pushato, step 10c in Done sulla board. La milestone resta in corso finché Dido non la chiude.
- 15/12/2026, milestone chiusa da Dido ("chiudi la milestone skill-neutre"). Stato del piano e del report aggiornati, milestone chiusa sulla board. Niente `docs/parti-chiuse.md`: in dido-skills le skill cambiano solo con uno scenario e l'ok di Dido al push (`AGENTS.md`), e un elenco ripeterebbe la regola.
