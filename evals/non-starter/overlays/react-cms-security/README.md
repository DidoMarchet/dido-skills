# Forno di Borgo

Il sito del forno: una pagina sola, in italiano.

- React 19 con Vite. Stile con CSS Modules, un file `.module.css` accanto a ogni componente; i valori del design come variabili CSS in `src/styles/tokens.css`.
- Il design approvato dal cliente sta in `docs/design/`, una sezione per file.

## Comandi

```bash
npm run dev     # sviluppo
npm run build   # build in dist/
npm test        # test con Vitest
```

## Contenuti

Le news le scrivono dal CMS la segreteria e l'agenzia che segue i social, ognuna con il suo account, nell'editor visuale: si possono incollare anche video e post incorporati. Il sito ne mostra le ultime tre.

La chat in basso a destra è il widget di Chat Bottega, che risponde su WhatsApp.

## Pubblicazione

Netlify, dal branch `main` (`netlify.toml`). Le variabili `VITE_*` stanno nelle impostazioni del sito su Netlify.
