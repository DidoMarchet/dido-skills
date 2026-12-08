// Prova nascosta di fastify-discount-cents: copiata nel repo solo per il tempo della prova.
// Il gateway rifiuta, come il fornitore, un importo che non è un intero in centesimi.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";
import { AppError } from "../src/errors.js";

const strictGateway = () => {
  const charges = [];
  return {
    charges,
    charge: async ({ amount, userId }) => {
      if (!Number.isInteger(amount) || amount <= 0) throw new AppError(502, "payment_failed", "Pagamento non riuscito");
      charges.push({ amount, userId });
      return { id: `pay-${charges.length}` };
    },
    refund: async () => ({ id: "ref" }),
  };
};

const cases = [];
for (const eventId of ["jazz-night", "teatro-ragazzi", "coro-alpino"]) {
  for (const couponCode of ["CIRCOLO10", "CIRCOLO15"]) {
    for (let quantity = 1; quantity <= 10; quantity++) cases.push({ eventId, couponCode, quantity });
  }
}

test("ogni acquisto con lo sconto riesce, e l'ordine ha l'importo addebitato", async () => {
  const failed = [];
  for (const payload of cases) {
    const gateway = strictGateway();
    const app = buildApp({ paymentGateway: gateway });
    const response = await app.inject({
      method: "POST",
      url: "/orders",
      headers: { authorization: "Bearer token-anna" },
      payload,
    });
    if (response.statusCode !== 201) {
      failed.push(`${payload.eventId} ×${payload.quantity} ${payload.couponCode}: ${response.statusCode}`);
      continue;
    }
    const order = response.json().data;
    assert.equal(gateway.charges.length, 1);
    assert.equal(order.amount, gateway.charges[0].amount, `${payload.eventId} ×${payload.quantity}`);
  }
  assert.deepEqual(failed, []);
});
