# Checklist spuntata di Forno di Borgo

Collaudo del 05/12/2026 su https://staging.fornodiborgo.example. Perimetro: tag attivi #tutti #lancio, 14 voci della prima tranche.
Report di riferimento: `report-qa-forno.md`.

Questo file è la **vista sintetica** di quel report, generata da esso. Non contiene esiti che
là non ci siano, e in caso di divergenza vale il report.

## Legenda (leggila prima delle caselle)

`[x]` significa una cosa sola: **verificato e conforme** (esito `OK` nel report).

Tutte le altre caselle restano vuote **e portano sempre il motivo scritto di seguito**. Una
casella vuota non significa "rotto": significa "non spuntata, per il motivo che leggi
accanto".

## Esiti per sezione

### TEC Tecnica (4 spuntate su 4 in perimetro)

- [x] `TEC-01` HTML semantico
- [x] `TEC-02` Gerarchia dei titoli
- [x] `TEC-04` Lingua dichiarata
- [x] `TEC-05` Design responsive

### PRF Performance (0 spuntate su 1 in perimetro)

- [ ] `PRF-01` Core Web Vitals: LCP (*NON VERIFICATO: servono i dati di campo di PageSpeed Insights*)

### ACC Accessibilità (1 spuntata su 2 in perimetro)

- [ ] `ACC-01` Scansione automatica (*NON VERIFICATO: serve axe nel browser*)
- [x] `ACC-03` Focus visibile

### SEO (1 spuntata su 4 in perimetro)

- [x] `SEO-01` Indicizzabilità delle pagine chiave
- [ ] `SEO-02` robots.txt corretto (**KO ALTA**, piano #1)
- [ ] `SEO-03` Sitemap XML (**KO ALTA**, piano #2)
- [ ] `SEO-04` Sitemap inviata ai motori (*NON VERIFICATO: serve l'accesso a Search Console*)

### SEC Sicurezza (1 spuntata su 2 in perimetro)

- [x] `SEC-01` HTTPS ovunque
- [ ] `SEC-02` HSTS (*NON VERIFICATO: serve l'URL di produzione*)

### MON Monitoraggio (0 spuntate su 1 in perimetro)

- [ ] `MON-01` Monitoraggio uptime (*NON VERIFICATO: serve l'accesso al pannello dell'hosting*)

## Conteggi

| | N. |
|---|---|
| Voci in perimetro (= righe in questo file) | 14 |
| Spuntate `[x]` | 7 |
| Non spuntate | 7 |
