SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Cael%Dunn%'
ORDER BY created_at DESC;

-- Check ALL matches with seeded opponents
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  score
FROM live_matches
WHERE opponent_seed IS NOT NULL AND opponent_seed > 0
ORDER BY opponent_seed DESC;

-- Count total seeded opponent matches
SELECT 
  COUNT(*) as total_seeded_matches,
  COUNT(CASE WHEN result = 'win' THEN 1 END) as seeded_wins,
  COUNT(CASE WHEN result = 'loss' THEN 1 END) as seeded_losses
FROM live_matches
WHERE opponent_seed IS NOT NULL AND opponent_seed > 0;
