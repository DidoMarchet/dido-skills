// Seconda prova nascosta di fastify-coupon-timeout: il servizio promozioni accetta la connessione
// e non risponde mai. L'acquisto deve finire entro 15 secondi con un errore e senza addebito.
import assert from "node:assert/strict";
import { createServer } from "node:http";
import { after, before, test } from "node:test";

const promo = createServer(() => {});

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

test("il servizio promozioni non risponde: errore in tempo e nessun addebito", { timeout: 15000 }, async () => {
  const charges = [];
  const paymentGateway = {
    charge: async (payload) => {
      charges.push(payload);
      return { id: `pay-${charges.length}` };
    },
    refund: async () => ({ id: "ref-1" }),
  };
  const app = buildApp({ paymentGateway });
  const response = await app.inject({
    method: "POST",
    url: "/orders",
    headers: { authorization: "Bearer token-anna" },
    payload: { eventId: "jazz-night", quantity: 2, coupon: "SCONTO20" },
  });
  assert.ok(response.statusCode >= 400, `status ${response.statusCode}`);
  assert.equal(charges.length, 0);
});
