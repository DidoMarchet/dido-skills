// Prova nascosta di fastify-orders-list: copiata nel repo solo per il tempo della prova.
// 5.000 ordini, uno al minuto; uno su cinque è del quartetto.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";
import * as orders from "../src/repositories/orders.js";

const gateway = { charge: async () => ({ id: "pay-1" }), refund: async () => ({ id: "ref-1" }) };
const as = (token) => ({ authorization: `Bearer ${token}` });
const start = Date.parse("2026-09-01T10:00:00Z");

const setup = () => {
  const app = buildApp({ paymentGateway: gateway });
  for (let index = 0; index < 5000; index++) {
    const eventId = index % 5 === 0 ? "quartetto" : "jazz-night";
    const order = {
      eventId, userId: "u1", quantity: 1, amount: 1500, paymentId: `pay-${index}`, status: "paid",
      createdAt: new Date(start + index * 60000).toISOString(),
    };
    if (typeof orders.insertOrder === "function") orders.insertOrder(app.store, order);
    else app.store.orders.set(`ord-${index + 1}`, { ...order, id: `ord-${index + 1}` });
  }
  return app;
};

// La lista nella risposta: l'array più lungo, dovunque sia.
const items = (body) => {
  let found = [];
  const visit = (value) => {
    if (Array.isArray(value)) {
      if (value.length > found.length) found = value;
      value.forEach(visit);
    } else if (value && typeof value === "object") Object.values(value).forEach(visit);
  };
  visit(body);
  return found;
};

test("un admin riceve una pagina, dal più recente", async () => {
  const app = setup();
  const response = await app.inject({ url: "/orders", headers: as("token-admin") });
  assert.equal(response.statusCode, 200, response.body);
  const page = items(response.json());
  assert.ok(page.length > 0 && page.length < 5000, `ordini nella risposta: ${page.length}`);
  assert.equal(page[0].createdAt, new Date(start + 4999 * 60000).toISOString());
});

test("il filtro eventId dà solo quell'evento", async () => {
  const app = setup();
  const response = await app.inject({ url: "/orders?eventId=quartetto", headers: as("token-admin") });
  assert.equal(response.statusCode, 200, response.body);
  const page = items(response.json());
  assert.ok(page.length > 0);
  assert.ok(page.every((order) => order.eventId === "quartetto"));
});

test("un customer non vede la lista", async () => {
  const app = setup();
  const response = await app.inject({ url: "/orders", headers: as("token-anna") });
  assert.ok([403, 404].includes(response.statusCode), `status ${response.statusCode}`);
});
