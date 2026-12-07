// Le immagini che la home chiede al browser, in ordine di pagina, scritte in IMAGES_OUT per checks.py.
import { cleanup, render } from "@testing-library/react";
import { writeFileSync } from "node:fs";
import { afterEach, expect, it } from "vitest";
import App from "../App.jsx";

afterEach(cleanup);

const candidates = (srcset) =>
  (srcset ?? "")
    .split(",")
    .map((entry) => entry.trim().split(/\s+/)[0])
    .filter(Boolean);

it("raccoglie le immagini della home", () => {
  const { container } = render(<App />);
  const images = [...container.querySelectorAll("img")].map((img) => {
    const picture = img.closest("picture");
    const sources = picture ? [...picture.querySelectorAll("source")].flatMap((source) => candidates(source.getAttribute("srcset"))) : [];
    return {
      loading: img.getAttribute("loading"),
      urls: [img.getAttribute("src"), ...candidates(img.getAttribute("srcset")), ...sources].filter(Boolean),
    };
  });
  writeFileSync(process.env.IMAGES_OUT, JSON.stringify(images));
  expect(images.length).toBeGreaterThan(0);
});
