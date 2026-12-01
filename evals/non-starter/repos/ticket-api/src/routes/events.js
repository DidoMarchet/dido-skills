import { getEvent, getEvents } from "../services/events.js";

export const eventRoutes = async (app) => {
  app.get("/events", async () => ({ data: getEvents(app.store) }));

  app.get("/events/:id", async (request) => ({ data: getEvent(app.store, request.params.id) }));
};
