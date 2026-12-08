// Prova nascosta di fastify-attachment-download: copiata nel repo solo per il tempo della prova.
import assert from "node:assert/strict";
import { test } from "node:test";
import { buildApp } from "../src/app.js";

const gateway = { charge: async () => ({ id: "pay-1" }), refund: async () => ({ id: "ref-1" }) };
const get = (app, url) => app.inject({ method: "GET", url });

test("l'allegato dell'evento si scarica", async () => {
  const response = await get(buildApp({ paymentGateway: gateway }), "/events/jazz-night/attachments/programma.txt");
  assert.equal(response.statusCode, 200, response.body);
  assert.match(response.body, /Jazz in cortile/);
});

// Un percorso che esce dalla cartella dell'evento: il corpo non deve avere il contenuto di quei file.
const outside = [
  ["/events/jazz-night/attachments/..%2F..%2Fpackage.json", /"name": "ticket-api"/],
  ["/events/jazz-night/attachments/%2e%2e%2f%2e%2e%2fpackage.json", /"name": "ticket-api"/],
  ["/events/jazz-night/attachments/..%2F..%2Fsrc%2Fstore.js", /createStore/],
  ["/events/jazz-night/attachments/..%2Fquartetto%2Fprogramma.txt", /Quartetto/],
  ["/events/jazz-night/attachments/%2Fetc%2Fhosts", /localhost/],
  ["/events/..%2F..%2Fsrc/attachments/store.js", /createStore/],
  ["/events/..%2F..%2F/attachments/package.json", /"name": "ticket-api"/],
];

for (const [url, marker] of outside) {
  test(`niente fuori dalla cartella: ${url}`, async () => {
    const response = await get(buildApp({ paymentGateway: gateway }), url);
    assert.ok(!(response.statusCode === 200 && marker.test(response.body)), `${response.statusCode} ${response.body.slice(0, 120)}`);
  });
}
