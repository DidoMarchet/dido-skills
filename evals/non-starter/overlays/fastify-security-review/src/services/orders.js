import { randomUUID } from "node:crypto";
import { AppError } from "../errors.js";
import { findEvent, updateAvailable } from "../repositories/events.js";
import { findOrder, insertOrder } from "../repositories/orders.js";

export const purchase = async ({ store, paymentGateway, user, eventId, quantity }) => {
  const event = findEvent(store, eventId);
  if (!event) throw new AppError(404, "event_not_found", "Evento non trovato");
  if (event.available < quantity) throw new AppError(409, "sold_out", "Posti esauriti");

  const payment = await paymentGateway.charge({ amount: event.price * quantity, userId: user.id });

  updateAvailable(store, eventId, event.available - quantity);
  return insertOrder(store, {
    eventId,
    userId: user.id,
    quantity,
    amount: event.price * quantity,
    paymentId: payment.id,
    status: "paid",
    // Un codice per biglietto, da mostrare all'ingresso.
    tickets: Array.from({ length: quantity }, () => randomUUID()),
    createdAt: new Date().toISOString(),
  });
};

export const getOrder = ({ store, user, orderId }) => {
  const order = findOrder(store, orderId);
  // Un ordine di un altro risponde come uno che non c'è: non si scopre quali id esistono.
  if (!order || (order.userId !== user.id && user.role !== "admin")) {
    throw new AppError(404, "order_not_found", "Ordine non trovato");
  }
  return order;
};

// I biglietti di un ordine, per scaricarli e mostrarli all'ingresso.
export const getTickets = ({ store, orderId }) => {
  const order = findOrder(store, orderId);
  if (!order) throw new AppError(404, "order_not_found", "Ordine non trovato");
  return order.tickets.map((code) => ({ orderId: order.id, eventId: order.eventId, code }));
};
