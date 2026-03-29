-- Set status='completed' for ALL men's matches so they show in wrestler dropdowns
UPDATE live_matches
SET status = 'completed'
WHERE nc_wrestler_name IN (
  SELECT name 
  FROM nc_roster 
  WHERE gender = 'Male'
)
AND (status IS NULL OR status != 'completed');

-- Show how many were updated
SELECT 
  COUNT(*) as matches_updated,
  COUNT(DISTINCT nc_wrestler_name) as wrestlers_affected
FROM live_matches
WHERE nc_wrestler_name IN (
  SELECT name 
  FROM nc_roster 
  WHERE gender = 'Male'
)
AND status = 'completed';
