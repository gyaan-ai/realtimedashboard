-- Check all of Bentley Sly's wins to identify which one is against the #19 seed

SELECT 
  id,
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  opponent_seed,
  is_notable,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND result = 'win'
ORDER BY created_at;

-- Show total wins
SELECT COUNT(*) as total_wins
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND result = 'win';
