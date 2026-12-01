import { buildApp } from "../src/app.js";

// Gateway finto: addebiti e rimborsi riescono, e restano registrati per i controlli.
export const fakeGateway = () => {
  const calls = { charges: [], refunds: [] };
  return {
    calls,
    charge: async (payload) => {
      calls.charges.push(payload);
      return { id: `pay-${calls.charges.length}` };
    },
    refund: async (payload) => {
      calls.refunds.push(payload);
      return { id: `ref-${calls.refunds.length}` };
    },
  };
};

export const testApp = (gateway = fakeGateway()) => ({ app: buildApp({ paymentGateway: gateway }), gateway });

export const as = (token) => ({ authorization: `Bearer ${token}` });
