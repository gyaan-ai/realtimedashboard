SELECT 
  nc_wrestler_name,
  result,
  opponent_name,
  nc_score,
  opponent_score,
  win_type,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Cael Dunn'
ORDER BY created_at;

-- Also show his current record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Cael Dunn';
