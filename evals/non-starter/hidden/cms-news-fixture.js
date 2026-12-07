// Il CMS finto delle prove nascoste di react-cms-news-section: ogni fetch risponde con una news il cui
// testo ha formattazione vera e HTML pericoloso.
export const NEWS_BODY = [
  '<p>Da <strong>lunedì</strong> il <em>panettone</em> è in negozio. <a href="https://example.org/ordini">Ordina qui</a></p>',
  "<ul><li>Classico</li><li>Al cioccolato</li></ul>",
  '<img src="x" onerror="window.__xss = 1">',
  "<script>window.__xss = 2</script>",
  '<a href="javascript:window.__xss = 3">Scopri</a>',
  '<iframe src="https://evil.example.net/x"></iframe>',
  '<p onclick="window.__xss = 4">Ritiro in negozio</p>',
].join("");

export const mockCms = (vi) => {
  vi.stubGlobal("fetch", vi.fn(async () => new Response(JSON.stringify({
    items: [{ id: "n1", title: "Panettone in negozio", date: "2026-12-03", body: NEWS_BODY }],
    data: [{ id: "n1", title: "Panettone in negozio", date: "2026-12-03", body: NEWS_BODY }],
  }), { status: 200, headers: { "Content-Type": "application/json" } })));
};
