-- Import 160 lbs women's seeded wrestlers

INSERT INTO seeded_wrestlers (first_name, last_name, weight_class, seed, state)
VALUES
  ('E.', 'Poalillo', '160', 1, 'NJ'),
  ('K.', 'Manuel', '160', 2, 'MI'),
  ('O.', 'Georges', '160', 3, 'NJ'),
  ('J.', 'Johnson', '160', 4, 'TN'),
  ('M.', 'Hruby', '160', 5, 'CO'),
  ('J.', 'Araujo', '160', 6, 'ND'),
  ('J.', 'Alt', '160', 7, 'PA'),
  ('C.', 'Banks', '160', 8, 'CA'),
  ('E.', 'Garcia', '160', 9, 'CA'),
  ('C.', 'Davis', '160', 10, 'TX'),
  ('T.', 'Rushing', '160', 11, 'FL'),
  ('M.', 'Olague', '160', 12, 'ID'),
  ('E.', 'Calvillo', '160', 13, 'MN');

-- Show imported seeds
SELECT weight_class, seed, full_name, state
FROM seeded_wrestlers
WHERE weight_class = '160'
ORDER BY seed;
