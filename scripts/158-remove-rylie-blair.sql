-- Remove Rylie Blair from roster and all associated records

-- Delete win alerts for Rylie Blair
DELETE FROM win_alerts 
WHERE wrestler_name = 'Rylie Blair';

-- Delete matches for Rylie Blair
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Rylie Blair';

-- Delete from roster
DELETE FROM nc_roster 
WHERE name = 'Rylie Blair';

-- Verify deletion
SELECT 
  name,
  weight_class,
  wins,
  losses
FROM nc_roster
WHERE name ILIKE '%blair%'
ORDER BY name;
