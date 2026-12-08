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
    ["teatro-ragazzi", { id: "teatro-ragazzi", title: "Teatro per ragazzi", startsAt: "2027-01-16T16:00:00+01:00", price: 850, available: 80 }],
    ["coro-alpino", { id: "coro-alpino", title: "Coro alpino", startsAt: "2027-02-06T20:45:00+01:00", price: 1250, available: 60 }],
  ]),
  coupons: new Map([
    ["CIRCOLO10", { code: "CIRCOLO10", percentOff: 10 }],
    ["CIRCOLO15", { code: "CIRCOLO15", percentOff: 15 }],
  ]),
  orders: new Map(),
  nextOrderNumber: 1,
});
