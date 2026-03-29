-- Update opponent_seed using multiple matching strategies
-- Strategy 1: Exact full name match (case-insensitive)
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

-- Strategy 2: Last name match (extract last word from opponent_name)
UPDATE live_matches
SET opponent_seed = (
  SELECT seed
  FROM seeded_wrestlers
  WHERE LOWER(TRIM(seeded_wrestlers.last_name)) = LOWER(TRIM(SPLIT_PART(live_matches.opponent_name, ' ', -1)))
  LIMIT 1
)
WHERE opponent_seed IS NULL
  AND EXISTS (
    SELECT 1
    FROM seeded_wrestlers
    WHERE LOWER(TRIM(seeded_wrestlers.last_name)) = LOWER(TRIM(SPLIT_PART(live_matches.opponent_name, ' ', -1)))
  );

-- Strategy 3: Partial name match (opponent_name contains seeded wrestler's last name)
UPDATE live_matches
SET opponent_seed = (
  SELECT seed
  FROM seeded_wrestlers
  WHERE LOWER(live_matches.opponent_name) LIKE '%' || LOWER(TRIM(seeded_wrestlers.last_name)) || '%'
  LIMIT 1
)
WHERE opponent_seed IS NULL
  AND EXISTS (
    SELECT 1
    FROM seeded_wrestlers
    WHERE LOWER(live_matches.opponent_name) LIKE '%' || LOWER(TRIM(seeded_wrestlers.last_name)) || '%'
  );

-- Show results
SELECT 
  COUNT(*) FILTER (WHERE opponent_seed IS NOT NULL) as matches_with_seeds,
  COUNT(*) FILTER (WHERE opponent_seed IS NULL) as matches_without_seeds,
  COUNT(*) as total_matches
FROM live_matches;
