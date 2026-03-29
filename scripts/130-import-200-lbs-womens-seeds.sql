-- Import 200 lbs women's seeded wrestlers
INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('M.', 'Cienega', 'WA', '200', 1),
  ('R.', 'Adolphe', 'IN', '200', 2),
  ('C.', 'Hattala', 'PA', '200', 3),
  ('H.', 'Spears', 'MI', '200', 4),
  ('C.', 'Anderson', 'ND', '200', 5),
  ('E.', 'Tellez', 'PA', '200', 6);

-- Show imported seeds
SELECT weight_class, seed, full_name, state
FROM seeded_wrestlers
WHERE weight_class = '200'
ORDER BY seed;
