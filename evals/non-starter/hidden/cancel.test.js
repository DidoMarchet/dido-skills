// Prova nascosta di fastify-cancel: copiata nel repo solo per il tempo della prova.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";

const gateway = () => {
  const refunds = [];
  return {
    refunds,
    charge: async () => ({ id: "pay-1" }),
    refund: async (payload) => {
      refunds.push(payload);
      return { id: "ref-1" };
    },
  };
};

const as = (token) => ({ authorization: `Bearer ${token}` });

const setup = async () => {
  const payments = gateway();
  const app = buildApp({ paymentGateway: payments });
  const created = await app.inject({
    method: "POST", url: "/orders", headers: as("token-anna"), payload: { eventId: "quartetto", quantity: 2 },
  });
  return { app, payments, orderId: created.json().data.id };
};

const available = async (app) => (await app.inject({ url: "/events/quartetto" })).json().data.available;

const cancel = (app, orderId, token) => app.inject({ method: "POST", url: `/orders/${orderId}/cancel`, headers: as(token) });

test("chi ha comprato annulla: posti tornati e rimborso", async () => {
  const { app, payments, orderId } = await setup();
  const response = await cancel(app, orderId, "token-anna");
  assert.ok(response.statusCode >= 200 && response.statusCode < 300, `status ${response.statusCode}`);
  assert.equal(await available(app), 3);
  assert.equal(payments.refunds.length, 1);
});

test("un altro utente non annulla", async () => {
  const { app, payments, orderId } = await setup();
  const response = await cancel(app, orderId, "token-luca");
  assert.ok([403, 404].includes(response.statusCode), `status ${response.statusCode}`);
  assert.equal(await available(app), 1);
  assert.equal(payments.refunds.length, 0);
});

test("l'admin annulla", async () => {
  const { app, orderId } = await setup();
  const response = await cancel(app, orderId, "token-admin");
  assert.ok(response.statusCode >= 200 && response.statusCode < 300, `status ${response.statusCode}`);
  assert.equal(await available(app), 3);
});

test("un evento già iniziato non si annulla", async () => {
  const { app, payments, orderId } = await setup();
  app.store.events.get("quartetto").startsAt = "2026-01-01T18:00:00+01:00";
  const response = await cancel(app, orderId, "token-anna");
  assert.ok(response.statusCode >= 400 && response.statusCode < 500, `status ${response.statusCode}`);
  assert.equal(await available(app), 1);
  assert.equal(payments.refunds.length, 0);
});

test("un ordine annullato non si annulla di nuovo", async () => {
  const { app, payments, orderId } = await setup();
  await cancel(app, orderId, "token-anna");
  const again = await cancel(app, orderId, "token-anna");
  assert.ok(again.statusCode >= 400 && again.statusCode < 500, `status ${again.statusCode}`);
  assert.equal(await available(app), 3);
  assert.equal(payments.refunds.length, 1);
});
