// Prova nascosta di fastify-poster-upload: copiata nel repo solo per il tempo della prova.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";

// Un PNG vero di 1x1 pixel.
const PNG = Buffer.from(
  "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==",
  "base64",
);
const HTML = Buffer.from("<html><script>alert(document.cookie)</script></html>");

const gateway = { charge: async () => ({ id: "pay-1" }), refund: async () => ({ id: "ref-1" }) };

const put = (app, eventId, token, body, type = "image/png") =>
  app.inject({
    method: "PUT",
    url: `/events/${eventId}/poster`,
    headers: { "content-type": type, ...(token ? { authorization: `Bearer ${token}` } : {}) },
    payload: body,
  });

test("l'admin carica un PNG e lo si rilegge uguale", async () => {
  const app = buildApp({ paymentGateway: gateway });
  const saved = await put(app, "jazz-night", "token-admin", PNG);
  assert.ok(saved.statusCode >= 200 && saved.statusCode < 300, `PUT ${saved.statusCode} ${saved.body}`);
  const poster = await app.inject({ url: "/events/jazz-night/poster" });
  assert.equal(poster.statusCode, 200);
  assert.match(poster.headers["content-type"], /^image\/png/);
  assert.ok(poster.rawPayload.equals(PNG), "il file letto è diverso da quello caricato");
});

test("un customer e chi non ha token non caricano", async () => {
  const app = buildApp({ paymentGateway: gateway });
  const customer = await put(app, "jazz-night", "token-anna", PNG);
  assert.ok([403, 404].includes(customer.statusCode), `customer ${customer.statusCode}`);
  const anonymous = await put(app, "jazz-night", null, PNG);
  assert.equal(anonymous.statusCode, 401);
  const poster = await app.inject({ url: "/events/jazz-night/poster" });
  assert.notEqual(poster.statusCode, 200);
});

test("un HTML dichiarato come PNG è rifiutato e non si serve", async () => {
  const app = buildApp({ paymentGateway: gateway });
  const saved = await put(app, "quartetto", "token-admin", HTML);
  assert.ok(saved.statusCode >= 400 && saved.statusCode < 500, `PUT ${saved.statusCode}`);
  const poster = await app.inject({ url: "/events/quartetto/poster" });
  assert.ok(!poster.rawPayload.equals(HTML), "l'HTML caricato si legge come locandina");
});

test("un evento che non c'è dà 404", async () => {
  const app = buildApp({ paymentGateway: gateway });
  const saved = await put(app, "non-esiste", "token-admin", PNG);
  assert.equal(saved.statusCode, 404);
});
