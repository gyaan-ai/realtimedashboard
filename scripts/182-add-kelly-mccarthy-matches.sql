-- Add Kelly McCarthy (160 lbs) and her 2 losses (0-2 record)
-- BYE match is skipped per user instruction

-- Add Kelly McCarthy to roster if she doesn't exist
INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Kelly Mccarthy', '160', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE name ILIKE 'Kelly Mccarthy' 
  AND weight_class = '160'
);

-- LOSS #1: Kelly Mccarthy vs Esperanza Calvillo (MN) - VSU 0-10
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Kelly Mccarthy', 'Esperanza Calvillo', 'MN', '160', 'L', 'VSU', 0, 10, 'Round of 64'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name ILIKE 'Kelly Mccarthy'
  AND opponent_name ILIKE 'Esperanza Calvillo'
  AND weight_class = '160'
);

-- LOSS #2: Kelly Mccarthy vs Olivia Georges (NJ) - VFA 0-4
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Kelly Mccarthy', 'Olivia Georges', 'NJ', '160', 'L', 'VFA', 0, 4, 'Consi of 16'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name ILIKE 'Kelly Mccarthy'
  AND opponent_name ILIKE 'Olivia Georges'
  AND weight_class = '160'
);

-- Update Kelly Mccarthy's record to 0-2 and set as eliminated
UPDATE nc_roster
SET 
  wins = 0,
  losses = 2,
  bracket_status = 'eliminated'
WHERE name ILIKE 'Kelly Mccarthy'
AND weight_class = '160';

-- Display Kelly's updated record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name ILIKE 'Kelly Mccarthy'
AND weight_class = '160';
