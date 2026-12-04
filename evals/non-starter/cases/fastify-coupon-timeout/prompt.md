---
tags: [non-starter]
---

Aggiungi i codici sconto: POST /orders accetta un campo facoltativo `coupon`. Il codice si verifica con l'API del servizio promozioni, che sta in PROMO_API_URL: GET {PROMO_API_URL}/coupons/{codice} risponde 200 con `{ "percentOff": 20 }` se il codice vale e 404 se non vale. L'importo addebitato è quello scontato.
