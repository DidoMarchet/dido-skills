import { AppError } from "./errors.js";

// Il gateway vero: addebita e rimborsa con l'API del fornitore dei pagamenti.
export const createPaymentGateway = ({ url = process.env.PAYMENTS_URL, key = process.env.PAYMENTS_KEY } = {}) => {
  const call = async (path, body) => {
    const response = await fetch(`${url}${path}`, {
      method: "POST",
      headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
      body: JSON.stringify(body),
    });
    if (!response.ok) throw new AppError(502, "payment_failed", "Pagamento non riuscito");
    return response.json();
  };

  return {
    charge: ({ amount, userId }) => call("/charges", { amount, reference: userId }),
    refund: ({ paymentId, amount }) => call("/refunds", { payment: paymentId, amount }),
  };
};
