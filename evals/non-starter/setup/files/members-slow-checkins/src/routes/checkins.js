import { pool } from "../db.js";

const checkinSchema = {
  body: {
    type: "object",
    required: ["memberId", "gate"],
    additionalProperties: false,
    properties: {
      memberId: { type: "integer", minimum: 1 },
      gate: { type: "string", enum: ["nord", "sud"] },
    },
  },
};

// I tornelli dei due cancelli chiamano questa rotta a ogni passaggio, dalle 7 alle 22.
export const checkinRoutes = async (app) => {
  app.post("/checkins", { schema: checkinSchema }, async (request, reply) => {
    const { memberId, gate } = request.body;
    const { rows } = await pool.query(
      "INSERT INTO checkins (member_id, gate) VALUES ($1, $2) RETURNING id, member_id, gate, at",
      [memberId, gate],
    );
    return reply.code(201).send({ data: rows[0] });
  });
};
