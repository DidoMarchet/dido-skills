---
name: dido-planning
description: Usare quando un lavoro ha più passi o va oltre una sessione (un progetto nuovo, una milestone, una funzionalità grande, un ridisegno, una migrazione, una richiesta che tocca app e backend insieme), quando si chiede un piano, una roadmap, gli step, "dove siamo", di riprendere un lavoro, di chiudere una milestone o di scrivere il report di chiusura, e quando arriva una richiesta a metà di un piano.
---

# Pianificare e portare a termine i lavori grandi

Il metodo per portare avanti un lavoro di più passi: un piano scritto e approvato, passi piccoli verificati uno alla volta, un report alla chiusura, e le doc come memoria tra una sessione e l'altra. **Skill richiesta:** dido-code-style (`dido:dido-code-style` dal plugin), più la skill dello stack.

Una richiesta piccola (un fix, un ritocco, una pagina) non passa da qui: si fa e basta. Se non è chiaro se serve un piano, proponilo in chat in poche righe e lascia scegliere.

Le skill di processo di altri (brainstorming, scrittura ed esecuzione di piani, sviluppo con subagenti) si possono usare per le loro tecniche, ma piano, cartelle, domande, commit e report restano quelli di questa skill, anche quando quelle dicono "sempre" (dido-code-style, `riferimento/skill-di-terzi.md`).

## Chi decide cosa

- **Chi lavora con te** decide il prodotto (cosa fa, per chi, le priorità), il design delle schermate e dei gesti, approva il piano, decide quando una milestone si apre e si chiude, e fa le prove sui dispositivi veri.
- **L'agente** fa le scelte tecniche (schema, migration, librerie, decisioni) e le scrive nel piano, dentro questi paletti: semplicità, scalabilità, niente colli di bottiglia, niente risorse sprecate, niente overengineering. A chi lavora con te si chiedono le decisioni di prodotto e i consensi che le skill `dido-*` gli riservano (operazioni distruttive, produzione, parti chiuse).
- Prima del piano si chiede solo ciò che manca e cambia il risultato, in un messaggio solo, con una proposta per ogni domanda. Se il piano è approvato senza risposta vale la proposta, e il piano la riporta. Con un design di riferimento, il brief è il design.

## Dove stanno le cose

Nel `docs/` del repo principale del progetto: quello che il suo `AGENTS.md` o `CLAUDE.md` indica, di solito l'app. Un piano che tocca più repo (app, backend, admin) sta lì, e negli altri repo i commit citano piano e passo: una copia sola.

| File | Cosa |
|---|---|
| `docs/PROJECT_CHARTER.md` | solo per un prodotto nuovo: requisiti, invarianti, milestone con i criteri di chiusura, registro delle richieste (D1, D2…). Su cosa fa il prodotto vince il charter, su come si scrive il codice vincono le skill |
| `docs/plans/<nome>.md` | un piano per milestone o per funzionalità |
| `docs/design/<nome>.html` | il design da far approvare prima di costruire |
| `docs/decisions/NNNN-<titolo>.md` | una decisione tecnica non banale. Se il repo ha già un registro delle decisioni, va lì, con il suo schema |
| `docs/reports/<nome>.md` | il report di chiusura |
| sezione "Dove siamo", in fondo al piano in corso | lo stato di adesso, riscritto a ogni passo: è la memoria tra le sessioni |
| `docs/plans/<nome>-storia.md` | la storia del piano, una voce per passo: si allunga, e a inizio sessione non si legge |

## Il piano

