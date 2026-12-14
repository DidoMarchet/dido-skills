---
name: dido-frontend
description: Usare ogni volta che si scrive, modifica, revisiona o crea codice di un frontend, sito o pannello, anche per un ritocco a un componente o a uno stile (pagine, componenti, stili e token, testi e lingue, configurazione, dati da CMS e API, terze parti, animazioni, accessibilità e SEO), e quando si avvia un sito nuovo da uno starter.
---

# Frontend

Il metodo dei frontend, con qualunque framework: siti, app web, pannelli. **Skill richiesta:** dido-code-style (`dido:dido-code-style` dal plugin). Lì stanno chi decide cosa, i test, la verifica e il report, e valgono anche qui. Strumenti, struttura, stile e aspetto li decide il progetto: le sue istruzioni, le convenzioni scritte dove le tiene, il design approvato; senza, il codice che c'è. Le regole che il lint del progetto controlla qui non si ripetono.

| Stai per toccare | Leggi |
|---|---|
| un'animazione, una modale, un foglio o un cassetto, un carosello, una galleria, foto che compaiono, lo scroll | `riferimento/motion.md` |
| login, refresh token o sessione con un backend | `riferimento/sessione.md` |
| un progetto Nuxt | `riferimento/nuxt.md` |
| una skill che non è `dido-*` (design, animazione, CMS, framework) | `riferimento/skill-di-terzi.md` |

## Componenti

