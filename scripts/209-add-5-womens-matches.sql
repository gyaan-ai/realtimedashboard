-- Add 5 new women's matches with seed data

-- Removed match_time column from INSERT statements as it doesn't exist in live_matches table
-- 1. Faith Bane WIN vs Dealya Collins - VFA 8-0 at 1:22 - Consolation round
INSERT INTO live_matches (
  nc_wrestler_name, opponent_name, opponent_state, weight_class,
  nc_score, opponent_score, result, win_type,
  round, status
)
SELECT 'Faith Bane', 'Dealya Collins', 'WI', '148',
       8, 0, 'W', 'VFA',
       'Consolation round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Faith Bane'
  AND opponent_name = 'Dealya Collins'
  AND round = 'Consolation round'
);

-- Removed match_time from win_alerts as well
-- Create win alert for Faith Bane
INSERT INTO win_alerts (wrestler_name, opponent_name, win_type, score, weight_class)
SELECT 'Faith Bane', 'Dealya Collins', 'VFA', '8-0', '148'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts
  WHERE wrestler_name = 'Faith Bane'
  AND opponent_name = 'Dealya Collins'
);

-- 2. Riley Paden LOSS vs Trinity Roberts - VSU 10-0 at 2:00 - Consolation round
INSERT INTO live_matches (
  nc_wrestler_name, opponent_name, opponent_state, weight_class,
  nc_score, opponent_score, result, win_type,
  round, status
)
SELECT 'Riley Paden', 'Trinity Roberts', 'TN', '148',
       0, 10, 'L', 'VSU',
       'Consolation round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Riley Paden'
  AND opponent_name = 'Trinity Roberts'
  AND round = 'Consolation round'
);

-- 3. Jaclyn Bouzakis WIN vs Peggy susan Dean (seed 5) - VFA 8-0 at 1:31 - Semi-Finals
INSERT INTO live_matches (
  nc_wrestler_name, opponent_name, opponent_state, opponent_seed, weight_class,
  nc_score, opponent_score, result, win_type,
  round, status
)
SELECT 'Jaclyn Bouzakis', 'Peggy susan Dean', 'CO', 5, '100',
       8, 0, 'W', 'VFA',
       'Semi-Finals', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Jaclyn Bouzakis'
  AND opponent_name = 'Peggy susan Dean'
  AND round = 'Semi-Finals'
);

-- Create win alert for Jaclyn Bouzakis
INSERT INTO win_alerts (wrestler_name, opponent_name, win_type, score, weight_class)
SELECT 'Jaclyn Bouzakis', 'Peggy susan Dean', 'VFA', '8-0', '100'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts
  WHERE wrestler_name = 'Jaclyn Bouzakis'
  AND opponent_name = 'Peggy susan Dean'
);

-- 4. Iyanna Crawford WIN vs Kate Doughty (seed 3) - VPO1 13-6 - Round of 32
INSERT INTO live_matches (
  nc_wrestler_name, opponent_name, opponent_state, opponent_seed, weight_class,
  nc_score, opponent_score, result, win_type,
  round, status
)
SELECT 'Iyanna Crawford', 'Kate Doughty', 'CO', 3, '132',
       13, 6, 'W', 'VPO1',
       'Round of 32', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Iyanna Crawford'
  AND opponent_name = 'Kate Doughty'
  AND round = 'Round of 32'
);

-- Create win alert for Iyanna Crawford
INSERT INTO win_alerts (wrestler_name, opponent_name, win_type, score, weight_class)
SELECT 'Iyanna Crawford', 'Kate Doughty', 'VPO1', '13-6', '132'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts
  WHERE wrestler_name = 'Iyanna Crawford'
  AND opponent_name = 'Kate Doughty'
);

-- 5. Isabella Hernandez WIN vs Kate Doughty (seed 3) - VSU1 14-4 at 4:00 - Consolation
INSERT INTO live_matches (
  nc_wrestler_name, opponent_name, opponent_state, opponent_seed, weight_class,
  nc_score, opponent_score, result, win_type,
  round, status
)
SELECT 'Isabella Hernandez', 'Kate Doughty', 'CO', 3, '132',
       14, 4, 'W', 'VSU1',
       'Consolation', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Isabella Hernandez'
  AND opponent_name = 'Kate Doughty'
  AND round = 'Consolation'
);

-- Create win alert for Isabella Hernandez
INSERT INTO win_alerts (wrestler_name, opponent_name, win_type, score, weight_class)
SELECT 'Isabella Hernandez', 'Kate Doughty', 'VSU1', '14-4', '132'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts
  WHERE wrestler_name = 'Isabella Hernandez'
  AND opponent_name = 'Kate Doughty'
);

-- Recalculate records for all affected wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'L'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'L') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN ('Faith Bane', 'Riley Paden', 'Jaclyn Bouzakis', 'Iyanna Crawford', 'Isabella Hernandez')
AND gender = 'F';

-- Show updated records
SELECT name, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Faith Bane', 'Riley Paden', 'Jaclyn Bouzakis', 'Iyanna Crawford', 'Isabella Hernandez')
AND gender = 'F'
ORDER BY name;
