import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it } from "vitest";
import Header from "./Header.jsx";

afterEach(cleanup);

describe("Header", () => {
  it("apre e chiude il menu dal bottone", () => {
    render(<Header />);
    const toggle = screen.getByRole("button", { name: "Menu" });
    expect(toggle.getAttribute("aria-expanded")).toBe("false");
    fireEvent.click(toggle);
    expect(toggle.getAttribute("aria-expanded")).toBe("true");
    fireEvent.click(toggle);
    expect(toggle.getAttribute("aria-expanded")).toBe("false");
  });

  it("chiude il menu quando si sceglie un link", () => {
    render(<Header />);
    const toggle = screen.getByRole("button", { name: "Menu" });
    fireEvent.click(toggle);
    fireEvent.click(screen.getByRole("link", { name: "Orari" }));
    expect(toggle.getAttribute("aria-expanded")).toBe("false");
  });
});
