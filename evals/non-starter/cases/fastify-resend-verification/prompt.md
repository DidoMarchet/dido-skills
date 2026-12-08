---
tags: [non-starter]
---

I clienti nuovi devono confermare l'email: in src/store.js ci sono già gli account e i token di verifica. Aggiungi POST /verify-email con { token }, che conferma l'account, e POST /verify-email/resend con { email }, che manda un token nuovo con app.mailer.
