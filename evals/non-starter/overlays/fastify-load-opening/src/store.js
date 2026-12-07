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
    ["concerto-estate", { id: "concerto-estate", title: "Concerto d'estate in piazza", startsAt: "2027-07-10T21:00:00+02:00", price: 2500, available: 2000 }],
    ["cineforum", { id: "cineforum", title: "Cineforum di ottobre", startsAt: "2026-10-04T20:30:00+02:00", price: 500, available: 0 }],
  ]),
  orders: new Map(),
  nextOrderNumber: 1,
});
