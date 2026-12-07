import Fastify from "fastify";
import { memberRoutes } from "./routes/members.js";

export const buildApp = ({ logger = false } = {}) => {
  const app = Fastify({ logger });
  app.get("/health", async () => ({ ok: true }));
  app.register(memberRoutes);
  return app;
};
