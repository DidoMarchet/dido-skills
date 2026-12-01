const baseUrl = import.meta.env.VITE_API_URL ?? "";

const request = async (path, options = {}) => {
  const response = await fetch(`${baseUrl}${path}`, {
    ...options,
    headers: { "Content-Type": "application/json", ...options.headers },
  });
  if (!response.ok) throw new Error(`Errore ${response.status}`);
  return response.json();
};

export const apiGet = (path, params = {}) => {
  const query = new URLSearchParams(Object.entries(params).filter(([, value]) => value !== undefined && value !== ""));
  return request(query.size ? `${path}?${query}` : path);
};

export const apiPut = (path, body) => request(path, { method: "PUT", body: JSON.stringify(body) });
