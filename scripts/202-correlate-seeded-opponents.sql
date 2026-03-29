-- Automatically populate opponent_seed by matching opponent names with ranked_wrestlers table
-- This will find all matches where the opponent was a seeded wrestler

UPDATE live_matches lm
SET opponent_seed = rw."rank"
FROM ranked_wrestlers rw
WHERE LOWER(TRIM(lm.opponent_name)) = LOWER(TRIM(rw.name))
  AND lm.opponent_seed IS NULL;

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
