-- Check all of Bentley Sly's matches to see their current result values
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  round,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
ORDER BY created_at;
