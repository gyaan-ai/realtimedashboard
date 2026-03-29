INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Isabella Hernandez', 'Naima Ghaffar', 'IN', '132', 'L', 'VPO1', 1, 5, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Isabella Hernandez' 
  AND opponent_name = 'Naima Ghaffar' 
  AND weight_class = '132'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Averi Baisley', 'Julianna Hernandez', 'NY', '132', 'L', 'VFA', 0, 4, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Averi Baisley' 
  AND opponent_name = 'Julianna Hernandez' 
  AND weight_class = '132'
);

-- Recalculate Isabella Hernandez record (should be 2-2 after this loss)
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND result = 'L'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND result = 'L') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Isabella Hernandez' AND weight_class = '132';

-- Recalculate Averi Baisley record (should be 1-3 after this loss, eliminated)
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Averi Baisley' AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Averi Baisley' AND result = 'L'),
  bracket_status = 'eliminated'
WHERE name = 'Averi Baisley' AND weight_class = '132';

-- Display updated records
SELECT name, weight_class, wins, losses, bracket_status 
FROM nc_roster 
WHERE name IN ('Isabella Hernandez', 'Averi Baisley') 
AND weight_class IN ('132')
ORDER BY name;
