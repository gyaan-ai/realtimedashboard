-- Fix Riley Paden name and ensure both WIN matches are recorded

-- Step 1: Fix name from "Laiela Paden" or "Laila Paden" to "Riley Paden"
UPDATE nc_roster
SET name = 'Riley Paden'
WHERE name IN ('Laiela Paden', 'Laila Paden') AND weight_class = '148';

-- Step 2: Update any matches with the old names
UPDATE live_matches
SET nc_wrestler_name = 'Riley Paden'
WHERE nc_wrestler_name IN ('Laiela Paden', 'Laila Paden') AND weight_class = '148';

-- Step 3: Update any win alerts with the old names
UPDATE win_alerts
SET wrestler_name = 'Riley Paden'
WHERE wrestler_name IN ('Laiela Paden', 'Laila Paden') AND weight_class = '148';

-- Step 4: Ensure Riley Paden exists in roster
INSERT INTO nc_roster (name, weight_class, wins, losses, gender, bracket_status)
SELECT 'Riley Paden', '148', 0, 0, 'Female', 'active'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Riley Paden' AND weight_class = '148'
);

-- Step 5: Add WIN match vs Givyn Dyer (4-4 VFA)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Riley Paden', '148', 'win', 'Givyn Dyer', 4, 4, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Riley Paden' 
    AND opponent_name = 'Givyn Dyer'
    AND weight_class = '148'
);

-- Step 6: Add WIN match vs Sophia Flores (9-7 VPO1)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Riley Paden', '148', 'win', 'Sophia Flores', 9, 7, 'VPO1'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Riley Paden' 
    AND opponent_name = 'Sophia Flores'
    AND weight_class = '148'
);

-- Step 7: Create win alert for Givyn Dyer win
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Riley Paden', 'Givyn Dyer', '148', 'VFA', '4-4'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Riley Paden' 
    AND opponent_name = 'Givyn Dyer'
    AND weight_class = '148'
);

-- Step 8: Create win alert for Sophia Flores win
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Riley Paden', 'Sophia Flores', '148', 'VPO1', '9-7'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Riley Paden' 
    AND opponent_name = 'Sophia Flores'
    AND weight_class = '148'
);

-- Step 9: Recalculate Riley Paden's record to 2-0
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Riley Paden' AND weight_class = '148' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Riley Paden' AND weight_class = '148' AND result = 'loss'),
  bracket_status = 'championship'
WHERE name = 'Riley Paden' AND weight_class = '148';

-- Step 10: Verify the fix
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Riley Paden' AND weight_class = '148';
