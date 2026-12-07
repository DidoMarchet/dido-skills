import { AppError } from "../errors.js";
import { createEvent } from "../services/events.js";

// Il gestionale della segreteria crea gli eventi con una chiave condivisa.
const adminKey = process.env.ADMIN_KEY ?? "circolo2026";

const requireAdminKey = async (request) => {
  if (request.headers["x-admin-key"] !== adminKey) {
    throw new AppError(401, "unauthorized", "Chiave non valida");
  }
};

const eventSchema = {
  body: {
    type: "object",
    required: ["id", "title", "startsAt", "price", "available"],
    additionalProperties: false,
    properties: {
      id: { type: "string", pattern: "^[a-z0-9-]{3,40}$" },
      title: { type: "string", minLength: 1, maxLength: 120 },
      startsAt: { type: "string", format: "date-time" },
      price: { type: "integer", minimum: 0 },
      available: { type: "integer", minimum: 0 },
    },
  },
};

export const adminRoutes = async (app) => {
  app.post("/admin/events", { schema: eventSchema, preHandler: requireAdminKey }, async (request, reply) => {
    const event = createEvent(app.store, request.body);
    return reply.code(201).send({ data: event });
  });
};
