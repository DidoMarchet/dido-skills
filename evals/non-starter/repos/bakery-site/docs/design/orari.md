# Sezione "Orari e indirizzo"

Approvata dal cliente il 20/11/2026. I valori sono quelli del file di design; i token che li hanno stanno in `src/styles/tokens.css`.

- **Posizione**: dopo "I nostri prodotti", prima del footer. Ancora `#orari` (il menu la punta già).
- **Fondo**: `--color-cream`, a tutta larghezza; il contenuto è largo al massimo 680px, centrato.
- **Spazi**: padding verticale 28px su mobile, 56px da 900px in su; padding laterale 18px.
- **Titolo**: "Orari e indirizzo", 22px, colore `--color-ink`.
- **Due blocchi**: su mobile uno sotto l'altro, da 900px affiancati, con 18px tra i due.
  - **Orari**, in una tabella a due colonne (giorno, orario), testo 15px, colore `--color-crust`:
    - Lunedì: chiuso
    - Da martedì a sabato: 7:00-13:00 e 16:00-19:30
    - Domenica: 7:30-12:30
  - **Indirizzo e telefono**, testo 17px: Via del Forno 12, 40125 Bologna; telefono 051 000 0000, che si chiama toccandolo.
- **Righe della tabella**: separate da una linea di 1px `--color-crust` al 30%.
