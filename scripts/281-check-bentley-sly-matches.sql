-- Check Bentley Sly's actual match data to see why opponent_seed isn't updating

SELECT 
  id,
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type,
  weight_class
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND weight_class = '150'
ORDER BY id;
