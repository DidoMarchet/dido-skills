# Sezione "Novità dal forno"

Approvata dal cliente il 02/12/2026. I valori sono quelli del file di design; i token che li hanno stanno in `src/styles/tokens.css`.

- **Posizione**: dopo "I nostri prodotti", prima del footer. Ancora `#news`.
- **Contenuto**: le ultime tre news del CMS (`src/cms.js`). Senza news, o se il CMS non risponde, la sezione non c'è.
- **Fondo**: `--color-white`; il contenuto è largo al massimo 680px, centrato.
- **Spazi**: padding verticale 28px su mobile, 56px da 900px in su; padding laterale 18px; 28px tra una news e l'altra.
- **Titolo della sezione**: "Novità dal forno", 22px, colore `--color-ink`.
- **Ogni news**: il titolo (17px, grassetto), la data sotto ("3 dicembre", 15px, `--color-crust`), poi il testo come lo scrivono nell'editor del CMS: paragrafi, grassetti, corsivi, link, elenchi, a volte un video o un post incorporato. Testo 17px; i link `--color-crust`, sottolineati.
