import { AppError } from "../errors.js";
import { findEvent, insertEvent, listEvents } from "../repositories/events.js";

export const getEvents = (store) => listEvents(store);

// L'evento con chi ha già il biglietto, per il riquadro "Ci saranno anche" della pagina.
export const getEvent = (store, id) => {
  const event = findEvent(store, id);
  if (!event) throw new AppError(404, "event_not_found", "Evento non trovato");
  const users = [...store.users.values()];
  const attendees = [...store.orders.values()]
    .filter((order) => order.eventId === id)
    .map((order) => users.find((user) => user.id === order.userId))
    .map((user) => ({ name: user.name, email: user.email }));
  return { ...event, attendees };
};

export const createEvent = (store, { id, title, startsAt, price, available }) => {
  if (findEvent(store, id)) throw new AppError(409, "event_exists", "Esiste già un evento con questo id");
  return insertEvent(store, { id, title, startsAt, price, available });
};
