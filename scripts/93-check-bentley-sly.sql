SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  is_notable
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Bentley%Sly%'
ORDER BY created_at DESC;

-- Check if Bentley Sly exists in roster
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name ILIKE '%Bentley%Sly%';
