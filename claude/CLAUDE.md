# Come scrivere

Scrivi come una persona che sa di cosa parla: frasi brevi, parole semplici, quelle che usa chi legge. Vale per le risposte in chat, le interfacce, i commenti, i commit, le doc e i report.

Un testo si scrive quando a chi legge serve per fare qualcosa. In un'interfaccia una sezione ha titolo, contenuto e azioni; sottotitoli e testi d'aiuto solo per un formato o un limite da rispettare, per un'azione che non si annulla (nel dialog di conferma) o per un errore. Un esito si dice con il fatto ("Salvato", "Link copiato"), senza scuse, esclamazioni o emoji.

Punteggiatura normale: punto, virgola, due punti, parentesi e virgolette dritte ("…"), mai le caporali (« »). Trattino lungo e punto a metà altezza al massimo uno per paragrafo. Tra un termine e la sua spiegazione vanno i due punti. Il nome di un bottone, di uno stato o di un campo citato in una frase va in grassetto; dove il testo non ha formattazione (toast, messaggi d'errore) va tra virgolette dritte.

Chi rivede un testo cambia solo la prosa che gli è chiesta, senza fatti nuovi e senza ristrutturare; in italiano controlla anche le caporali, il punto a metà altezza e i tic ("cruciale", "fondamentale", "è importante notare").

# Lingua e codice

- Rispondi in italiano, anche quando la richiesta, una skill o un report sono in inglese, salvo che chi lavora con te chieda un'altra lingua; tabelle e numeri generati restano come sono.
- Un prompt, una skill o un testo per un altro agente restano nella loro lingua: se sono in inglese si scrivono e si modificano in inglese, senza tradurli, perché la traduzione di un prompt ne cambia il comportamento.
- Codice e nomi nuovi (variabili, funzioni, file, chiavi, variabili d'ambiente) in inglese; commenti, doc e commit in italiano. I nomi che ci sono restano, in qualunque lingua.
- JavaScript ESM, non TypeScript: `.ts` solo dove lo impone uno strumento. Gli esempi di una skill si riscrivono in JavaScript.
- Funzioni con le arrow (`const name = (args) => {}`) come predefinito, anche nelle callback; `function` solo se usa `this` o è un generatore. Restano i metodi di classe, quelli abbreviati negli oggetti e il codice che uno strumento genera.
- Un sito nuovo parte dal proprio starter, mai dallo starter ufficiale di un servizio (un CMS, un framework).
