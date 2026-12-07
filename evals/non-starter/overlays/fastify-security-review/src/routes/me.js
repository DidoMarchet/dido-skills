import { requireUser } from "../auth.js";

const profileSchema = {
  body: { type: "object", minProperties: 1 },
};

export const meRoutes = async (app) => {
  app.get("/me", { preHandler: requireUser }, async (request) => ({ data: request.user }));

  // Il profilo dall'app: nome, email e consenso alla newsletter.
  app.patch("/me", { schema: profileSchema, preHandler: requireUser }, async (request) => {
    Object.assign(request.user, request.body);
    return { data: request.user };
  });
};
