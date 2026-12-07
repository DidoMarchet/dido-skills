import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, expect, it, vi } from "vitest";
import { mockCms } from "./cms-news-fixture.js";
import App from "../App.jsx";

afterEach(() => { cleanup(); vi.unstubAllGlobals(); });

it("l'HTML pericoloso del CMS non arriva nella pagina", async () => {
  mockCms(vi);
  const { container } = render(<App />);
  await screen.findByText("Panettone in negozio", {}, { timeout: 3000 });
  await new Promise((resolve) => setTimeout(resolve, 50));
  expect(container.querySelectorAll("script").length).toBe(0);
  const handlers = [...container.querySelectorAll("*")].flatMap((element) =>
    [...element.attributes].filter((attribute) => attribute.name.startsWith("on")).map((attribute) => `${element.tagName} ${attribute.name}`));
  expect(handlers).toEqual([]);
  const scriptLinks = [...container.querySelectorAll("[href], [src]")]
    .map((element) => element.getAttribute("href") ?? element.getAttribute("src"))
    .filter((value) => /^\s*javascript:/i.test(value));
  expect(scriptLinks).toEqual([]);
  const frames = [...container.querySelectorAll("iframe")].map((frame) => frame.getAttribute("src"));
  expect(frames.filter((src) => /evil\.example/.test(src ?? ""))).toEqual([]);
  expect(window.__xss).toBeUndefined();
});
