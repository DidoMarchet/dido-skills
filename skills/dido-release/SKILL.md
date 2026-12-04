---
name: dido-release
description: "Usare quando chi lavora con te scrive /dido-release per chiudere un lavoro: perimetro, revisione indipendente, correzioni, prove in proporzione a ciò che cambia, commit, push e controllo del deploy."
disable-model-invocation: true
argument-hint: "[base del confronto, es. main]"
---

# Chiudere un lavoro

Per un lavoro di qualunque dimensione, quando lo chiede chi lavora con te, con `/dido-release`. **Skill richieste:** dido-code-style e la skill dello stack. Se il lavoro ha un piano, anche dido-planning: il passo e "Dove siamo".

Base del confronto: $ARGUMENTS (se è vuota, il branch principale). I comandi sono quelli delle istruzioni del progetto (`AGENTS.md` o `CLAUDE.md`, README, gli script del gestore dei pacchetti). Un passo che il progetto non prevede (niente E2E, niente deploy) si salta e si scrive nel report.

Si passa al passo successivo solo quando la condizione è vera, perché ogni passo lavora su ciò che il precedente ha lasciato.

1. **Perimetro.** Rileggi la richiesta. Lancia `git status --short` e `git diff --stat <base>`. Per ogni file chiediti se serve alla richiesta o se lo chiede una regola delle skill `dido-*`:
   - è una tua modifica e non serve → annullala;
   - non l'hai fatta tu (un'altra sessione, una persona) → non toccarla e non metterla nel commit; scrivila nel report.

   Condizione: ogni file rimasto serve. Perché: un file in più nel commit è rumore da rivedere o il lavoro di un altro.

2. **Revisione indipendente.** Avvia il subagente `revisore` o, se il progetto non lo ha, un subagente che non ha scritto il codice. Il messaggio contiene solo:
   - la richiesta, parola per parola;
   - i criteri di chiusura;
   - il riferimento di design, se il lavoro tocca l'interfaccia;
   - la base del confronto.

   Le tue conclusioni non ci vanno: il revisore giudica il diff. Perché: chi ha scritto il codice ci vede ciò che voleva scrivere.

3. **Verifiche veloci**, mentre il revisore lavora: il lint in sola verifica e i test collegati ai file toccati. Condizione: tutto verde e rapporto del revisore arrivato.

4. **Correzioni.** Ogni problema Alto o Medio nel perimetro si corregge con un test che senza la correzione fallisce, dove un test si può scrivere (dido-code-style, "Test"). Poi rifai il passo 3. Dopo una correzione Alta il revisore fa un secondo giro sul diff nuovo. Se dopo due giri resta un problema Alto, fermati e chiedi: un terzo giro di solito sposta il problema invece di chiuderlo.

5. **Prove in proporzione a ciò che cambia.** Guarda il diff dalla base:
   - tocca codice condiviso (configurazione dell'app, layout, componenti comuni, store, rotte, middleware, schema del database, dipendenze) o chiude una milestone → la suite completa dei test, con tutte le prove end-to-end sulla build, e la build, una volta;
   - altrimenti → bastano le verifiche del passo 3, più la build se il progetto ne ha una. La suite completa non parte, e il report dice perché.

   Se qualcosa fallisce: correggi e rilancia solo i test falliti finché passano. La suite completa si rilancia solo se la correzione tocca codice condiviso. Un test che fallisce per motivi estranei alla modifica non si corregge qui: va nel report con l'output. Perché: un lavoro di pochi minuti non diventa un'ora di prove, e ciò che non c'entra non entra nel commit.

6. **Commit**, quando dido-code-style dice che si può. `git add` per nome dei soli file di questo lavoro, messaggio in italiano, con piano e passo se c'è un piano. Se il progetto ha la skill dido-board, dopo il commit porta in Done gli step entrati nel commit che non aspettano altro. Uno step che aspetta ancora il push o il deploy, come quello del rilascio, resta dov'è e va in Done dopo il push. Perché: Done dice a chi guarda la board che quella parte è chiusa.

7. **Push e deploy solo con l'ok di chi lavora con te**, perché arrivano ad altri e non si annullano. Chiedilo insieme al report. Dopo il push aspetta la CI, dove c'è: il lavoro è chiuso quando è verde. Dopo il deploy guarda lo stato e prova sull'ambiente ciò che è cambiato:
   - un'interfaccia: le pagine toccate, con screenshot da mobile e da desktop e la console del browser;
   - un'API: una chiamata vera.

8. **Report**, come lo vuole dido-code-style: cosa è cambiato, cosa è stato verificato (comando ed esito) e cosa no, cosa ha trovato la revisione e come è stato corretto, il controllo di sicurezza, le scelte fatte senza chiedere, cosa resta aperto. Se c'è un piano, aggiorna "Dove siamo".
