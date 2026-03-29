-- Updated to use correct column names from live_matches table
SELECT 
  id,
  nc_wrestler_name,
  weight_class,
  result,
  opponent_name,
  opponent_state,
  nc_score,
  opponent_score,
  win_type,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Sydney Mark%'
  AND weight_class = '118'
ORDER BY created_at DESC;
