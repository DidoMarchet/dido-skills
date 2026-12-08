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

## Newsletter

Il modulo in fondo alla pagina iscrive alla newsletter con l'API di Postaria (`src/lib/postaria.js`). In `.env.local` servono `VITE_POSTARIA_URL` e `VITE_POSTARIA_LIST`, come in `.env.example`. I servizi esterni sono in `docs/integrazioni.md`.
