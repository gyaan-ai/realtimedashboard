-- Check if Pickett is in seeded_wrestlers with seed #21

SELECT 
  full_name,
  weight_class,
  seed,
  school,
  state
FROM seeded_wrestlers
WHERE full_name ILIKE '%Pickett%'
ORDER BY weight_class, seed;
