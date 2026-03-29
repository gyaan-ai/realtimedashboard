-- Simple UPDATE using subquery to populate opponent_seed from seeded_wrestlers
UPDATE live_matches
SET opponent_seed = (
  SELECT seed
  FROM seeded_wrestlers
  WHERE LOWER(TRIM(seeded_wrestlers.full_name)) = LOWER(TRIM(live_matches.opponent_name))
  LIMIT 1
)
WHERE opponent_seed IS NULL
  AND EXISTS (
    SELECT 1
    FROM seeded_wrestlers
    WHERE LOWER(TRIM(seeded_wrestlers.full_name)) = LOWER(TRIM(live_matches.opponent_name))
  );

-- Show results
SELECT COUNT(*) as matches_updated
FROM live_matches
WHERE opponent_seed IS NOT NULL;
