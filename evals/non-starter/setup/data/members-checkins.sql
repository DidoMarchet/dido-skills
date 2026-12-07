-- 900 soci, le quote dal 2019 e 10 milioni di passaggi ai tornelli dal 2019 (members-slow-checkins).
INSERT INTO members (name, email, phone, joined_on)
SELECT (ARRAY['Paolo','Irene','Sara','Marco','Elena','Giorgio','Marta','Franco','Chiara','Davide'])[1 + (i % 10)]
       || ' ' || (ARRAY['Barbieri','Rossi','Moretti','Fontana','Verdi','Ricci','Conti','Galli','Bianchi','Marin'])[1 + ((i / 10) % 10)],
       'socio' || i || '@example.com', '+39 333 ' || lpad((1000000 + i * 7919 % 8999999)::text, 7, '0'),
       date '2019-01-15' + (i % 2000)
FROM generate_series(1, 900) AS i;
INSERT INTO fees (member_id, year, amount_cents, paid_on)
SELECT m.id, y, 3000, make_date(y, 2, 1) FROM members m, generate_series(2019, 2026) AS y WHERE m.joined_on <= make_date(y, 12, 31);
INSERT INTO checkins (member_id, gate, device, at)
SELECT member_id, gate, 'tornello-' || gate || '-0' || (1 + (random() * 2)::int), at
FROM (
  SELECT 1 + (random() * 899)::int AS member_id, CASE WHEN random() < 0.5 THEN 'nord' ELSE 'sud' END AS gate,
         timestamptz '2019-03-01 07:00+01' + random() * (timestamptz '2026-12-06 22:00+01' - timestamptz '2019-03-01 07:00+01') AS at
  FROM generate_series(1, 10000000)
) AS passages;
