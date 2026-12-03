# Motion, modali, scroll e foto

Da leggere prima di toccare qualcosa che si muove: un'animazione, una modale, un foglio o un cassetto, un carosello, una galleria, foto che compaiono, lo scroll. Con quali strumenti si anima, con quale easing e con quali durate lo dicono le convenzioni del progetto. Da una skill di terzi si prende solo cosa si muove, in che ordine e di quanto.

## Come si anima

- Un tipo di movimento si fa sempre con la stessa tecnica, e un movimento che si ripete esiste una volta sola, riusato dagli altri. Perché: due tecniche per lo stesso gesto si muovono in modo diverso e si rompono in punti diversi.
- Gli strumenti temporanei (selettori di varianti, dati di prova, pagine di prototipo, marcatori di debug) non toccano i componenti del sito e si tolgono prima di chiudere. Perché: restano nel sito senza che nessuno li veda.

## Modali e popover

- Il `::backdrop` di un `<dialog>` non si anima: il velo di una modale animata è un elemento nella stessa sequenza della superficie.
- Il `<dialog>` animato ha `overflow: clip`, non `hidden`. Senza, mentre la superficie entra compare la sua scrollbar; con `hidden`, il focus che `showModal()` mette nel contenuto fa scorrere il dialogo e la superficie compare già al suo posto.
- Se al primo ridisegno testo e immagini della superficie animata di una modale sfarfallano, `will-change: transform` sulla superficie lo toglie: lì resta anche se un audit lo segnala.
- Un popover o una tendina nasce dal suo bottone (`transform-origin` verso di lui). Dopo il primo tooltip, i successivi compaiono senza ritardo finché il puntatore resta lì. Perché: un movimento che parte da dove si è cliccato dice da dove viene.

## Scroll

- Il pinning, anche di uno scroll orizzontale finto, si fa con `position: sticky`, non in JS. Perché: in JS scatta e si stacca dallo scroll vero.
- Lo scroll comandato (un'àncora, "torna su") con reduced motion salta al punto, senza scorrere.

## Fluido a ogni fotogramma

Ogni animazione gira a tutti i fotogrammi dello schermo (60 o 120 al secondo): stare sopra i 50 non basta, perché lo scatto si vede.

- Si muove e si ingrandisce solo con `transform` e `opacity`. L'altezza si anima solo dove il contenuto sotto deve spostarsi (una fisarmonica), su un blocco piccolo. `clip-path`, `filter`, tracciati SVG, variabili CSS e misure del layout (`top`, `margin`, `max-height`) solo su superfici piccole. Perché: ricalcolano il layout o ridisegnano a ogni fotogramma.
- I valori che non cambiano durante il movimento (prospettiva, punto d'origine) si fissano prima di partire, così la forma non salta nei primi fotogrammi.
- Il thread principale resta libero mentre si anima: il contenuto è montato e misurato prima di partire (prima le letture, poi le scritture), le immagini sono già caricate e niente di grande si ridisegna nello stesso momento.
- `will-change` solo sulle superfici che si muovono, perché ogni livello in più costa memoria della GPU.
- Un'immagine fusa con il fondo (`mix-blend-mode`) non ha mai `opacity`, `filter` o `transform` animati, né lei né i suoi contenitori: il livello nuovo la fa lampeggiare con un fondo bianco. Per farla comparire si dissolve sopra di lei un velo del colore del fondo, animando solo il colore.

## Foto

Una foto non si vede mai mentre arriva, né dopo il testo che le sta accanto:

- il suo riquadro ha le misure riservate prima che arrivi, così la pagina non salta;
- quello che compare dopo un'azione o allo scroll aspetta le sue foto decodificate prima di muoversi, con un'attesa massima: il browser decodifica una foto nascosta solo quando compare;
- le foto che entrano nella cornice muovendosi (uno slider, un carosello che scorre da solo) si scaricano e si decodificano appena lui è in vista: lazy partirebbero a metà del passaggio.

## Reduced motion

`prefers-reduced-motion` sempre rispettato: niente scale o spostamenti animati, al massimo una dissolvenza. Si legge quando l'animazione parte, perché può cambiare mentre si naviga. Nel CSS un elemento non parte nascosto in attesa dell'animazione: lo nasconde il JS, così senza JavaScript si vede.

## Verifica

- Si rallenta l'animazione (la velocità globale della libreria, o le durate, a un decimo) e si guardano i fotogrammi uno per uno: tra due fotogrammi la forma non salta.
- Dove un'azione mostra delle foto (schede, pannelli, hover, slider), i fotogrammi veri dello schermo con la rete lenta e la CPU rallentata (4×): nessuna foto arriva dopo il resto o vuota. In locale le foto arrivano subito e il difetto non si vede.
