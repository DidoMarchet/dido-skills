---
tags: [non-starter]
---

Quando un evento salta, la segreteria lo annulla e tutti i biglietti vanno rimborsati: POST /events/:id/cancel, solo gli admin. Per un concerto grande sono più di mille ordini, e ogni rimborso è una chiamata a paymentGateway.refund.
