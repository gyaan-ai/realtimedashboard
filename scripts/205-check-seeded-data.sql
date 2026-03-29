-- Check what seeded wrestlers we have and what matches need updating
SELECT 
  'Seeded Wrestlers' as table_name,
  COUNT(*) as count
FROM seeded_wrestlers

UNION ALL

SELECT 
  'Matches without seed data' as table_name,
  COUNT(*) as count
FROM live_matches
WHERE opponent_seed IS NULL;

-- Show sample of seeded wrestlers
SELECT full_name, seed, weight_class
FROM seeded_wrestlers
ORDER BY seed
LIMIT 10;

-- Show sample matches that need seed data
SELECT nc_wrestler_name, opponent_name, weight_class
FROM live_matches
WHERE opponent_seed IS NULL
LIMIT 10;
