-- Import 138 lbs women's seeded wrestlers

INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('T.', 'Fernandez', 'MD', '138', 1),
  ('N.', 'Akpan', 'MN', '138', 2),
  ('M.', 'Lucio', 'AZ', '138', 3),
  ('G.', 'Garbuzovas', 'GA', '138', 4),
  ('K.', 'Sebert', 'TX', '138', 5),
  ('E.', 'Delling', 'MO', '138', 6),
  ('C.', 'Williams', 'OK', '138', 7),
  ('G.', 'Good', 'UT', '138', 8),
  ('V.', 'Gitke', 'CO', '138', 9),
  ('C.', 'Ceshker', 'WI', '138', 10),
  ('J.', 'Parker', 'TX', '138', 11),
  ('M.', 'Mantanona', 'CA', '138', 12);

-- Show imported seeds
SELECT weight_class, seed, full_name, state
FROM seeded_wrestlers
WHERE weight_class = '138'
ORDER BY seed;
