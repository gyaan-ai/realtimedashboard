-- Import 175 lbs women's seeded wrestlers

INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('S.', 'Pulk', 'MN', '175', 1),
  ('C.', 'Okocha', 'VA', '175', 2),
  ('A.', 'Penley', 'IL', '175', 3),
  ('L.', 'Hustoles', 'TX', '175', 4),
  ('B.', 'Snyder', 'PA', '175', 5),
  ('S.', 'Ripka', 'PA', '175', 6),
  ('K.', 'Richardson', 'MI', '175', 7),
  ('R.', 'LaFlamme', 'PA', '175', 8),
  ('M.', 'Vasser', 'SC', '175', 9);

-- Show imported seeds
SELECT weight_class, seed, full_name, state
FROM seeded_wrestlers
WHERE weight_class = '175'
ORDER BY seed;
