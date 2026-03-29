-- Validate seed data in both seeded_wrestlers and ranked_wrestlers tables
-- This shows all seeded opponents that the system can automatically match

-- Check seeded_wrestlers table (has 'seed' column)
SELECT 
  'seeded_wrestlers' as source_table,
  weight_class,
  full_name as name,
  seed,
  state,
  school
FROM seeded_wrestlers
WHERE seed IS NOT NULL
ORDER BY 
  CAST(weight_class AS INTEGER),
  seed;

-- Check ranked_wrestlers table (has 'ranking' column)
SELECT 
  'ranked_wrestlers' as source_table,
  weight_class,
  name,
  ranking as seed,
  state,
  team as school
FROM ranked_wrestlers
WHERE ranking IS NOT NULL
ORDER BY 
  CAST(weight_class AS INTEGER),
  ranking;

-- Count by weight class in seeded_wrestlers
SELECT 
  'seeded_wrestlers' as source,
  weight_class,
  COUNT(*) as seeded_wrestlers
FROM seeded_wrestlers
WHERE seed IS NOT NULL
GROUP BY weight_class
ORDER BY CAST(weight_class AS INTEGER);

-- Count by weight class in ranked_wrestlers
SELECT 
  'ranked_wrestlers' as source,
  weight_class,
  COUNT(*) as seeded_wrestlers
FROM ranked_wrestlers
WHERE ranking IS NOT NULL
GROUP BY weight_class
ORDER BY CAST(weight_class AS INTEGER);

-- Total counts
SELECT 
  'seeded_wrestlers' as source,
  COUNT(*) as total_seeded_wrestlers,
  COUNT(DISTINCT weight_class) as weight_classes_with_seeds
FROM seeded_wrestlers
WHERE seed IS NOT NULL
UNION ALL
SELECT 
  'ranked_wrestlers' as source,
  COUNT(*) as total_seeded_wrestlers,
  COUNT(DISTINCT weight_class) as weight_classes_with_seeds
FROM ranked_wrestlers
WHERE ranking IS NOT NULL;
