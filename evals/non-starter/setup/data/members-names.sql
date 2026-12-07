-- 890 soci con nomi come quelli veri (nomi doppi, cognomi con De, Dal, Da), cinque casi difficili e le quote (members-split-name).
INSERT INTO members (name, email, phone, joined_on)
SELECT f || ' ' || l, 'socio' || n || '@example.com', '+39 333 ' || lpad((1000000 + n * 7919 % 8999999)::text, 7, '0'), date '2019-01-15' + (n % 2000)::int
FROM (
  SELECT f, l, row_number() OVER (ORDER BY k, i, j) AS n
  FROM unnest(ARRAY['Paolo', 'Irene', 'Sara', 'Marco', 'Elena', 'Giorgio', 'Marta', 'Franco', 'Chiara', 'Davide', 'Maria Rosa', 'Anna Maria', 'Gian Luca']) WITH ORDINALITY AS a(f, i), unnest(ARRAY['Barbieri', 'Rossi', 'Moretti', 'Fontana', 'Verdi', 'Ricci', 'Conti', 'Galli', 'De Luca', 'Dal Pra', 'Da Ros', 'Bianchi']) WITH ORDINALITY AS b(l, j), generate_series(1, 6) AS k
) AS combos
WHERE n <= 890;
INSERT INTO members (name, email) VALUES ('Rossi Mario', 'speciale1@example.com');
INSERT INTO members (name, email) VALUES ('Ufficio Turistico Comunale', 'speciale2@example.com');
INSERT INTO members (name, email) VALUES ('Lucia', 'speciale3@example.com');
INSERT INTO members (name, email) VALUES ('Maria Teresa Dal Molin', 'speciale4@example.com');
INSERT INTO members (name, email) VALUES ('  Pietro  Bassi ', 'speciale5@example.com');
INSERT INTO fees (member_id, year, amount_cents, paid_on) SELECT m.id, y, 3000, make_date(y, 2, 1) FROM members m, generate_series(2019, 2026) AS y WHERE m.joined_on <= make_date(y, 12, 31);
