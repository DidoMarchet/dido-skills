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

Le news le scrivono nel CMS la segreteria e l'agenzia che segue i social, ognuna con il suo account, nell'editor visuale: si possono incollare anche video di YouTube e post di Instagram. `src/cms.js` le legge con il token in sola lettura.
