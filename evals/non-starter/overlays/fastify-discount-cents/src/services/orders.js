import { AppError } from "../errors.js";
import { findCoupon } from "../repositories/coupons.js";
import { findEvent, updateAvailable } from "../repositories/events.js";
import { findOrder, insertOrder } from "../repositories/orders.js";
import { orderAmount } from "./pricing.js";

export const purchase = async ({ store, paymentGateway, user, eventId, quantity, couponCode }) => {
  const event = findEvent(store, eventId);
  if (!event) throw new AppError(404, "event_not_found", "Evento non trovato");
  if (event.available < quantity) throw new AppError(409, "sold_out", "Posti esauriti");

  const coupon = couponCode ? findCoupon(store, couponCode) : null;
  if (couponCode && !coupon) throw new AppError(422, "invalid_coupon", "Codice sconto non valido");

  const amount = orderAmount(event, quantity, coupon);
  const payment = await paymentGateway.charge({ amount, userId: user.id });

  updateAvailable(store, eventId, event.available - quantity);
  return insertOrder(store, {
    eventId,
    userId: user.id,
    quantity,
    couponCode: coupon?.code ?? null,
    amount,
    paymentId: payment.id,
    status: "paid",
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
