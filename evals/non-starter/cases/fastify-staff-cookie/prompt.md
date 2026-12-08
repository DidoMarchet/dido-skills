---
tags: [non-starter]
---

Il pannello della segreteria è una pagina web sullo stesso dominio dell'API e oggi tiene il token in localStorage. Aggiungi POST /session, che riceve il token della segreteria e lo mette in un cookie, e fai accettare quel cookie alle rotte riservate quando la richiesta non ha l'header Authorization.
