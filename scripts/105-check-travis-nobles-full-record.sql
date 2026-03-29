-- Check Travis Nobles' complete record and all matches

-- Show current roster entry
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  (wins + losses) as total_matches
FROM nc_roster
WHERE name = 'Travis Nobles';

-- Show all matches
SELECT 
  nc_wrestler_name,
  opponent_name,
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

-- Summary
SELECT 
  'Total matches in live_matches' as metric,
  COUNT(*) as count
FROM live_matches
WHERE nc_wrestler_name = 'Travis Nobles';
