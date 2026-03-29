-- Check for potential duplicate matches for Lauren Samuel
-- Looking for matches with Kylee Kurszewski and Rain Scott

SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  result,
  win_type,
  nc_score,
  opponent_score,
  round,
  status,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Lauren Samuel'
  AND (opponent_name ILIKE '%Kurszewski%' OR opponent_name ILIKE '%Rain Scott%')
ORDER BY created_at DESC;

-- Show Lauren Samuel's current record
SELECT name, wins, losses, bracket_status, gender, weight_class
FROM nc_roster
WHERE name = 'Lauren Samuel';
