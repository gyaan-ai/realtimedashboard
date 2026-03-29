-- Automatically populate opponent_seed by matching opponent names with ranked_wrestlers table
-- Using subquery approach to avoid reserved keyword issues

UPDATE live_matches
SET opponent_seed = (
  SELECT "rank"
  FROM ranked_wrestlers
  WHERE LOWER(TRIM(ranked_wrestlers.name)) = LOWER(TRIM(live_matches.opponent_name))
  LIMIT 1
)
WHERE opponent_seed IS NULL
  AND EXISTS (
    SELECT 1
    FROM ranked_wrestlers
    WHERE LOWER(TRIM(ranked_wrestlers.name)) = LOWER(TRIM(live_matches.opponent_name))
  );

-- Show results
SELECT 
  'Seeded opponent matches updated' as status,
  COUNT(*) as matches_updated
FROM live_matches
WHERE opponent_seed IS NOT NULL;

-- Show breakdown by gender
SELECT 
  CASE 
    WHEN nc_wrestler_name IN (SELECT name FROM nc_roster WHERE gender = 'M') THEN 'Men'
    WHEN nc_wrestler_name IN (SELECT name FROM nc_roster WHERE gender = 'W') THEN 'Women'
    ELSE 'Unknown'
  END as gender,
  COUNT(*) as seeded_wins
FROM live_matches
WHERE opponent_seed IS NOT NULL
  AND result = 'W'
GROUP BY gender;
