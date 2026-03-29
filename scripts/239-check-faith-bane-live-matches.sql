SELECT 
  nc_wrestler_name,
  opponent_name,
  result,
  win_type,
  status,
  weight_class,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Faith Bane'
ORDER BY created_at DESC;
