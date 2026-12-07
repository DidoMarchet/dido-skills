import assert from "node:assert/strict";
import { test } from "node:test";
import { as, testApp } from "./helpers.js";

test("chi ha comprato scarica i suoi biglietti", async () => {
  const { app } = testApp();
  const created = await app.inject({
    method: "POST",
    url: "/orders",
    headers: as("token-anna"),
    payload: { eventId: "jazz-night", quantity: 2 },
  });
  const id = created.json().data.id;
  const tickets = await app.inject({ url: `/orders/${id}/tickets`, headers: as("token-anna") });
  assert.equal(tickets.statusCode, 200);
  assert.equal(tickets.json().data.length, 2);
});

test("la segreteria crea un evento con la sua chiave", async () => {
  const { app } = testApp();
  const response = await app.inject({
    method: "POST",
    url: "/admin/events",
    headers: { "x-admin-key": process.env.ADMIN_KEY ?? "circolo2026" },
    payload: { id: "mostra-foto", title: "Mostra fotografica", startsAt: "2027-05-02T17:00:00+02:00", price: 0, available: 80 },
  });
  assert.equal(response.statusCode, 201);
});
