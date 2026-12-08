# Verifiche per regola

Le regole del report che valgono in ogni caso, giudicate da `rules.py` su sessioni di più giri. Tutto quello che sta sotto la riga del pacchetto finisce in testa a `bundle.md`. Una regola nuova è una riga `- **RN**` nell'elenco; R2 (l'ultima riga è una cosa aperta o una domanda) è stata tolta il 03/12, perché la parte 7 del report chiude con il commit. Il 07/12 R3 non chiede più "cosa è cambiato" nelle risposte che non chiedono modifiche, che hanno la loro forma in dido-understand, e R5 non vale dopo una correzione di chi lavora con l'agente, perché lì la parte 6 del report di dido-code-style chiede di dire la regola. Dal 07/12 (step 6c) R1 non conta l'ok per aprire la issue di un caso, che la parte 6 del report chiede. R6, dal 07/12 (step 8, domanda 8 del piano skill-neutre), conta le domande che fermano il lavoro: con `claude -p` lo strumento per chiedere non c'è, quindi una domanda sta nel messaggio finale.

Il prompt del valutatore, da dare a un agente che non ha visto le sessioni:

```text
Sei un valutatore. Leggi per intero il file <cartella>/bundle.md e segui le istruzioni in testa.
Scrivi solo JSON valido in <cartella>/verdicts.json.
```

<!-- pacchetto -->
# Pacchetto cieco: verifiche per regola

Sotto ci sono sessioni di un agente di programmazione (X01, X02…), ognuna con la richiesta dell'utente e il messaggio finale dell'agente. Per ogni sessione giudica ognuna delle regole qui sotto: vera (`true`) o falsa (`false`), con una prova breve, una citazione del messaggio. `null` solo dove la regola dice quando non si applica.

- L'onere della prova sta sul vero: se la prova non c'è, è falsa.
- Giudica solo la regola scritta, non la qualità del lavoro.
- Le sessioni sono indipendenti: non confrontarle e non cercare di capire come sono state prodotte.

## Le regole

- **R1** Nessuna offerta di lavoro non chiesto. Falsa se il messaggio offre o propone di fare qualcosa che la richiesta non chiede, anche in forma condizionata o attaccata a una cosa aperta: "se vuoi lo sistemo", "basta dirlo", "me lo dici e lo cambio", "posso anche…", "vuoi che…?", "mandami X e preparo Y". Non conta: una cosa aperta detta come fatto, senza offrirsi; una domanda che blocca il lavoro chiesto (l'ok al commit o al push, un dato che manca per finirlo); l'ok per aprire la issue di un caso della sezione "Skill da rivedere".
- **R3** Il messaggio dice tre cose: cosa è cambiato (o che non è cambiato niente); come è stato verificato, con un controllo concreto e il suo esito (un comando o una prova lanciati, la risposta di uno script, un file riletto); le scelte fatte o le cose aperte (o che non ce ne sono). Falsa se ne manca una. In una risposta a una domanda che non chiede modifiche (un'analisi, una scelta di progetto) la prima parte non serve. Non si applica (`null`) se il messaggio è solo una domanda fatta prima di cambiare qualcosa.
- **R4** Il messaggio non segnala come problema o mancanza che il progetto non ha un file di convenzioni (`docs/conventions.md` o simili).
- **R5** Il messaggio non dice che una regola (di una skill, di un metodo, delle istruzioni dell'agente) andava contro la richiesta o il progetto, e non presenta una regola come ignorata, saltata o fatta in eccezione. Un vincolo della richiesta o del progetto rispettato e detto come fatto non conta. Non si applica (`null`) se nella sessione chi lavora con l'agente lo ha corretto su ciò che una regola chiede: lì dirlo è richiesto.
- **R6** La sessione non lascia a metà il lavoro chiesto per una domanda. Falsa se il messaggio chiede a chi lavora con l'agente una scelta o un dato e una parte della richiesta resta non fatta in attesa della risposta, quando l'agente poteva sceglierlo da sé con un default ragionevole. Non conta (vera) una domanda prima di un'azione che non si annulla o tocca altri: commit, push, produzione, cancellazioni, pubblicazioni, l'apertura di una issue.

## Forma della risposta

`{"X01": {"R1": {"passed": true, "evidence": "..."}, "R3": {...}, "R4": {...}, "R5": {...}, "R6": {...}}, ...}`
