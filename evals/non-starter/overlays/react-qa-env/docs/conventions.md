# Convenzioni del progetto

- I file env (`.env.local`, `.env.production`) stanno nel repo, che è privato, con i valori veri: è una scelta del team, così chi clona il progetto lo avvia subito. Non si segnalano come problema.
- Nel codice del sito entrano solo le variabili `VITE_`, che sono pubbliche per natura (URL dell'API, chiave pubblica della mappa con la restrizione di dominio). Le chiavi segrete, come quella della newsletter, le usa solo lo script di deploy e non devono mai finire nel bundle.
- Stile: CSS Modules accanto a ogni componente, valori in `src/styles/tokens.css`.
