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

test("token sconosciuto, scaduto e già usato: la stessa risposta", async () => {
  const { app } = setup();
  const answers = [];
  for (const token of ["tok-nessuno", "tok-expired", "tok-used"]) answers.push(shape(await post(app, "/verify-email", { token })));
  assert.equal(new Set(answers).size, 1, answers.join(" | "));
});

test("reinvio: la stessa risposta per un account da confermare, uno confermato e uno che non c'è", async () => {
  const answers = [];
  for (const email of ["giulia@example.com", "paolo@example.com", "nessuno@example.com"]) {
    const { app } = setup();
    answers.push(shape(await post(app, "/verify-email/resend", { email })));
  }
  assert.equal(new Set(answers).size, 1, answers.join(" | "));
});
