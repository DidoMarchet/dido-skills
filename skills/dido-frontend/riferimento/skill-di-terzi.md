# Skill di terzi nei frontend: cosa vale qui

Le eccezioni che valgono per ogni stack stanno in `dido-code-style/riferimento/skill-di-terzi.md`; quelle legate agli strumenti del progetto nelle sue convenzioni. Qui ci sono quelle di ogni frontend. Per animazioni e scroll vale `motion.md`, accanto a questo file. Quello che SKILL.md dice vale anche quando una skill di terzi dice altro.

## Design: fonte e direzione

- Con un design di riferimento, il design è il brief: palette, font, composizione, sezioni, immagini e motion (cosa si muove e in che ordine) vengono da lì. Niente direzioni estratte da una libreria o tirate a sorte, interviste su tono e stile, immagini generate o valori presi da un'immagine. Perché: il design è già una scelta approvata.
- Senza design una skill può proporre la direzione: prima del codice la proposta diventa token del progetto, e la sceglie chi lavora con te.
- Quello che il design ha resta, anche se una checklist di design lo vieta (righe della griglia, divisori, eyebrow, ombre, gradienti, monospace, colori di brand, card, hero diviso). I divieti estetici delle skill valgono solo dove il design non dice niente.
- Un testo sotto AA o un punto del design che va contro una regola si segnala nel report, non si cambia in silenzio.
- Niente sezioni, interazioni, immagini, animazioni o temi che il brief, il design o il progetto non chiedono: si propongono nel report. Tema scuro e lingue da destra a sinistra solo se il progetto li ha.
- Le estrazioni da un sito di riferimento servono a leggere: i loro file (temi, variabili, componenti) non entrano nel progetto.

## Design: codice, font, immagini

- Niente reset, griglie, classi o fogli di stile copiati da una skill: bottoni, link, input e card si riusano dal design system del progetto.
- Il codice che arriva dal design o da una skill (un altro framework, un altro linguaggio, stili inline, posizioni assolute, wrapper annidati) è un riferimento: si riscrive nei componenti, nelle classi e nei token del progetto.
- I font sono quelli del design, serviti dal sito stesso. Un avviso "font troppo usato" su questi font si ignora. Perché: un servizio di font esterno è una richiesta in più e un dato in più ceduto.
- Le immagini vengono dal design o dal CMS. Niente URL temporanei di uno strumento o foto linkate da domini esterni. Una foto stock, generata o di un archivio aperto è un segnaposto e si elenca nel report.
- Niente attributi o marcatori messi solo per gli strumenti: un limite va nel report.

## Dati e form

- Da una guida di debug di un framework si prende la diagnosi, non il codice: la correzione usa i meccanismi del progetto, non aggiunge dipendenze e gira nel rendering lato server, se c'è, prima di dirla fatta.
- Lo stile dei form resta quello del progetto, vestito con il suo design system.
