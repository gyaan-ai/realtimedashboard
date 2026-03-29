-- Updated weight class from 118 to 124 lbs
-- Import 124 lbs women's seeded wrestlers (seeds 1-11)

INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('T.', 'McGowan', 'NJ', '124', 1),
  ('C.', 'Frank', 'MI', '124', 2),
  ('M.', 'Carder', 'OH', '124', 3),
  ('M.', 'Sharp', 'NJ', '124', 4),
  ('W.', 'West', 'WA', '124', 5),
  ('L.', 'Hetzer', 'OH', '124', 6),
  ('K.', 'Haynie', 'FL', '124', 7),
  ('C.', 'Elliott', 'FL', '124', 8),
  ('O.', 'Kearns', 'PA', '124', 9),
  ('M.', 'Graham', 'PA', '124', 10),
  ('V.', 'Diaz', 'IA', '124', 11);

-- Show imported seeds
SELECT first_name, last_name, state, weight_class, seed
FROM seeded_wrestlers
WHERE weight_class = '124'
ORDER BY seed;
