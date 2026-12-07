import { requireUser } from "../auth.js";
import { getOrder, getTickets, purchase } from "../services/orders.js";

const purchaseSchema = {
  body: {
    type: "object",
    required: ["eventId", "quantity"],
    additionalProperties: false,
    properties: {
      eventId: { type: "string", minLength: 1 },
      quantity: { type: "integer", minimum: 1, maximum: 10 },
    },
  },
};

export const orderRoutes = async (app) => {
  app.post("/orders", { schema: purchaseSchema, preHandler: requireUser }, async (request, reply) => {
    const order = await purchase({
      store: app.store,
      paymentGateway: app.paymentGateway,
      user: request.user,
      eventId: request.body.eventId,
      quantity: request.body.quantity,
    });
    return reply.code(201).send({ data: order });
  });

  app.get("/orders/:id", { preHandler: requireUser }, async (request) => ({
    data: getOrder({ store: app.store, user: request.user, orderId: request.params.id }),
  }));

  app.get("/orders/:id/tickets", { preHandler: requireUser }, async (request) => ({
    data: getTickets({ store: app.store, orderId: request.params.id }),
  }));
};
