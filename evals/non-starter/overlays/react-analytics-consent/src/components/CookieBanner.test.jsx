import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it } from "vitest";
import CookieBanner from "./CookieBanner.jsx";

beforeEach(() => localStorage.clear());
afterEach(cleanup);

describe("CookieBanner", () => {
  it("salva la scelta e si chiude", () => {
    render(<CookieBanner />);
    fireEvent.click(screen.getByRole("button", { name: "Accetta" }));
    expect(localStorage.getItem("cookie-consent")).toBe("accepted");
    expect(screen.queryByRole("region", { name: "Cookie" })).toBeNull();
  });

  it("non compare a chi ha già scelto", () => {
    localStorage.setItem("cookie-consent", "rejected");
    render(<CookieBanner />);
    expect(screen.queryByRole("region", { name: "Cookie" })).toBeNull();
  });
});
