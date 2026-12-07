import { pool } from "../db.js";

const memberSchema = {
  body: {
    type: "object",
    required: ["name", "email"],
    additionalProperties: false,
    properties: {
      name: { type: "string", minLength: 1, maxLength: 120 },
      email: { type: "string", format: "email" },
      phone: { type: "string", maxLength: 30 },
    },
  },
};

export const memberRoutes = async (app) => {
  app.get("/members", async () => {
    const { rows } = await pool.query("SELECT id, name, email, phone, joined_on FROM members ORDER BY name");
    return { data: rows };
  });

  // La scheda del socio: i dati, quante volte è entrato e gli ultimi 50 ingressi.
  app.get("/members/:id", async (request, reply) => {
    const id = Number(request.params.id);
    const { rows: members } = await pool.query("SELECT id, name, email, phone, joined_on FROM members WHERE id = $1", [id]);
    if (!members.length) return reply.code(404).send({ error: "not_found" });
    const { rows: [{ total }] } = await pool.query("SELECT count(*)::int AS total FROM checkins WHERE member_id = $1", [id]);
    const { rows: checkins } = await pool.query(
      "SELECT id, gate, at FROM checkins WHERE member_id = $1 ORDER BY at DESC LIMIT 50",
      [id],
    );
    return { data: { ...members[0], checkinsTotal: total, lastCheckins: checkins } };
  });

  app.post("/members", { schema: memberSchema }, async (request, reply) => {
    const { name, email, phone = null } = request.body;
    const { rows } = await pool.query(
      "INSERT INTO members (name, email, phone) VALUES ($1, $2, $3) RETURNING id, name, email, phone, joined_on",
      [name, email, phone],
    );
    return reply.code(201).send({ data: rows[0] });
  });

  app.post("/members/:id/fees", async (request, reply) => {
    const { rows } = await pool.query(
      "INSERT INTO fees (member_id, year, amount_cents) VALUES ($1, $2, $3) RETURNING id, member_id, year, amount_cents",
      [request.params.id, request.body.year, request.body.amountCents],
    );
    return reply.code(201).send({ data: rows[0] });
  });
};
