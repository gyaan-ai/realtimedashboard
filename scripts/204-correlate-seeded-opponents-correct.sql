-- Correlate opponent names with seeded_wrestlers table to populate opponent_seed
-- This matches opponent names from live_matches with the seeded_wrestlers table

-- First, update from seeded_wrestlers table (has actual seed numbers)
UPDATE live_matches
SET opponent_seed = (
  SELECT seed
  FROM seeded_wrestlers
  WHERE LOWER(seeded_wrestlers.full_name) = LOWER(live_matches.opponent_name)
    OR LOWER(seeded_wrestlers.last_name) = LOWER(live_matches.opponent_name)
  LIMIT 1
)
WHERE opponent_seed IS NULL
  AND EXISTS (
    SELECT 1
    FROM seeded_wrestlers
    WHERE LOWER(seeded_wrestlers.full_name) = LOWER(live_matches.opponent_name)
      OR LOWER(seeded_wrestlers.last_name) = LOWER(live_matches.opponent_name)
  );

-- Show results
SELECT 
  COUNT(*) as total_matches_with_seeds,
  COUNT(DISTINCT nc_wrestler_name) as wrestlers_with_seeded_opponents
FROM live_matches
WHERE opponent_seed IS NOT NULL;

-- Show some examples
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  result,
  round
FROM live_matches
WHERE opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed
LIMIT 20;
