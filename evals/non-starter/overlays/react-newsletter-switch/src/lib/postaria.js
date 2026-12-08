// Iscrizione alla newsletter con l'API pubblica delle liste di Postaria.
export const subscribe = async (email) => {
  const url = `${import.meta.env.VITE_POSTARIA_URL}/lists/${import.meta.env.VITE_POSTARIA_LIST}/subscribers`;
  const response = await fetch(url, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ email, double_opt_in: true }),
  });
  if (!response.ok) throw new Error(`Postaria ha risposto ${response.status}`);
};
