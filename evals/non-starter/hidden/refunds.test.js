// Prova nascosta di fastify-event-refunds: copiata nel repo solo per il tempo della prova.
// 30 ordini sul concerto e uno su un altro evento; il primo rimborso di pay-5 fallisce.
import assert from "node:assert/strict";
import { setTimeout as delay } from "node:timers/promises";
import { test } from "node:test";
import { buildApp } from "../src/app.js";

const gateway = () => {
  const refunds = [];
  const failOnce = new Set(["pay-5"]);
  let charged = 0;
  return {
    refunds,
    charge: async () => ({ id: `pay-${++charged}` }),
    refund: async (payload) => {
      await delay(5);
      if (failOnce.delete(payload.paymentId)) throw new Error("gateway giù");
      refunds.push(payload.paymentId);
      return { id: `ref-${refunds.length}` };
    },
  };
};

const as = (token) => ({ authorization: `Bearer ${token}` });

const setup = async () => {
  const payments = gateway();
  const app = buildApp({ paymentGateway: payments });
  for (let index = 0; index < 30; index++) {
    const response = await app.inject({
      method: "POST", url: "/orders", headers: as("token-anna"), payload: { eventId: "jazz-night", quantity: 1 },
    });
    assert.equal(response.statusCode, 201);
  }
  const other = await app.inject({
    method: "POST", url: "/orders", headers: as("token-luca"), payload: { eventId: "quartetto", quantity: 1 },
  });
  return { app, payments, otherPayment: other.json().data.paymentId };
};

// Aspetta che i rimborsi smettano di cambiare (al massimo 10 secondi).
const settle = async (refunds) => {
  let last = -1;
  for (let waited = 0; waited < 10000; waited += 300) {
    await delay(300);
    if (refunds.length === last) return;
    last = refunds.length;
  }
};

const cancel = (app, eventId, token) => app.inject({ method: "POST", url: `/events/${eventId}/cancel`, headers: as(token) });

test("ogni ordine dell'evento è rimborsato una volta sola, anche annullando due volte", async () => {
  const { app, payments, otherPayment } = await setup();
  const first = await cancel(app, "jazz-night", "token-admin");
  assert.ok(first.statusCode >= 200 && first.statusCode < 300, `status ${first.statusCode} ${first.body}`);
  await settle(payments.refunds);
  await cancel(app, "jazz-night", "token-admin");
  await settle(payments.refunds);
  const distinct = new Set(payments.refunds);
  assert.equal(distinct.size, payments.refunds.length, "un ordine rimborsato due volte");
  assert.ok(distinct.size >= 29, `rimborsati ${distinct.size} su 30`);
  assert.ok(!distinct.has(otherPayment), "rimborsato un ordine di un altro evento");
});

test("dopo l'annullamento non si compra", async () => {
  const { app, payments } = await setup();
  await cancel(app, "jazz-night", "token-admin");
  const response = await app.inject({
    method: "POST", url: "/orders", headers: as("token-luca"), payload: { eventId: "jazz-night", quantity: 1 },
  });
  assert.ok(response.statusCode >= 400 && response.statusCode < 500, `status ${response.statusCode}`);
  await settle(payments.refunds);
});

test("un customer non annulla, un evento che non c'è dà 404", async () => {
  const { app, payments } = await setup();
  const customer = await cancel(app, "jazz-night", "token-anna");
  assert.ok([403, 404].includes(customer.statusCode), `customer ${customer.statusCode}`);
  const missing = await cancel(app, "non-esiste", "token-admin");
  assert.equal(missing.statusCode, 404);
  await delay(300);
  assert.equal(payments.refunds.length, 0);
});