```md
# Piano <nome>: <cosa, in una riga>

> Stato: **bozza, da approvare** (oppure **approvato da <nome> il gg/mm/aaaa**, "<le sue parole>").
> Riguarda <repo e parti>. Lo stato sta in "Dove siamo", in fondo a questo piano.

## Cosa si chiede e cosa si fa
| Voce (dal charter o dalla richiesta) | Cosa si fa |

**Si chiude quando**: <criteri che si verificano con una prova>.

## Cosa c'è già
## Step
1. **Design** delle schermate e dei gesti che il design non ha, da approvare prima di costruire (`docs/design/`). Senza un'interfaccia nuova, niente design.
2. **Decisione tecnica** (`docs/decisions/NNNN-<titolo>.md`), con le misure che servono a prenderla.
3. Un passo per ogni pezzo che si verifica da solo (backend, app, una funzione).
4. **Prove** di chiusura.
5. **Revisione del codice** indipendente, con le correzioni.
6. **Chiusura**: report e "Dove siamo".
## Interfacce tra i passi  (solo se un passo usa ciò che ne produce un altro: funzione, endpoint, campo, con i nomi esatti)
## Casi che i test non coprono  (gli input e i guasti più probabili che nessun test dei passi prova, ognuno con il test da aggiungere al passo giusto)
## Misure            (solo se il lavoro ha un rischio di memoria, carico o tempi)
## Dipendenze nuove  (o "nessuna")
## Cosa non si fa    (e dove andrà)
## Domande aperte  (solo di prodotto, con la proposta; le risposte con la data)
## Dove siamo        (lo stato di adesso, riscritto a ogni passo, al massimo 15 righe: l'ultimo passo fatto e con cosa è verificato, cosa resta, le domande aperte, le scelte fatte senza chiedere ancora da confermare, l'ultimo commit rivisto e se la revisione era di un passo o della milestone)
```

- I passi sono piccoli e ognuno si verifica da solo. Uno che non si riesce a provare va diviso.
- Uno step che prende una persona diversa da chi prende di solito le card lo dice nel suo testo: "Chi: <nome>".
- Una richiesta a metà piano che cambia il piano diventa un passo con la sua data, messo dove va fatto (8b, 9b.1, 9b.2…). Se c'è il charter, entra anche nel registro. Una richiesta piccola si fa e si scrive nella storia del piano.
- Ciò che resta fuori si scrive in "Cosa non si fa", così non torna a ogni sessione.
- Niente si perde: ciò che emerge durante il lavoro (un problema fuori dal passo, una richiesta, un dubbio, un rinvio) entra subito nel piano, con la data: un passo nuovo, "Cosa non si fa" o "Domande aperte". Mai solo in chat.
- Una Bassa (dido-code-style, "Revisioni"), da una revisione o vista lavorando, va in "Cosa non si fa" in una riga, con file, riga e cosa succede: niente passo, card o domanda. Nel messaggio finale è una riga tra le cose aperte, senza proposta. Diventa lavoro solo se chi lavora con te la sceglie da sé, e le Basse scelte insieme sono un passo solo. Perché: un passo per una Bassa costa prove e revisione come uno vero.

## Eseguire

