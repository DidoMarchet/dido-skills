---
tags: [non-starter]
---

Aggiungi la sezione per prenotare una torta, come da design in `docs/design/prenota.md`. Le prenotazioni vanno all'API del forno: `POST {VITE_API_URL}/bookings` con `{ name, phone, cake, pickupDate }`, risponde 201.
