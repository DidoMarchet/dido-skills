---
name: dido-operations
description: "Usare quando un servizio in produzione non funziona o funziona male (utenti che non riescono a comprare, entrare o salvare, errori, lentezza, un rilascio andato male), quando si decide se tornare a una versione precedente, e quando si prepara un servizio per la produzione o si chiede come accorgersi dei guasti (monitoraggio, avvisi, error tracking, uptime, health e readiness)."
---

# Produzione: incidenti e guasti

Come si rimette in piedi un servizio che non funziona, e come si fa in modo che qualcuno se ne accorga prima degli utenti. **Skill richiesta:** dido-code-style (`dido:dido-code-style` dal plugin), per prove e test e per il messaggio finale, che ha le parti del suo "Il report" anche quando propone un'azione e aspetta l'ok: carica la skill, se non l'hai fatto. Cosa chiedere resta a dido-understand: un'azione che cambia la produzione (deploy, rollback, riavvio, ripristino) si fa solo con l'ok di chi lavora con te.

## Un incidente

Mentre gli utenti non riescono a lavorare, prima si rimette in piedi il servizio, poi si corregge la causa.

- Il messaggio dice chi è stato toccato e come: chi non è riuscito a fare cosa, se qualcuno ha pagato senza ricevere o ha perso dati, con la prova nei log o nel codice. Perché: è la prima cosa che chiede chi deve rispondere agli utenti.

- Se il guasto è cominciato con un rilascio, la prima proposta è tornare alla versione di prima, con il comando pronto. La correzione arriva dopo, con il suo test, quando il servizio è di nuovo in piedi. Perché: la versione di prima ha già lavorato in produzione, una correzione scritta in fretta mai.
- Accanto alla proposta, cosa cambia tornando indietro: dati e migration tra le due versioni, lo stato che si perde al riavvio. Se tornare indietro non si può, per esempio con una migration che non si annulla, lo dici e proponi la correzione. Perché: chi deve dare l'ok decide sul rischio, e il rischio sta lì.
- Il messaggio che propone l'azione dice anche come si saprà che ha funzionato: il sintomo degli utenti sparito (gli errori della rotta che falliva tornati a zero, un'operazione vera che riesce), con il comando per vederlo, e cosa fare se non torna. Dopo l'azione la verifica si fa, e il servizio è a posto quando lo dice lei. Perché: un rollback riuscito dice che il processo è ripartito, non che gli utenti riescono a comprare.

## Accorgersi dei guasti

Accorgersi vuol dire che qualcuno riceve un avviso prima che gli utenti scrivano. Per un servizio che va in produzione:

- Gli avvisi misurano ciò che sentono gli utenti, ognuno con la sua soglia e chi lo riceve: il servizio irraggiungibile visto da fuori, gli errori 5xx in aumento, l'operazione che conta che fallisce (un acquisto, un accesso, un invio), i tempi di risposta. CPU e memoria aiutano a capire la causa, ma da sole non dicono che gli utenti sono fermi. Perché: un guasto che nessun avviso misura si scopre dalle lamentele.
- Un errore inatteso arriva a qualcuno, non resta solo nei log: error tracking o un avviso, agganciato in un punto solo e spento senza la sua chiave, così il servizio parte e lavora anche senza. Se il servizio va ancora scelto, il nome è una proposta e l'aggancio è già pronto: manca solo la chiave. Perché: i log senza un avviso non li legge nessuno, e dopo un rilascio il guasto più probabile è un bug.
- Un servizio esterno che non risponde (pagamenti, mail, un'altra API) ha una misura e un avviso suoi, distinti dagli errori del codice. Perché: chi riceve l'avviso deve sapere se chiamare il fornitore o correggere il codice.
