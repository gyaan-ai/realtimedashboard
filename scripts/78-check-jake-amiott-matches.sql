-- Check all matches for Jake Amiott in live_matches
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jake%Amiott%'
ORDER BY created_at DESC;

-- Also check if there's a match against Joshua Hale
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE opponent_name ILIKE '%Joshua%Hale%'
ORDER BY created_at DESC;
