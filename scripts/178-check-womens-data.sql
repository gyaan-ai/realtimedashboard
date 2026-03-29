-- Check women's data in database

-- Check if women wrestlers exist and their gender field
SELECT 
  name,
  weight_class,
  gender,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE gender = 'Female'
ORDER BY weight_class, name
LIMIT 20;

-- Also check if any have 'women' instead of 'Female'
SELECT 
  name,
  weight_class,
  gender,
  wins,
  losses
FROM nc_roster
WHERE gender = 'women'
LIMIT 10;

-- Check if women's matches exist
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  nc_score,
  opponent_score
FROM live_matches
WHERE nc_wrestler_id IN (
  SELECT id FROM nc_roster WHERE gender IN ('Female', 'women')
)
LIMIT 20;

-- Count total women wrestlers and matches
SELECT 
  (SELECT COUNT(*) FROM nc_roster WHERE gender = 'Female') as female_wrestlers,
  (SELECT COUNT(*) FROM nc_roster WHERE gender = 'women') as women_wrestlers,
  (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id IN (
    SELECT id FROM nc_roster WHERE gender IN ('Female', 'women')
  )) as women_matches;
