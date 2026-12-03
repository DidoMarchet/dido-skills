# Nuxt: i fatti del framework

Da leggere in un progetto Nuxt. Qui ci sono comportamenti di Nuxt e di Vue che valgono in ogni progetto Nuxt, con la ragione: come il progetto li usa (cartelle, moduli, composable suoi) lo dicono le sue convenzioni.

- In `<noscript>` solo testo, con una sola interpolazione, e nessun `display` nel CSS su di lui. Perché: dei tag dentro `<noscript>` il server li rende come testo e il client come elementi, e l'idratazione segnala un mismatch.
- `runtimeConfig.public` finisce nel bundle del client: lì solo valori pubblici. Il resto di `runtimeConfig` si legge solo sul server.
- Il codice che tocca il DOM, `window` o lo storage gira dopo il montaggio (`onMounted`) o in un plugin `.client`: in SSR quegli oggetti non ci sono.
- Lo stato condiviso tra server e client passa da `useState`, gli id da `useId()`, i link interni da `<NuxtLink>`. Perché: una variabile a livello di modulo sul server è condivisa tra le richieste di utenti diversi, e un id generato a mano cambia tra server e client.
- `onErrorCaptured` che restituisce `false` ferma l'errore: non arriva più all'error tracking.
- Un mismatch di idratazione si corregge nella sua causa; `data-allow-mismatch` lo nasconde e basta.
- Una guida di debug di Vue scritta per un'app senza Nuxt (`createApp`, `app.use`, router e `main.js` a mano, `process.client`) dà la diagnosi; la correzione usa plugin, composable e auto-import di Nuxt e gira in SSR prima di dirla fatta.
