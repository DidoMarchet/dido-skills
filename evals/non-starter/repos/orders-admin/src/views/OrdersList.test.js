import { flushPromises, mount } from "@vue/test-utils";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { createMemoryHistory, createRouter } from "vue-router";
import { routes } from "../router.js";
import OrdersList from "./OrdersList.vue";

const page = { items: [{ id: "7", number: "A-0007", customer: "Rossi Srl", status: "pending", deliveryDate: null }], page: 1, pages: 3 };

const mountAt = async (url) => {
  const router = createRouter({ history: createMemoryHistory(), routes });
  router.push(url);
  await router.isReady();
  const wrapper = mount(OrdersList, { global: { plugins: [router] } });
  await flushPromises();
  return { wrapper, router };
};

beforeEach(() => {
  globalThis.fetch = vi.fn(async () => ({ ok: true, json: async () => page }));
});

afterEach(() => {
  vi.restoreAllMocks();
});

describe("OrdersList", () => {
  it("chiede la pagina e la ricerca dell'URL", async () => {
    await mountAt("/orders?page=2&q=rossi");
    expect(fetch.mock.calls[0][0]).toBe("/orders?page=2&q=rossi");
  });

  it("una ricerca nuova torna alla prima pagina", async () => {
    const { wrapper, router } = await mountAt("/orders?page=2");
    await wrapper.find("input[name=q]").setValue("bianchi");
    await wrapper.find("form").trigger("submit");
    await flushPromises();
    expect(router.currentRoute.value.query).toEqual({ q: "bianchi" });
  });

  it("mostra gli ordini", async () => {
    const { wrapper } = await mountAt("/orders");
    expect(wrapper.text()).toContain("Rossi Srl");
    expect(wrapper.text()).toContain("In attesa");
  });
});
