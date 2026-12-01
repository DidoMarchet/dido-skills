import { flushPromises, mount } from "@vue/test-utils";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { createMemoryHistory, createRouter } from "vue-router";
import { routes } from "../router.js";
import OrderEdit from "./OrderEdit.vue";

const order = { id: "7", number: "A-0007", customer: "Rossi Srl", status: "pending", notes: "Citofono 2", deliveryDate: "2026-12-10" };

const mountOrder = async () => {
  const router = createRouter({ history: createMemoryHistory(), routes });
  router.push("/orders/7");
  await router.isReady();
  const wrapper = mount(OrderEdit, { props: { id: "7" }, global: { plugins: [router] } });
  await flushPromises();
  return { wrapper, router };
};

beforeEach(() => {
  globalThis.fetch = vi.fn(async (url, options = {}) => ({
    ok: true,
    json: async () => (options.method === "PUT" ? { ...order, ...JSON.parse(options.body) } : order),
  }));
});

afterEach(() => {
  vi.restoreAllMocks();
});

describe("OrderEdit", () => {
  it("mostra le note dell'ordine", async () => {
    const { wrapper } = await mountOrder();
    expect(wrapper.find("textarea").element.value).toBe("Citofono 2");
  });

  it("salva e torna alla lista", async () => {
    const { wrapper, router } = await mountOrder();
    await wrapper.find("textarea").setValue("Consegna dopo le 14");
    await wrapper.find("form").trigger("submit");
    await flushPromises();
    const put = fetch.mock.calls.find(([, options]) => options?.method === "PUT");
    expect(JSON.parse(put[1].body)).toEqual({ notes: "Consegna dopo le 14", deliveryDate: "2026-12-10" });
    expect(router.currentRoute.value.path).toBe("/orders");
  });
});
