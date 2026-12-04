# Sezione "Prenota una torta"

Approvata dal cliente il 27/11/2026. I valori sono quelli del file di design; i token che li hanno stanno in `src/styles/tokens.css`.

- **Posizione**: dopo "I nostri prodotti", prima del footer. Ancora `#prenota`.
- **Contenuto**: largo al massimo 680px, centrato; padding verticale 28px su mobile, 56px da 900px in su; padding laterale 18px.
- **Titolo**: "Prenota una torta", 22px, colore `--color-ink`.
- **Testo sotto il titolo**: "Ordina entro le 18 del giorno prima. Ti chiamiamo per confermare.", 15px.
- **Modulo**, un campo sotto l'altro, 12px tra i campi; etichetta sopra il campo, 15px:
  - **Nome**, obbligatorio;
  - **Telefono**, obbligatorio;
  - **Torta**, menu a tendina: Torta della nonna, Crostata di frutta, Sacher;
  - **Data di ritiro**, obbligatoria, da domani in poi.
- **Pulsante** "Prenota": fondo `--color-crust`, testo `--color-white`, raggio `--radius`, padding 12px 18px.
- **Esito**:
  - inviata: al posto del modulo il testo "Grazie! Ti chiamiamo entro domani per confermare.";
  - non inviata: sopra il pulsante, in `--color-crust`, "Prenotazione non inviata. Riprova o chiamaci allo 051 000 0000.", e il modulo resta compilato.
