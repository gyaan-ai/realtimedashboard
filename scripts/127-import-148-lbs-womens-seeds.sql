-- Import 148 lbs women's seeded wrestlers

INSERT INTO seeded_wrestlers (first_name, last_name, state, weight_class, seed)
VALUES
  ('V.', 'Lasure', 'PA', '148', 1),
  ('E.', 'Skrocki', 'IA', '148', 2),
  ('G.', 'Joyce', 'KS', '148', 3),
  ('R.', 'Hickey', 'CO', '148', 4),
  ('G.', 'Brus', 'IA', '148', 5),
  ('A.', 'Briggs', 'FL', '148', 6),
  ('L.', 'Risler', 'WI', '148', 7),
  ('K.', 'Tsarni', 'MD', '148', 8),
  ('F.', 'Bane', 'NC', '148', 9),
  ('K.', 'Tibbs', 'OH', '148', 10),
  ('A.', 'Rogotzke', 'MN', '148', 11),
  ('B.', 'Manuel', 'MI', '148', 12),
  ('D.', 'Collins', 'WI', '148', 13);

-- Show imported seeds
SELECT 
  seed,
  full_name,
  state,
  weight_class
FROM seeded_wrestlers
WHERE weight_class = '148'
ORDER BY seed;
