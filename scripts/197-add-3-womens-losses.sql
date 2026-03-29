-- Add 3 new women's losses with duplicate prevention

-- 1. Lauren Samuel LOSS to Regina Stoeser (VPO1 10-6) - Round of 16
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
SELECT 'Lauren Samuel', 'Regina Stoeser', 'SD', '124', 'L', 'VPO1', 6, 10, 'Round of 16', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
    AND opponent_name = 'Regina Stoeser'
    AND weight_class = '124'
);

-- 2. Iyanna Crawford LOSS to Naima Ghaffar (VIN 4-2 at 2:37, Injury default) - Quarter-Finals
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
SELECT 'Iyanna Crawford', 'Naima Ghaffar', 'IN', '132', 'L', 'VIN', 2, 4, 'Quarter-Finals', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Iyanna Crawford' 
    AND opponent_name = 'Naima Ghaffar'
    AND weight_class = '132'
);

-- 3. Taylor Williams LOSS to Gray Joyce (VSU 10-0 at 1:53) - Quarter-Finals
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
SELECT 'Taylor Williams', 'Gray Joyce', 'KS', '148', 'L', 'VSU', 0, 10, 'Quarter-Finals', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Taylor Williams' 
    AND opponent_name = 'Gray Joyce'
    AND weight_class = '148'
);

-- Recalculate records for all 3 wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'L'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'L') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN ('Lauren Samuel', 'Iyanna Crawford', 'Taylor Williams')
  AND gender = 'Female';

-- Show updated records
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Lauren Samuel', 'Iyanna Crawford', 'Taylor Williams')
  AND gender = 'Female'
ORDER BY name;
