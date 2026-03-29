-- Check what result values actually exist in live_matches
SELECT 
  result,
  COUNT(*) as count,
  COUNT(DISTINCT nc_wrestler_name) as unique_wrestlers
FROM live_matches
WHERE nc_wrestler_name IN (
  SELECT name FROM nc_roster WHERE gender = 'Male'
)
GROUP BY result
ORDER BY count DESC;
