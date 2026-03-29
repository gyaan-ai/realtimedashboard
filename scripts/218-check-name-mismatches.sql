SELECT 
  r.name as roster_name,
  r.gender,
  r.wins,
  r.losses,
  COUNT(DISTINCT lm.id) as match_count,
  STRING_AGG(DISTINCT lm.nc_wrestler_name, ', ') as match_names
FROM nc_roster r
LEFT JOIN live_matches lm ON LOWER(lm.nc_wrestler_name) = LOWER(r.name)
WHERE r.gender = 'Male'
  AND (r.wins > 0 OR r.losses > 0)
GROUP BY r.id, r.name, r.gender, r.wins, r.losses
HAVING COUNT(DISTINCT lm.id) = 0
ORDER BY r.wins DESC, r.losses ASC
LIMIT 20;
