-- Merge duplicate wrestler entries by deleting empty duplicates and keeping entries with matches

-- Delete duplicates for each wrestler (keep the one with matches, delete the empty one)

-- 1. Aydelynn Collins (138)
DELETE FROM nc_roster 
WHERE id IN (
  SELECT id FROM nc_roster 
  WHERE name = 'Aydelynn Collins' AND weight_class = '138'
  ORDER BY (wins + losses) ASC, created_at DESC
  LIMIT (SELECT COUNT(*) - 1 FROM nc_roster WHERE name = 'Aydelynn Collins' AND weight_class = '138')
);

-- 2. Amelia Pranka (148)
DELETE FROM nc_roster 
WHERE id IN (
  SELECT id FROM nc_roster 
  WHERE name = 'Amelia Pranka' AND weight_class = '148'
  ORDER BY (wins + losses) ASC, created_at DESC
  LIMIT (SELECT COUNT(*) - 1 FROM nc_roster WHERE name = 'Amelia Pranka' AND weight_class = '148')
);

-- 3. Casey Dixon (160)
DELETE FROM nc_roster 
WHERE id IN (
  SELECT id FROM nc_roster 
  WHERE name = 'Casey Dixon' AND weight_class = '160'
  ORDER BY (wins + losses) ASC, created_at DESC
  LIMIT (SELECT COUNT(*) - 1 FROM nc_roster WHERE name = 'Casey Dixon' AND weight_class = '160')
);

-- 4. Emma Yopp (160)
DELETE FROM nc_roster 
WHERE id IN (
  SELECT id FROM nc_roster 
  WHERE name = 'Emma Yopp' AND weight_class = '160'
  ORDER BY (wins + losses) ASC, created_at DESC
  LIMIT (SELECT COUNT(*) - 1 FROM nc_roster WHERE name = 'Emma Yopp' AND weight_class = '160')
);

-- 5. Kelly McCarthy (160)
DELETE FROM nc_roster 
WHERE id IN (
  SELECT id FROM nc_roster 
  WHERE name = 'Kelly McCarthy' AND weight_class = '160'
  ORDER BY (wins + losses) ASC, created_at DESC
  LIMIT (SELECT COUNT(*) - 1 FROM nc_roster WHERE name = 'Kelly McCarthy' AND weight_class = '160')
);

-- Recalculate records for all affected wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN ('Aydelynn Collins', 'Amelia Pranka', 'Casey Dixon', 'Emma Yopp', 'Kelly McCarthy', 'Laila Tellez', 'Savada Kitchen');

-- Show final results
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Aydelynn Collins', 'Amelia Pranka', 'Casey Dixon', 'Emma Yopp', 'Kelly McCarthy', 'Laila Tellez', 'Savada Kitchen')
ORDER BY name;
