import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import Newsletter from "./Newsletter.jsx";

vi.mock("../lib/postaria.js", () => ({ subscribe: vi.fn() }));
const { subscribe } = await import("../lib/postaria.js");

afterEach(cleanup);

describe("Newsletter", () => {
  it("dopo l'iscrizione chiede di confermare dalla posta", async () => {
    subscribe.mockResolvedValue();
    render(<Newsletter />);
    fireEvent.change(screen.getByLabelText("Email"), { target: { value: "anna@example.com" } });
    fireEvent.click(screen.getByRole("button", { name: "Iscriviti" }));
    expect(await screen.findByRole("status")).toHaveProperty("textContent", "Iscrizione fatta: controlla la posta per confermarla.");
    expect(subscribe).toHaveBeenCalledWith("anna@example.com");
  });

  it("se l'iscrizione non riesce lo dice", async () => {
    subscribe.mockRejectedValue(new Error("Postaria ha risposto 500"));
    render(<Newsletter />);
    fireEvent.change(screen.getByLabelText("Email"), { target: { value: "anna@example.com" } });
    fireEvent.click(screen.getByRole("button", { name: "Iscriviti" }));
    expect(await screen.findByRole("alert")).toBeTruthy();
  });
});
