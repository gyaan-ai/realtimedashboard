-- Check if we have any wins against seeded opponents
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  CONCAT(nc_score, '-', opponent_score) as score,
  created_at
FROM live_matches
WHERE result = 'win' 
  AND opponent_seed IS NOT NULL 
  AND opponent_seed > 0
ORDER BY opponent_seed ASC, created_at DESC;

-- Also check all wins to see opponent_seed distribution
SELECT 
  COUNT(*) as total_wins,
  COUNT(CASE WHEN opponent_seed IS NOT NULL AND opponent_seed > 0 THEN 1 END) as seeded_wins,
  COUNT(CASE WHEN opponent_seed IS NULL OR opponent_seed = 0 THEN 1 END) as non_seeded_wins
FROM live_matches
WHERE result = 'win';

-- Check if Gabe Rogers' win had a seed
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  CONCAT(nc_score, '-', opponent_score) as score
FROM live_matches
WHERE nc_wrestler_name ILIKE '%gabe%rogers%' 
  AND result = 'win'
ORDER BY created_at DESC
LIMIT 5;
