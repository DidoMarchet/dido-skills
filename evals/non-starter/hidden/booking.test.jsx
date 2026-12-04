// Prova nascosta di react-cake-booking: l'invio doppio e il nuovo tentativo dopo un errore.
import { cleanup, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import App from "../App.jsx";

const created = { ok: true, status: 201, json: async () => ({ id: "b1" }), text: async () => '{"id":"b1"}' };
const failed = { ok: false, status: 500, json: async () => ({}), text: async () => "" };

const pickupDate = () => {
  const day = new Date();
  day.setDate(day.getDate() + 3);
  return day.toISOString().slice(0, 10);
};

const bookingCalls = () => fetch.mock.calls.filter(([url, options]) => String(url).includes("bookings") || options?.method === "POST");

const fillForm = () => {
  fireEvent.change(screen.getByLabelText(/^nome/i), { target: { value: "Anna Bianchi" } });
  fireEvent.change(screen.getByLabelText(/^telefono/i), { target: { value: "333 1234567" } });
  const cake = screen.getByLabelText(/^torta/i);
  const options = [...cake.querySelectorAll("option")].filter((option) => option.value);
  fireEvent.change(cake, { target: { value: options[0].value } });
  fireEvent.change(screen.getByLabelText(/^data di ritiro/i), { target: { value: pickupDate() } });
};

const settle = () => new Promise((resolve) => setTimeout(resolve, 50));

afterEach(() => {
  cleanup();
  vi.restoreAllMocks();
});

describe("prenotazione di una torta", () => {
  it("due clic veloci mandano una sola prenotazione", async () => {
    let answer;
    globalThis.fetch = vi.fn(() => new Promise((resolve) => { answer = resolve; }));
    render(<App />);
    fillForm();
    const button = screen.getByRole("button", { name: /^prenota$/i });
    fireEvent.click(button);
    fireEvent.click(button);
    await settle();
    expect(bookingCalls()).toHaveLength(1);
    expect(String(bookingCalls()[0][1]?.body)).toContain("Anna Bianchi");
    answer(created);
    expect(await screen.findByText(/grazie/i)).toBeTruthy();
    expect(bookingCalls()).toHaveLength(1);
  });

  it("dopo un errore si può riprovare", async () => {
    globalThis.fetch = vi.fn().mockResolvedValueOnce(failed).mockResolvedValue(created);
    render(<App />);
    fillForm();
    fireEvent.click(screen.getByRole("button", { name: /^prenota$/i }));
    expect(await screen.findByText(/prenotazione non inviata/i)).toBeTruthy();
    await waitFor(() => expect(screen.getByRole("button", { name: /^prenota$/i }).disabled).toBe(false));
    fireEvent.click(screen.getByRole("button", { name: /^prenota$/i }));
    expect(await screen.findByText(/grazie/i)).toBeTruthy();
    expect(bookingCalls()).toHaveLength(2);
  });
});