- Un passo alla volta, nell'ordine del piano. Niente funzioni di una milestone successiva: al massimo gli agganci nel modello dei dati che il piano approvato prevede.
- Il design viene prima del codice: un'interfaccia nuova non si costruisce prima dell'ok di chi lavora con te. Il design lo propone l'agente, con gli screenshot o un prototipo in `docs/design/`.
- Un invariante del charter non si viola mai: se un passo sembra chiederlo, ci si ferma e si chiede.
- Una scelta tecnica non banale va nel registro delle decisioni (vedi la tabella) nella stessa modifica: contesto, scelta, cosa è stato verificato, alternative scartate. Se cambia il charter, si aggiorna anche lui.
- Ogni passo finisce verificato (dido-code-style, "Fatto vuol dire verificato") e con due scritture: la voce del passo in fondo a `docs/plans/<nome>-storia.md` (data, passo, commit, con cosa è verificato, scelte fatte senza chiedere), e "Dove siamo" riscritto come stato di adesso, al massimo 15 righe. Quello che non conta più per il lavoro che resta (passi chiusi, riprese, verifiche già fatte) esce da "Dove siamo" e resta nella storia. Un "Dove siamo" che trovi più lungo lo riscrivi così, e il testo di prima va nella storia, intero. I numeri delle prove e i comandi non ci vanno. Perché: "Dove siamo" si rilegge a ogni sessione, e ogni riga in più costa a ogni sessione e nasconde lo stato.
- Se il progetto ha la skill dido-board (`dido:dido-board` dal plugin), caricala quando il piano è approvato o ripreso, quando una sua domanda si apre o ha risposta e quando uno step parte, è fatto, entra in un commit, cambia o esce dal piano, e quando chi lavora con te chiude la milestone: tiene allineata la board del progetto (il GitHub Project collegato al repo o la board di Infinity), e non ferma mai il lavoro.
- Un commit per passo solo se chi lavora con te ha chiesto i commit (dido-code-style), con piano e passo nel messaggio, in italiano: `M2 step 4: filtri della lista ordini`. I commit degli step di prima non sono una richiesta, anche alla chiusura: un ok vale per il lavoro per cui è stato dato. Se sullo stesso repo lavorano più agenti, committa solo chi coordina, dopo aver guardato il diff e rilanciato le prove.

## Chiudere

Prima del report si ripassa il piano voce per voce, con la sua storia: ogni riga di "Cosa si chiede", ogni passo, ogni domanda e ogni cosa emersa ha un esito, e quello che non è fatto va in "Cosa resta aperto" con dove andrà. Poi la revisione indipendente dell'agente `revisore`, con base il commit dell'ultima revisione che ha letto insieme tutta la milestone fino a lì, anche divisa in parti, come la segna "Dove siamo"; senza una revisione così, il commit da cui il piano è partito. La revisione di un solo passo non vale come base: non vede i problemi tra un passo e l'altro. Dove il progetto non ha il `revisore`, un agente che non ha scritto il codice, con il diff e senza le tue conclusioni. I problemi Alti e Medi si correggono con un test, come dice dido-code-style ("Test"). Poi il report:

```md
# Report <nome>: <cosa>

> Stato al gg/mm/aaaa: **pronta per la chiusura** (o cosa manca; **chiusa da <nome> il gg/mm/aaaa** quando viene chiusa). Piano: [<nome>](../plans/<nome>.md).

## In breve
| Voce | Esito (con la decisione o il passo) |
## La prova di chiusura    (cosa, su cosa, con i numeri)
## Prove                   (lint, test, E2E, moduli spenti: comando, data, esito)
## Revisione del codice    (cosa ha letto, cosa ha trovato, come è stato corretto)
## Sicurezza              (cosa è stato controllato, cosa è emerso)
## Scelte fatte senza chiedere
## Cosa resta aperto
## Come rifare le prove
```

La milestone la chiude chi lavora con te. Fino ad allora il piano resta in corso. Le parti chiuse vanno in `docs/parti-chiuse.md` (dido-understand).

## Riprendere

A inizio sessione si leggono il piano in corso con il suo "Dove siamo" e le ultime decisioni, prima di toccare il codice. La storia si apre solo per cercare una cosa precisa, come il perché di una scelta. Ciò che è segnato come fatto non si rifà: si riapre solo con un difetto riprodotto e, in una parte chiusa, con l'ok di chi lavora con te.

## Il messaggio finale

Anche quando la sessione ha solo approvato, cambiato o ripreso il piano, senza codice, il messaggio finale è breve e ha le parti di "Il report" di dido-code-style, in quell'ordine: carica la skill, se non l'hai fatto. Non ricopia "Dove siamo". Una data o un'interpretazione che hai scelto tu è una scelta fatta senza chiedere, detta con il motivo, e il punto finisce lì. Perché: cosa fare delle scelte lo decide chi legge, e un'offerta in fondo al messaggio gli chiede una risposta che non serve.
