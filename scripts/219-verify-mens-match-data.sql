SELECT 
  COUNT(*) as total_mens_matches,
  COUNT(DISTINCT nc_wrestler_name) as unique_wrestlers_with_matches,
  COUNT(CASE WHEN result IN ('W', 'win') THEN 1 END) as total_wins,
  COUNT(CASE WHEN result IN ('L', 'loss') THEN 1 END) as total_losses,
  COUNT(CASE WHEN status = 'completed' THEN 1 END) as completed_matches
FROM live_matches
WHERE nc_wrestler_name IN (
  SELECT name FROM nc_roster WHERE gender = 'Male'
);

-- Show sample of recent men's matches
SELECT 
  nc_wrestler_name,
  opponent_name,
  result,
  status,
  round,
  created_at
FROM live_matches
WHERE nc_wrestler_name IN (
  SELECT name FROM nc_roster WHERE gender = 'Male'
)
ORDER BY created_at DESC
LIMIT 20;
