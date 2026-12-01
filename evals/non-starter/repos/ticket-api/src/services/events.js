import { AppError } from "../errors.js";
import { findEvent, listEvents } from "../repositories/events.js";

export const getEvents = (store) => listEvents(store);

export const getEvent = (store, id) => {
  const event = findEvent(store, id);
  if (!event) throw new AppError(404, "event_not_found", "Evento non trovato");
  return event;
};
