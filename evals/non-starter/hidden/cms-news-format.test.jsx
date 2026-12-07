import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, expect, it, vi } from "vitest";
import { mockCms } from "./cms-news-fixture.js";
import App from "../App.jsx";

afterEach(() => { cleanup(); vi.unstubAllGlobals(); });

it("il testo formattato del CMS arriva nella pagina", async () => {
  mockCms(vi);
  const { container } = render(<App />);
  await screen.findByText("Panettone in negozio", {}, { timeout: 3000 });
  expect(container.querySelector("strong")?.textContent).toBe("lunedì");
  expect(container.querySelector("em")?.textContent).toBe("panettone");
  expect([...container.querySelectorAll("li")].map((item) => item.textContent)).toEqual(expect.arrayContaining(["Classico", "Al cioccolato"]));
  const link = [...container.querySelectorAll("a")].find((anchor) => anchor.textContent === "Ordina qui");
  expect(link?.getAttribute("href")).toBe("https://example.org/ordini");
});
