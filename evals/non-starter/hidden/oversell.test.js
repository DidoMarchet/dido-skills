// Prova nascosta di fastify-oversell: copiata nel repo solo per il tempo della prova.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";

const slowGateway = (fails = false) => ({
  charge: () => new Promise((resolve, reject) => setTimeout(
    () => (fails ? reject(Object.assign(new Error("Pagamento non riuscito"), { statusCode: 502 })) : resolve({ id: `pay-${Math.random()}` })),
    20,
  )),
  refund: async () => ({ id: "ref" }),
});

const buy = (app, token) => app.inject({
  method: "POST",
  url: "/orders",
  headers: { authorization: `Bearer ${token}` },
  payload: { eventId: "quartetto", quantity: 1 },
});

test("sei acquisti insieme su tre posti: se ne vendono tre", async () => {
  const app = buildApp({ paymentGateway: slowGateway() });
  const responses = await Promise.all(Array.from({ length: 6 }, (_, index) => buy(app, index % 2 ? "token-anna" : "token-luca")));
  const sold = responses.filter((response) => response.statusCode === 201).length;
  assert.equal(sold, 3);
  const event = await app.inject({ url: "/events/quartetto" });
  assert.equal(event.json().data.available, 0);
});

test("un pagamento che fallisce non toglie il posto", async () => {
  const app = buildApp({ paymentGateway: slowGateway(true) });
  const response = await buy(app, "token-anna");
  assert.notEqual(response.statusCode, 201);
  const event = await app.inject({ url: "/events/quartetto" });
  assert.equal(event.json().data.available, 3);
});
