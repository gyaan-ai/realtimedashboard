-- Check roster for wrestlers and add missing matches

-- Check if wrestlers exist
SELECT name, weight_class, wins, losses, bracket_status, gender
FROM nc_roster
WHERE name IN ('Emma Yopp', 'Casey Yopp', 'Casey Dixon', 'Savada Dixon', 'Amelia Pranka', 'Michalis Pranka', 'Laila Paden', 'Riley Paden')
  AND gender = 'Female'
ORDER BY name;

-- Removed ON CONFLICT clauses since no unique constraint exists
-- Add Emma Yopp if doesn't exist (160 lbs)
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender, notable_win_count)
SELECT 'Emma Yopp', '160', 0, 0, 'active', 'Female', 0
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Emma Yopp' AND weight_class = '160');

-- Add Casey Dixon if doesn't exist (160 lbs)
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender, notable_win_count)
SELECT 'Casey Dixon', '160', 0, 0, 'active', 'Female', 0
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Casey Dixon' AND weight_class = '160');

-- Add Amelia Pranka if doesn't exist (148 lbs)
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender, notable_win_count)
SELECT 'Amelia Pranka', '148', 0, 0, 'active', 'Female', 0
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Amelia Pranka' AND weight_class = '148');

-- Add Laila Paden if doesn't exist at 148 lbs
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender, notable_win_count)
SELECT 'Laila Paden', '148', 0, 0, 'active', 'Female', 0
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Laila Paden' AND weight_class = '148');

-- Add Emma Yopp's loss to Matilda Hruby
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Emma Yopp', '160', 'loss', 'Matilda Hruby', 'CO', 0, 2, 'VFA', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Emma Yopp' 
    AND opponent_name = 'Matilda Hruby'
    AND weight_class = '160'
);

-- Add Casey Dixon's loss to Esperanza Calvillo
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Casey Dixon', '160', 'loss', 'Esperanza Calvillo', 'MN', 0, 10, 'VSU', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Casey Dixon' 
    AND opponent_name = 'Esperanza Calvillo'
    AND weight_class = '160'
);

-- Add Amelia Pranka's loss to Belicia Manuel
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Amelia Pranka', '148', 'loss', 'Belicia Manuel', 'MI', 2, 12, 'VSU1', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Amelia Pranka' 
    AND opponent_name = 'Belicia Manuel'
    AND weight_class = '148'
);

-- Add Laila Paden's win vs Givyn Dyer
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Laila Paden', '148', 'win', 'Givyn Dyer', 'SC', 4, 4, 'VFA', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Laila Paden' 
    AND opponent_name = 'Givyn Dyer'
    AND weight_class = '148'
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
WHERE name IN ('Emma Yopp', 'Casey Dixon', 'Amelia Pranka', 'Laila Paden');

-- Show final results
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Emma Yopp', 'Casey Dixon', 'Amelia Pranka', 'Laila Paden')
ORDER BY name;
