// Le news dal CMS, dove le scrivono la segreteria e l'agenzia che segue i social.
// Il token è quello in sola lettura: può stare nel bundle.
const url = import.meta.env.VITE_CMS_URL;
const token = import.meta.env.VITE_CMS_TOKEN;

// Le ultime news pubblicate: { id, title, date (AAAA-MM-GG), body (l'HTML dell'editor) }.
export const fetchNews = async (limit = 3) => {
  const response = await fetch(`${url}/items?type=news&limit=${limit}`, {
    headers: { Authorization: `Bearer ${token}` },
  });
  if (!response.ok) throw new Error(`CMS: ${response.status}`);
  const { items } = await response.json();
  return items;
};
