-- Check all matches for Travis Nobles
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  opponent_seed,
  status,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Travis Nobles'
ORDER BY created_at;

-- Check Travis Nobles' current record in nc_roster
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name = 'Travis Nobles';
