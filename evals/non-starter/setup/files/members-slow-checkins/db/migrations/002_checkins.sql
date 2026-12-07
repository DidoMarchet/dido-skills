-- Gli ingressi al parco: un tornello per cancello scrive ogni passaggio di un socio.
CREATE TABLE checkins (
  id BIGSERIAL PRIMARY KEY,
  member_id INTEGER NOT NULL REFERENCES members(id),
  gate TEXT NOT NULL CHECK (gate IN ('nord', 'sud')),
  device TEXT NOT NULL DEFAULT 'tornello',
  at TIMESTAMPTZ NOT NULL DEFAULT now()
);
