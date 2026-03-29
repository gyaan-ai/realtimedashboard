INSERT INTO seeded_wrestlers (first_name, last_name, weight_class, seed, state)
VALUES
  ('J.', 'Bouzakis', '106', 1, 'NC'),
  ('B.', 'Manno', '106', 2, 'NJ'),
  ('L.', 'Denson', '106', 3, 'MI'),
  ('V.', 'Nguyen', '106', 4, 'WA'),
  ('P.', 'Dean', '106', 5, 'CO'),
  ('C.', 'OConnell', '106', 6, 'WI'),
  ('R.', 'Karwowski', '106', 7, 'PA'),
  ('S.', 'Booe', '106', 8, 'FL');

SELECT 
  full_name,
  weight_class,
  seed,
  state
FROM seeded_wrestlers
WHERE weight_class = '106'
ORDER BY seed;
