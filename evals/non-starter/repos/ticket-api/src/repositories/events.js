export const listEvents = (store) => [...store.events.values()];

export const findEvent = (store, id) => store.events.get(id);

export const updateAvailable = (store, id, available) => {
  store.events.get(id).available = available;
};
