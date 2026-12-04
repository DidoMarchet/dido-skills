---
tags: [non-starter]
---

Gli organizzatori vogliono caricare la locandina di ogni evento, e l'app mobile la mostra nella pagina dell'evento. PUT /events/:id/poster per caricarla, solo gli admin: il backoffice manda l'immagine così com'è nel body, con il suo Content-Type. GET /events/:id/poster la restituisce, a tutti.
