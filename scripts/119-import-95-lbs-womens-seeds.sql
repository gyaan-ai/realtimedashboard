-- Import 95 lbs women's seeds into seeded_wrestlers table
-- Only imports wrestlers with actual seed numbers (1-8), skips unseeded wrestlers
-- Using first_name and last_name instead of full_name (which is generated)

INSERT INTO seeded_wrestlers (first_name, last_name, weight_class, seed, state)
VALUES
  ('J.', 'Gutierrez', '95', 1, 'CO'),
  ('O.', 'Hernandez', '95', 2, 'OR'),
  ('L.', 'Breeden', '95', 3, 'MO'),
  ('F.', 'Gusfa', '95', 4, 'NJ'),
  ('B.', 'Henry', '95', 5, 'PA'),
  ('A.', 'Peterson', '95', 6, 'IA'),
  ('L.', 'Enos', '95', 7, 'IL'),
  ('K.', 'Rowles', '95', 8, 'IN');

-- Show imported seeds
SELECT 
  full_name,
  weight_class,
  seed,
  state
FROM seeded_wrestlers
WHERE weight_class = '95'
ORDER BY seed;