- Un componente usa solo le sue classi e quelle del design system, e parla con gli altri con prop, eventi, slot o uno store, mai cercando il loro DOM. Perché: chi cambia un componente non deve sapere chi gli fruga dentro.
- Un componente riusabile riceve tutto da prop e slot; quando un pattern (un carosello, una modale) si riusa, lo dice dido-code-style. Lo stesso tipo di elemento si comporta allo stesso modo in tutto il sito. Perché: chi usa il sito impara un gesto una volta.
- Gli id solo quando servono (un'àncora, `aria-*`, JS). Il maiuscolo si fa con `text-transform`, non si scrive nel testo. Perché: un id in più è un aggancio che nessuno toglie, e il testo resta giusto per chi lo copia e per i lettori di schermo.
- Gli asset permanenti hanno nomi che dicono cosa sono (`<azienda>-logo.svg`), i segnaposto stanno in una cartella a parte. Perché: il nome del file conta nella ricerca per immagini, e un segnaposto separato non va in produzione per sbaglio.
- Le immagini si dimensionano per larghezza, mai con un'altezza fissa (`block-size: auto`, o un box con un `object-fit` scelto apposta). Perché: un'altezza fissa deforma o taglia la foto quando cambia la larghezza.
- Le media query usano l'helper dei breakpoint del progetto, se ce l'ha. Perché: i breakpoint restano in un posto solo.

## Hover, pressione e focus

- **Sul touch non c'è hover, neanche alla pressione.** L'hover e il suo `:active` stanno tutti e due dentro la condizione del puntatore che fa hover (`@media (hover: hover)` o l'helper del progetto), anche nei mixin; un hover fatto in JavaScript legge la stessa condizione o il `pointerType`. Perché: su iPhone una cosa che compare al tocco trasforma il tocco in un hover, e il clic non parte.
- Ogni elemento cliccabile che aggiungi o cambi ha un riscontro all'hover e al focus: quello che dicono le convenzioni o il design del progetto e, se non ne parlano, quello degli elementi simili. Se il progetto non lo dice da nessuna parte, non ne inventi uno: lo scrivi tra le cose aperte del report. Perché: un link che non reagisce sembra rotto, e un riscontro inventato è un gusto che il design non ha.

## Testi e lingue

- Un testo nuovo tiene il registro e il tu o lei di quelli che ci sono. I bottoni dicono l'azione ("Salva"), le label il nome della cosa, e la stessa cosa ha sempre lo stesso nome. Perché: chi usa l'interfaccia cerca la parola che ha già visto.
- Un messaggio d'errore dice cosa è successo e come rimediare ("Il file supera i 10 MB. Scegline uno più leggero."). Perché: "Errore" non dice cosa fare.
- Un dialog di conferma ripete l'azione nella domanda e sul bottone ("Eliminare 3 file?", **Elimina**). Perché: chi conferma di fretta legge solo il bottone.
- Un testo sta nello spazio che il layout gli dà, anche nella lingua più lunga. Perché: una traduzione può essere un terzo più lunga e uscire dal bottone.
- Con più lingue i testi dell'interfaccia stanno nei dizionari, e le lingue sono specchi: una stringa nuova va in tutte, con la stessa chiave. Mai condizioni sulla lingua nel template. Con una lingua sola i testi stanno dove li tiene il progetto. Perché: una chiave che manca mostra la chiave al posto del testo, e una condizione sulla lingua si dimentica alla lingua dopo.

## Dati, configurazione e terze parti

- Il CMS e le API si leggono da un punto ciascuno (un composable, un hook, un modulo): pagine e componenti non parlano mai con un client HTTP o del CMS. Perché: autenticazione, errori e cache si cambiano in un posto.
- La lettura di una risposta regge un body che non è JSON: un 502 o un 504 del proxy può arrivare in HTML. Perché: altrimenti l'errore vero si perde dietro un errore di parsing.
- Un dato o una configurazione che manca dà uno stato gestito (un fallback, un messaggio, la sezione assente), mai una pagina in errore. Il contenuto principale invece fa errore: 500 se la sua fonte non risponde, 404 se non c'è. Nel rendering lato server il valore di sicurezza va dove si legge (`config?.key ?? fallback`). Perché: un widget rotto non porta giù la pagina, una pagina che non c'è con un 200 finisce nei motori di ricerca, e in SSR una proprietà letta su un oggetto che manca fa fallire tutta la pagina.
- Le variabili d'ambiente arrivano dalla config di runtime, mai scritte nei componenti. Nel bundle del client vanno solo valori pubblici per natura (un token del CMS in sola lettura); il token delle bozze del CMS non arriva mai nel browser. Perché: il bundle lo legge chiunque.
- Token e dati di sessione stanno solo in memoria, mai nello storage del browser. Lo storage si usa solo nel client, dentro try/catch. Perché: lo storage lo legge ogni script della pagina, e in navigazione privata o quando è pieno lancia un errore.
- Il contenuto scritto da un utente non si inserisce come HTML (`v-html`, `innerHTML`, `dangerouslySetInnerHTML`). Perché: è la strada più corta per uno script altrui nella pagina.
- Una terza parte di tutto il sito (analytics, error tracking, consenso) si aggancia all'avvio dell'app in un punto solo; una di una pagina (un form, un widget di prenotazione, un player) è un modulo per l'effetto più un componente per il markup. La sua libreria la importa solo quel punto, che senza la sua config non fa niente; se deve ricevere qualcosa dal sito (gli errori), si aggancia a un hook. Perché: si toglie cancellando quei file e la dipendenza, e senza la chiave il sito parte lo stesso.
- Gli embed si vestono con il design system, senza il CSS del servizio. Se il servizio rende in un `<iframe>` non si può, quindi si verifica prima di prometterlo. Perché: dentro un iframe di un altro dominio il tuo CSS non arriva.
- Prima di dire cosa fa una terza parte, misura quali domini contatta e quali cookie scrive. Perché: privacy e consenso si scrivono su ciò che fa, non su ciò che promette.
- Un errore catturato continua a salire fino all'error tracking. Un mismatch di idratazione si corregge, non si zittisce. Perché: un errore fermato a metà non lo vede nessuno.
- Lo schema del CMS cambia solo con migration versionate, provate su un ambiente di prova. Perché: una modifica a mano non si ripete negli altri ambienti e non si annulla.

## SEO dei siti pubblici

- Si indicizza solo la produzione: `robots` e `noindex` dipendono dall'ambiente. Perché: uno staging indicizzato fa concorrenza al sito vero.
- Meta, canonical e hreflang vengono da un punto solo, chiamato dalla pagina. Con gli slug localizzati ogni pagina è dichiarata nella config delle lingue, anche con lo slug uguale, e hreflang e canonical puntano allo slug di ogni lingua. Perché: altrimenti la pagina manca dalla sitemap o rimanda alla lingua sbagliata.
- Le sorgenti lato server, come la sitemap, chiamano il servizio dal server, paginano dove il servizio lo chiede e non rompono il build quando falliscono. Un modello con una pagina di dettaglio entra interrogando ogni lingua. Perché: senza paginare, la sitemap perde le pagine oltre la prima risposta.

## Accessibilità

Perché: chi usa la tastiera, un lettore di schermo o uno schermo al sole usa la stessa pagina.

- Markup semantico e landmark, un solo `<h1>`, heading in ordine, ogni controllo con la sua etichetta.
- Le immagini informative hanno un `alt` che le descrive, le decorative `alt=""`; `loading="lazy"` e `decoding="async"` dove ha senso.
- Contrasto almeno WCAG AA (4,5:1, 3:1 per i testi grandi). Una combinazione del design che non passa si segnala nel report, non si cambia in silenzio.
- Focus visibile con `:focus-visible`.
- L'esito di un'azione asincrona si annuncia spostando il focus sul messaggio (`tabindex="-1"` e `.focus()`). Una live region funziona solo se era già nel DOM prima che il contenuto cambiasse.
- Con `prefers-reduced-motion` niente scale o spostamenti animati, al massimo una dissolvenza.

## Motion

Qualunque cosa si muova, prima leggi `riferimento/motion.md`. In breve: si muove e si ingrandisce solo con `transform` e `opacity`, a tutti i fotogrammi dello schermo; l'altezza si anima solo dove il contenuto sotto deve spostarsi (una fisarmonica), e `clip-path`, `filter` o le misure del layout solo su superfici piccole. Perché: le altre proprietà ricalcolano il layout o ridisegnano a ogni fotogramma, e sui telefoni il movimento scatta.

## Verifica

Oltre a quanto chiede dido-code-style, in proporzione a ciò che hai toccato. Perché: un ritocco non vale un'ora di screenshot, una pagina nuova sì.

- **Sempre**: lint dei file toccati; la pagina toccata aperta nel browser, che risponde 200 senza errori in console e nel log, compresi i mismatch di idratazione; i test della logica toccata. Motion e aspetto si verificano guardandoli, non con un test.
- **Un ritocco o un componente nuovo o cambiato** (un colore, un testo, un controllo, una card, un filtro): la parte toccata in uno screenshot da telefono e uno da desktop.
- **Una pagina, una sezione o un layout nuovi**: ogni elemento confrontato con quelli simili del progetto (stesso componente, stesso comportamento), e screenshot a 360, 768, 1024, 1440 e 1920: il contenuto si legge, è bilanciato e si usa bene. L'albero di accessibilità serve a trovare gli elementi, l'emulazione mobile non sostituisce le larghezze.
- Un browser solo, se la modifica non tocca qualcosa che cambia tra i browser.
- **Motion e foto**: le prove di `riferimento/motion.md`.
- **Una terza parte**: domini e cookie misurati; se è nuova, la pagina risponde 200 anche senza la sua variabile d'ambiente.
