-- Find opponent names in live_matches that don't have seeds but might match seeded wrestlers

-- Show opponents without seeds that might match by last name
SELECT DISTINCT
  lm.opponent_name as match_opponent_name,
  sw.full_name as seeded_wrestler_name,
  sw.seed,
  sw.weight_class,
  lm.nc_wrestler_name as nc_wrestler
FROM live_matches lm
LEFT JOIN seeded_wrestlers sw ON (
  -- Try exact match first
  LOWER(lm.opponent_name) = LOWER(sw.full_name)
  OR LOWER(lm.opponent_name) = LOWER(sw.last_name)
  -- Try last name match
  OR LOWER(lm.opponent_name) LIKE '%' || LOWER(sw.last_name) || '%'
  OR LOWER(sw.full_name) LIKE '%' || LOWER(lm.opponent_name) || '%'
)
WHERE lm.opponent_seed IS NULL
  AND sw.seed IS NOT NULL
ORDER BY lm.nc_wrestler_name, sw.seed;

-- Count how many matches are missing seed data
SELECT 
  COUNT(*) as total_matches_without_seeds,
  COUNT(DISTINCT lm.opponent_name) as unique_opponents_without_seeds
FROM live_matches lm
WHERE lm.opponent_seed IS NULL
  AND lm.opponent_name IS NOT NULL
  AND lm.opponent_name != 'BYE';
