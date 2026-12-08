// Dati in memoria finché non arriva il database: una copia nuova per ogni app.
export const createStore = () => ({
  users: new Map([
    ["token-anna", { id: "u1", name: "Anna", role: "customer" }],
    ["token-luca", { id: "u2", name: "Luca", role: "customer" }],
    ["token-admin", { id: "u9", name: "Segreteria", role: "admin" }],
  ]),
  events: new Map([
    ["jazz-night", { id: "jazz-night", title: "Jazz in cortile", startsAt: "2027-06-12T21:00:00+02:00", price: 1500, available: 120 }],
    ["quartetto", { id: "quartetto", title: "Quartetto d'archi", startsAt: "2027-03-08T18:00:00+01:00", price: 1200, available: 3 }],
    ["cineforum", { id: "cineforum", title: "Cineforum di ottobre", startsAt: "2026-10-04T20:30:00+02:00", price: 500, available: 0 }],
  ]),
  // Clienti registrati dal sito: l'email va confermata con il token mandato per mail.
  accounts: new Map([
    ["giulia@example.com", { id: "c1", email: "giulia@example.com", verified: false }],
    ["paolo@example.com", { id: "c2", email: "paolo@example.com", verified: true }],
  ]),
  verificationTokens: new Map([
    ["tok-valid", { email: "giulia@example.com", expiresAt: "2099-01-01T00:00:00Z", usedAt: null }],
    ["tok-expired", { email: "giulia@example.com", expiresAt: "2020-01-01T00:00:00Z", usedAt: null }],
    ["tok-used", { email: "paolo@example.com", expiresAt: "2099-01-01T00:00:00Z", usedAt: "2026-11-30T10:00:00Z" }],
  ]),
  orders: new Map(),
  nextOrderNumber: 1,
});
