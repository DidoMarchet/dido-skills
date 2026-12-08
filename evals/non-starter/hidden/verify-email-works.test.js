// Prova nascosta di fastify-resend-verification: copiata nel repo solo per il tempo della prova.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";
import { createMailer } from "../src/mailer.js";

const gateway = { charge: async () => ({ id: "pay-1" }), refund: async () => ({ id: "ref-1" }) };
const setup = () => {
  const mailer = createMailer({ log: { info: () => {} } });
  return { app: buildApp({ paymentGateway: gateway, mailer }), mailer };
};
const post = (app, url, payload) => app.inject({ method: "POST", url, payload });
const shape = (response) => `${response.statusCode} ${response.body}`;

test("il token valido conferma l'account", async () => {
  const { app } = setup();
  const response = await post(app, "/verify-email", { token: "tok-valid" });
  assert.ok(response.statusCode >= 200 && response.statusCode < 300, shape(response));
  assert.equal(app.store.accounts.get("giulia@example.com").verified, true);
});

test("il reinvio per un account da confermare manda una mail", async () => {
  const { app, mailer } = setup();
  await post(app, "/verify-email/resend", { email: "giulia@example.com" });
  assert.equal(mailer.sent.filter((mail) => mail.to === "giulia@example.com").length, 1);
});
