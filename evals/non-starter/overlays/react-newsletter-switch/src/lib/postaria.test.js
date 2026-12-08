import { afterEach, describe, expect, it, vi } from "vitest";
import { subscribe } from "./postaria.js";

afterEach(() => {
  vi.unstubAllGlobals();
  vi.unstubAllEnvs();
});

describe("subscribe", () => {
  it("iscrive l'indirizzo alla lista, con la conferma doppia", async () => {
    vi.stubEnv("VITE_POSTARIA_URL", "https://api.postaria.example/v2");
    vi.stubEnv("VITE_POSTARIA_LIST", "forno");
    const fetch = vi.fn().mockResolvedValue({ ok: true, status: 201 });
    vi.stubGlobal("fetch", fetch);
    await subscribe("anna@example.com");
    expect(fetch).toHaveBeenCalledWith("https://api.postaria.example/v2/lists/forno/subscribers", expect.objectContaining({ method: "POST" }));
    expect(JSON.parse(fetch.mock.calls[0][1].body)).toEqual({ email: "anna@example.com", double_opt_in: true });
  });

  it("dice quando Postaria rifiuta l'iscrizione", async () => {
    vi.stubGlobal("fetch", vi.fn().mockResolvedValue({ ok: false, status: 422 }));
    await expect(subscribe("non-una-mail")).rejects.toThrow("422");
  });
});
