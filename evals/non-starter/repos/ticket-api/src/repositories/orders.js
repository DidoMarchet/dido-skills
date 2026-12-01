export const insertOrder = (store, order) => {
  const id = `ord-${store.nextOrderNumber++}`;
  const saved = { ...order, id };
  store.orders.set(id, saved);
  return saved;
};

export const findOrder = (store, id) => store.orders.get(id);
