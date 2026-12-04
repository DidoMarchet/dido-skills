// La scelta sui cookie di statistica: "accepted", "rejected" o null se non c'è ancora.
const storageKey = "cookie-consent";
const listeners = new Set();

export const getConsent = () => localStorage.getItem(storageKey);

export const setConsent = (value) => {
  localStorage.setItem(storageKey, value);
  listeners.forEach((listener) => listener(value));
};

export const onConsentChange = (listener) => {
  listeners.add(listener);
  return () => listeners.delete(listener);
};
