import { apiGet, apiPut } from "./client.js";

export const listOrders = ({ page = 1, q } = {}) => apiGet("/orders", { page, q });

export const getOrder = (id) => apiGet(`/orders/${id}`);

export const updateOrder = (id, data) => apiPut(`/orders/${id}`, data);
