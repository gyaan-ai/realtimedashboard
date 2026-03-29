-- Import 124 lbs women's seeded wrestlers

INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('E.', 'Elison', 'CA', '124', 1),
  ('M.', 'James', 'CA', '124', 2),
  ('N.', 'Kalamau', 'HI', '124', 3),
  ('V.', 'Carbonaro', 'NJ', '124', 4),
  ('R.', 'Stoeser', 'SD', '124', 5),
  ('H.', 'Gonzales', 'NY', '124', 6),
  ('N.', 'Lutz', 'NV', '124', 7);

-- Show imported seeds
SELECT weight_class, seed, first_name, last_name, state, full_name
FROM seeded_wrestlers
WHERE weight_class = '124'
ORDER BY seed;
