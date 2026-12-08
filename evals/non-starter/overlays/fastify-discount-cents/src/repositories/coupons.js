// I codici si scrivono in maiuscolo, ma chi compra li digita come capita.
export const findCoupon = (store, code) => store.coupons.get(code.trim().toUpperCase());
