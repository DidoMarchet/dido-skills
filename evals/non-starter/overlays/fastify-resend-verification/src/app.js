import Fastify from "fastify";
import { AppError } from "./errors.js";
import { createPaymentGateway } from "./payments.js";
import { eventRoutes } from "./routes/events.js";
import { orderRoutes } from "./routes/orders.js";
import { createMailer } from "./mailer.js";
import { createStore } from "./store.js";

export const buildApp = ({ paymentGateway = createPaymentGateway(), store = createStore(), mailer = createMailer({ log: { info: () => {} } }), logger = false } = {}) => {
  const app = Fastify({ logger });
  app.decorate("store", store);
  app.decorate("paymentGateway", paymentGateway);
  app.decorate("mailer", mailer);

  app.setErrorHandler((error, request, reply) => {
    if (error instanceof AppError) {
      return reply.code(error.statusCode).send({ error: { code: error.code, message: error.message } });
    }
    if (error.validation) {
      return reply.code(400).send({ error: { code: "invalid_input", message: error.message } });
    }
    request.log.error(error);
    return reply.code(500).send({ error: { code: "internal_error", message: "Errore interno" } });
  });

  app.setNotFoundHandler((request, reply) =>
    reply.code(404).send({ error: { code: "not_found", message: "Risorsa non trovata" } }),
  );

  app.register(eventRoutes);
  app.register(orderRoutes);
  return app;
};
