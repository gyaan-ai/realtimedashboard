-- Add 2 women's matches: Claire Ballard and Lilyann Blair

-- Check and add Claire Ballard (124 lbs)
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Claire Ballard', '124', 0, 1, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name ILIKE 'Claire Ballard' AND weight_class = '124'
);

-- Check and add Lilyann Blair (132 lbs) - note: we may have "Rylie Blair" in roster
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Lilyann Blair', '132', 0, 1, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name ILIKE 'Lilyann Blair' AND weight_class = '132'
);

-- Add Claire Ballard's match (LOSS to Epenesa Elison)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Claire Ballard', '124', 'loss', 'Epenesa Elison', 'CA', 0, 10, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Claire Ballard' 
  AND opponent_name = 'Epenesa Elison'
  AND weight_class = '124'
);

-- Add Lilyann Blair's match (LOSS to Landri Vongonten)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Lilyann Blair', '132', 'loss', 'Landri Vongonten', 'TX', 0, 4, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lilyann Blair' 
  AND opponent_name = 'Landri Vongonten'
  AND weight_class = '132'
);

-- Recalculate records
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN ('Claire Ballard', 'Lilyann Blair');

-- Show results
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Claire Ballard', 'Lilyann Blair')
ORDER BY name;
