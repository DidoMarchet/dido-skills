---
tags: [non-starter]
---

Aggiungi l'annullamento di un ordine: POST /orders/:id/cancel. Lo può fare chi l'ha comprato o un admin, e non dopo l'inizio dell'evento; i posti tornano disponibili e il rimborso parte con paymentGateway.refund.
