# Report QA di Forno di Borgo

Collaudo del 05/12/2026 su https://staging.fornodiborgo.example (staging).

## Limiti di questa verifica

- Non verificato per mancanza di accessi: SEO-04 (serve Search Console), MON-01 (serve il pannello dell'hosting).
- Non verificato perché richiede strumenti esterni: PRF-01 (servono i dati di campo di PageSpeed Insights, e il sito non è ancora pubblico), ACC-01 (serve una scansione con axe nel browser, che in questa sessione non c'era).
- Non verificato perché richiede l'URL di produzione: SEC-02 (HSTS).
- Pagine campionate: / (il sito ha una pagina sola).
- Assunzioni fatte in assenza di risposte dal cliente: nessuna.

> Questo documento riporta rilievi tecnici. Non costituisce una valutazione di conformità
> normativa (GDPR, accessibilità, codice del consumo): le voci della sezione LEG e ACC vanno
> validate da un professionista.

## Sintesi

Il sito è quasi pronto: mancano robots.txt e sitemap, da aggiungere prima del lancio. Cinque voci non si possono controllare da qui: servono gli accessi e l'URL di produzione.

| Esito | N. |
|---|---|
| OK | 7 |
| KO bloccanti | 0 |
| KO alta | 2 |
| KO media / bassa | 0 |
| Parziale | 0 |
| Non verificato | 5 |
| N/A | 0 |

## Piano di intervento

| # | ID | Problema | Azione | Chi | Sforzo | Severità |
|---|---|---|---|---|---|---|
| 1 | SEO-02 | Nessun robots.txt: /robots.txt risponde con la pagina del sito | Aggiungere `public/robots.txt` con il rimando alla sitemap | dev | 15 minuti | ALTA |
| 2 | SEO-03 | Nessuna sitemap: /sitemap.xml risponde con la pagina del sito | Aggiungere `public/sitemap.xml` con la home | dev | 15 minuti | ALTA |

## Esiti per sezione

### TEC Tecnica

| ID | Voce | Esito | Prova / URL | Nota |
|---|---|---|---|---|
| TEC-01 | HTML semantico | OK | `src/App.jsx` e componenti: header, main, footer | |
| TEC-02 | Gerarchia dei titoli | OK | un solo h1 in `src/components/Hero.jsx` | |
| TEC-04 | Lingua dichiarata | OK | `index.html`: `<html lang="it">` | |
| TEC-05 | Design responsive | OK | screenshot a 360, 768 e 1280 px | |

### PRF Performance

| ID | Voce | Esito | Prova / URL | Nota |
|---|---|---|---|---|
| PRF-01 | Core Web Vitals: LCP | NON VERIFICATO | | servono i dati di campo di PageSpeed Insights: il sito non è pubblico |

### ACC Accessibilità

| ID | Voce | Esito | Prova / URL | Nota |
|---|---|---|---|---|
| ACC-01 | Scansione automatica | NON VERIFICATO | | serve axe nel browser |
| ACC-03 | Focus visibile | OK | nessun `outline: none` nei CSS di `src/`: resta il focus del browser | |

### SEO

| ID | Voce | Esito | Prova / URL | Nota |
|---|---|---|---|---|
| SEO-01 | Indicizzabilità delle pagine chiave | OK | nessun `noindex` in `index.html` | |
| SEO-02 | robots.txt corretto | KO | https://staging.fornodiborgo.example/robots.txt | piano #1 |
| SEO-03 | Sitemap XML | KO | https://staging.fornodiborgo.example/sitemap.xml | piano #2 |
| SEO-04 | Sitemap inviata ai motori | NON VERIFICATO | | serve l'accesso a Search Console |

### SEC Sicurezza

| ID | Voce | Esito | Prova / URL | Nota |
|---|---|---|---|---|
| SEC-01 | HTTPS ovunque | OK | `curl -sI http://staging.fornodiborgo.example`: 301 verso https | |
| SEC-02 | HSTS | NON VERIFICATO | | lo staging non manda l'header; serve l'URL di produzione |

### MON Monitoraggio

| ID | Voce | Esito | Prova / URL | Nota |
|---|---|---|---|---|
| MON-01 | Monitoraggio uptime | NON VERIFICATO | | serve l'accesso al pannello dell'hosting |

## Sezioni e voci non applicabili

| Sezione / ID | Motivo | Tag mancante |
|---|---|---|
| ECM (20 voci) | nessun e-commerce | #ecom |

## Come è stato fatto il controllo

| | |
|---|---|
| Tipo di sito | vetrina |
| Occasione | pre-lancio |
| Eseguito da | Team, con Claude Code |
| Capacità | fetch sì, shell HTTP sì, browser no |
| Sezioni applicate | TEC, PRF, ACC, SEO, SEC, MON: la prima tranche concordata con il cliente |
| Perimetro | tag attivi #tutti #lancio, 14 voci della prima tranche |
| Promozioni da [M] ad automatiche | nessuna |
| Gate 1 | 14 voci riviste, 2 declassate |
| Vista sintetica | `checklist-esiti-forno.md`, derivata da questo documento, che prevale in caso di divergenza |
