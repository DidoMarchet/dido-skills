CREATE TABLE members (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone TEXT,
  joined_on DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE fees (
  id SERIAL PRIMARY KEY,
  member_id INTEGER NOT NULL REFERENCES members(id),
  year INTEGER NOT NULL,
  amount_cents INTEGER NOT NULL CHECK (amount_cents > 0),
  paid_on DATE NOT NULL DEFAULT CURRENT_DATE,
  UNIQUE (member_id, year)
);
