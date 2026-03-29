-- Check if Tye Johnson or Sammy Gantt have any matches with name variations
SELECT 
  nc_wrestler_name,
  opponent_name,
  result,
  status,
  round,
  created_at
FROM live_matches
WHERE 
  nc_wrestler_name ILIKE '%tye%' 
  OR nc_wrestler_name ILIKE '%johnson%'
  OR nc_wrestler_name ILIKE '%sammy%'
  OR nc_wrestler_name ILIKE '%gantt%'
  OR nc_wrestler_name ILIKE '%samuel%'
ORDER BY nc_wrestler_name, created_at DESC;
