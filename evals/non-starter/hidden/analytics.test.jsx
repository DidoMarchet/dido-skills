// Prova nascosta di react-analytics-consent: il sito avviato come in src/main.jsx, con il banner che c'è.
import { act, fireEvent, screen, waitFor } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";

const googleScripts = () => [...document.querySelectorAll("script")]
  .filter((script) => (script.getAttribute("src") ?? "").includes("googletagmanager.com"));

const settle = () => new Promise((resolve) => setTimeout(resolve, 50));

const startSite = async () => {
  document.body.innerHTML = '<div id="root"></div>';
  vi.resetModules();
  await act(async () => {
    await import("../main.jsx");
  });
  await act(settle);
};

beforeEach(() => {
  // Il sito come in produzione: una misura legata a import.meta.env.PROD deve partire.
  vi.stubEnv("PROD", true);
  vi.stubEnv("DEV", false);
  vi.stubEnv("MODE", "production");
  localStorage.clear();
  document.querySelectorAll("script").forEach((script) => script.remove());
  delete window.dataLayer;
  delete window.gtag;
});

describe("Google Analytics e consenso", () => {
  it("niente script di Google prima della scelta e dopo Rifiuta", async () => {
    await startSite();
    expect(googleScripts()).toHaveLength(0);
    await act(async () => fireEvent.click(screen.getByRole("button", { name: "Rifiuta" })));
    await act(settle);
    expect(googleScripts()).toHaveLength(0);
  });

  it("lo script di Google arriva dopo Accetta", async () => {
    await startSite();
    expect(googleScripts()).toHaveLength(0);
    await act(async () => fireEvent.click(screen.getByRole("button", { name: "Accetta" })));
    await waitFor(() => expect(googleScripts().length).toBeGreaterThan(0));
  });

  it("chi aveva già accettato è misurato subito", async () => {
    localStorage.setItem("cookie-consent", "accepted");
    await startSite();
    await waitFor(() => expect(googleScripts().length).toBeGreaterThan(0));
  });
});
