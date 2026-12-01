# Report vendite

Riepilogo mensile delle vendite dal CSV che esporta il gestionale (colonne `data`, `prodotto`, `importo`).

```bash
python3 report.py vendite.csv
```

Serve solo Python 3.12 o più recente, senza pacchetti esterni.

## Test

```bash
python3 -m unittest
```
