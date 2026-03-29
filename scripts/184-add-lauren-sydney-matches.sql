-- Add 2 new women's matches with duplicate prevention

-- Lauren Samuel WIN vs Daisy Infante (124 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Lauren Samuel', 'Daisy Infante', 'CA', '124', 'W', 'VSU', 10, 0, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Daisy Infante' 
  AND weight_class = '124'
);

-- Create win alert for Lauren Samuel
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Lauren Samuel', 'Daisy Infante', '124', 'VSU', '10-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Daisy Infante' 
  AND weight_class = '124'
);

-- Sydney Mark WIN vs Nevaeh Colon (118 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Sydney Mark', 'Nevaeh Colon', 'PA', '118', 'W', 'VFA', 4, 4, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Nevaeh Colon' 
  AND weight_class = '118'
);

-- Create win alert for Sydney Mark
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Sydney Mark', 'Nevaeh Colon', '118', 'VFA', '4-4'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Nevaeh Colon' 
  AND weight_class = '118'
);

-- Recalculate records for both wrestlers
UPDATE nc_roster r
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches m 
    WHERE m.nc_wrestler_name = r.name 
    AND m.weight_class = r.weight_class 
    AND m.result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches m 
    WHERE m.nc_wrestler_name = r.name 
    AND m.weight_class = r.weight_class 
    AND m.result = 'L'
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches m 
      WHERE m.nc_wrestler_name = r.name 
      AND m.weight_class = r.weight_class 
      AND m.result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE r.name IN ('Lauren Samuel', 'Sydney Mark')
AND r.gender = 'Female';

-- Display updated records
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Lauren Samuel', 'Sydney Mark')
AND gender = 'Female'
ORDER BY name;
