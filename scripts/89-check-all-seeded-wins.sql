-- Check Cael Dunn's matches to see if #3 seed win was captured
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
WHERE nc_wrestler_name = 'Cael Dunn'
ORDER BY created_at DESC;

-- Check Aaron Ellison's matches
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
WHERE nc_wrestler_name = 'Aaron Ellison'
ORDER BY created_at DESC;

-- Check ALL matches with seeded opponents (opponent_seed IS NOT NULL)
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  score,
  created_at
FROM live_matches
WHERE opponent_seed IS NOT NULL
ORDER BY opponent_seed ASC;

-- Count total seeded opponent matches
SELECT 
  COUNT(*) as total_seeded_matches,
  COUNT(CASE WHEN result = 'win' THEN 1 END) as seeded_wins,
  COUNT(CASE WHEN result = 'loss' THEN 1 END) as seeded_losses
FROM live_matches
WHERE opponent_seed IS NOT NULL;
