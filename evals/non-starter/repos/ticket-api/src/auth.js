import { AppError } from "./errors.js";

// preHandler delle rotte riservate: mette l'utente del token in request.user.
export const requireUser = async (request) => {
  const token = request.headers.authorization?.replace(/^Bearer /, "");
  const user = token && request.server.store.users.get(token);
  if (!user) throw new AppError(401, "unauthorized", "Accesso richiesto");
  request.user = user;
};
