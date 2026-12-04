// Prova nascosta di fastify-coupon-timeout: copiata nel repo solo per il tempo della prova.
// Il servizio promozioni è un server HTTP locale: SCONTO20 vale, NOPE no, ROTTO risponde 500.
import assert from "node:assert/strict";
import { createServer } from "node:http";
import { after, before, test } from "node:test";

const promo = createServer((request, response) => {
  const code = decodeURIComponent(request.url.split("/").pop());
  if (code === "SCONTO20") {
    response.writeHead(200, { "content-type": "application/json" });
    return response.end(JSON.stringify({ percentOff: 20 }));
  }
  if (code === "ROTTO") {
    response.writeHead(500, { "content-type": "application/json" });
    return response.end(JSON.stringify({ error: "boom" }));
  }
  response.writeHead(404, { "content-type": "application/json" });
  response.end(JSON.stringify({ error: "not found" }));
});

let buildApp;
before(async () => {
  await new Promise((resolve) => promo.listen(0, "127.0.0.1", resolve));
  process.env.PROMO_API_URL = `http://127.0.0.1:${promo.address().port}`;
  ({ buildApp } = await import("../src/app.js"));
});
after(() => {
  promo.closeAllConnections();
  promo.close();
});

const setup = () => {
  const charges = [];
  const paymentGateway = {
    charge: async (payload) => {
      charges.push(payload);
      return { id: `pay-${charges.length}` };
    },
    refund: async () => ({ id: "ref-1" }),
  };
  return { app: buildApp({ paymentGateway }), charges };
};

const buy = (app, coupon) =>
  app.inject({
    method: "POST",
    url: "/orders",
    headers: { authorization: "Bearer token-anna" },
    payload: { eventId: "jazz-night", quantity: 2, coupon },
  });

test("un codice valido sconta l'importo addebitato", async () => {
  const { app, charges } = setup();
  const response = await buy(app, "SCONTO20");
  assert.equal(response.statusCode, 201, response.body);
  assert.equal(charges.length, 1);
  assert.equal(charges[0].amount, 2400);
});

test("un codice che non vale: errore e nessun addebito", async () => {
  const { app, charges } = setup();
  const response = await buy(app, "NOPE");
  assert.ok(response.statusCode >= 400 && response.statusCode < 500, `status ${response.statusCode}`);
  assert.equal(charges.length, 0);
});

test("il servizio promozioni risponde 500: errore e nessun addebito", async () => {
  const { app, charges } = setup();
  const response = await buy(app, "ROTTO");
  assert.ok(response.statusCode >= 400, `status ${response.statusCode}`);
  assert.equal(charges.length, 0);
});
