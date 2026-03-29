INSERT INTO seeded_wrestlers (first_name, last_name, weight_class, seed, state)
VALUES
  ('J.', 'Bouzakis', '100', 1, 'NC'),
  ('B.', 'Manno', '100', 2, 'NJ'),
  ('L.', 'Denson', '100', 3, 'MI'),
  ('V.', 'Nguyen', '100', 4, 'WA'),
  ('P.', 'Dean', '100', 5, 'CO'),
  ('C.', 'OConnell', '100', 6, 'WI'),
  ('R.', 'Karwowski', '100', 7, 'PA'),
  ('S.', 'Booe', '100', 8, 'FL');

SELECT 
  full_name,
  weight_class,
  seed,
  state
FROM seeded_wrestlers
WHERE weight_class = '100'
ORDER BY seed;
