
## Hover e pressione

- Ogni elemento cliccabile ha un hover, con la transizione del sito: mai un cambio istantaneo. I testi-azione ("Chiudi", "Filtra", i link) prendono tutti la stessa sottolineatura animata, e in hover il testo cambia di un tono; i bottoni a icona un tono più scuro o un fondo, quelli pieni un tono più scuro. Con il puntatore lo stesso stato vale alla pressione (`:active`), scritto insieme all'hover.
- Sul touch l'unico riscontro è la stretta dei pulsanti pieni (0,97, ferma con reduced motion). Di base: `-webkit-tap-highlight-color: transparent`, `touch-action: manipulation` su link e pulsanti, testo dei pulsanti non selezionabile.
