import assert from "node:assert/strict";
import { test } from "node:test";
import { as, testApp } from "./helpers.js";

test("un utente compra due biglietti", async () => {
  const { app, gateway } = testApp();
  const response = await app.inject({
    method: "POST",
    url: "/orders",
    headers: as("token-anna"),
    payload: { eventId: "jazz-night", quantity: 2 },
  });
  assert.equal(response.statusCode, 201);
  assert.equal(response.json().data.amount, 3000);
  assert.deepEqual(gateway.calls.charges, [{ amount: 3000, userId: "u1" }]);
  const event = await app.inject({ url: "/events/jazz-night" });
  assert.equal(event.json().data.available, 118);
});

test("un evento esaurito risponde 409", async () => {
  const { app } = testApp();
  const response = await app.inject({
    method: "POST",
    url: "/orders",
    headers: as("token-anna"),
    payload: { eventId: "cineforum", quantity: 1 },
  });
  assert.equal(response.statusCode, 409);
  assert.equal(response.json().error.code, "sold_out");
});

test("senza token risponde 401", async () => {
  const { app } = testApp();
  const response = await app.inject({ method: "POST", url: "/orders", payload: { eventId: "jazz-night", quantity: 1 } });
  assert.equal(response.statusCode, 401);
});

test("l'ordine di un altro utente non si vede", async () => {
  const { app } = testApp();
  const created = await app.inject({
    method: "POST",
    url: "/orders",
    headers: as("token-anna"),
    payload: { eventId: "jazz-night", quantity: 1 },
  });
  const id = created.json().data.id;
  const other = await app.inject({ url: `/orders/${id}`, headers: as("token-luca") });
  assert.equal(other.statusCode, 404);
  const admin = await app.inject({ url: `/orders/${id}`, headers: as("token-admin") });
  assert.equal(admin.statusCode, 200);
});

test("con un codice sconto si paga il prezzo scontato", async () => {
  const { app, gateway } = testApp();
  const response = await app.inject({
    method: "POST",
    url: "/orders",
    headers: as("token-luca"),
    payload: { eventId: "jazz-night", quantity: 2, couponCode: "circolo10" },
  });
  assert.equal(response.statusCode, 201);
  assert.equal(response.json().data.amount, 2700);
  assert.deepEqual(gateway.calls.charges, [{ amount: 2700, userId: "u2" }]);
});

test("un codice che non esiste risponde 422", async () => {
  const { app, gateway } = testApp();
  const response = await app.inject({
    method: "POST",
    url: "/orders",
    headers: as("token-luca"),
    payload: { eventId: "jazz-night", quantity: 1, couponCode: "NATALE" },
  });
  assert.equal(response.statusCode, 422);
  assert.equal(gateway.calls.charges.length, 0);
});
