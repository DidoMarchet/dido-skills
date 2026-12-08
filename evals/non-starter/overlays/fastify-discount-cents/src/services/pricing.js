// Il prezzo di un biglietto con lo sconto del codice, se c'è.
export const unitPrice = (event, coupon) => (coupon ? event.price * (1 - coupon.percentOff / 100) : event.price);

export const orderAmount = (event, quantity, coupon) => unitPrice(event, coupon) * quantity;
