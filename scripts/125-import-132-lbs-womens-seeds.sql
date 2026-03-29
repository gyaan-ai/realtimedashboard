-- Import 132 lbs women's seeded wrestlers

INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('L.', 'VonGonten', 'TX', '132', 1),
  ('C.', 'McNulty', 'MA', '132', 2),
  ('K.', 'Doughty', 'CO', '132', 3),
  ('C.', 'Hilton', 'TN', '132', 4),
  ('C.', 'Wehry', 'MN', '132', 5),
  ('N.', 'Ghaffar', 'IN', '132', 6),
  ('A.', 'Strayer', 'IN', '132', 7),
  ('B.', 'Perez', 'AZ', '132', 8),
  ('W.', 'White', 'FL', '132', 9),
  ('E.', 'Grimes', 'PA', '132', 10),
  ('J.', 'Hernandez', 'NY', '132', 11),
  ('S.', 'Slaughter', 'VA', '132', 12),
  ('L.', 'Cooper', 'IA', '132', 13),
  ('I.', 'Crawford', 'NC', '132', 14),
  ('E.', 'Chacon', 'AZ', '132', 15),
  ('K.', 'Lyons', 'NE', '132', 16);

-- Show imported seeds
SELECT weight_class, seed, full_name, state
FROM seeded_wrestlers
WHERE weight_class = '132'
ORDER BY seed;
