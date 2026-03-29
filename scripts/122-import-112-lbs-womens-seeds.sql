-- Updated to include all 8 seeded wrestlers instead of 5
INSERT INTO seeded_wrestlers (first_name, last_name, weight_class, seed, state)
VALUES
  ('M.', 'Turner', '112', 1, 'IL'),
  ('A.', 'Gutierrez', '112', 2, 'CA'),
  ('M.', 'Solomom', '112', 3, 'PA'),
  ('I.', 'Kaplan', '112', 4, 'IN'),
  ('A.', 'Gonzalez', '112', 5, 'FL'),
  ('K.', 'Evans', '112', 6, 'MO'),
  ('J.', 'Cuevas', '112', 7, 'CO'),
  ('A.', 'Montiel', '112', 8, 'WA');

SELECT 
  full_name,
  weight_class,
  seed,
  state
FROM seeded_wrestlers
WHERE weight_class = '112'
ORDER BY seed;
