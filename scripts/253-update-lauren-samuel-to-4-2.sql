-- Delete all existing Lauren Samuel matches at 124 lbs
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Lauren Samuel' 
AND weight_class = '124'
AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female');

-- Add Lauren Samuel's 6 matches (4 wins, 2 losses)
-- WIN vs Kylee Kurszewski (WI) by TF 10-0
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Kylee Kurszewski', 'WI', '124', 10, 0, 'Win', 'TF 10-0', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Kylee Kurszewski' 
  AND weight_class = '124'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female')
);

-- LOSS vs Rain Scott (IL) by Fall at 1:04, score 5-4
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Rain Scott', 'IL', '124', 4, 5, 'Loss', 'Fall at 1:04', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Rain Scott' 
  AND weight_class = '124'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female')
);

-- WIN vs Kandice Spry (OH) by DEC 7-2
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Kandice Spry', 'OH', '124', 7, 2, 'Win', 'DEC 7-2', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Kandice Spry' 
  AND weight_class = '124'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female')
);

-- LOSS vs Regina Stoeser (SD) by DEC 10-6
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Regina Stoeser', 'SD', '124', 6, 10, 'Loss', 'DEC 10-6', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Regina Stoeser' 
  AND weight_class = '124'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female')
);

-- WIN vs Daisy Infante (CA) by TF 10-0
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Daisy Infante', 'CA', '124', 10, 0, 'Win', 'TF 10-0', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Daisy Infante' 
  AND weight_class = '124'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female')
);

-- WIN vs Victoria Carbonaro (NJ) by INJ 6-6
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Victoria Carbonaro', 'NJ', '124', 6, 6, 'Win', 'INJ 6-6', 'Round of 32', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lauren Samuel' 
  AND opponent_name = 'Victoria Carbonaro' 
  AND weight_class = '124'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female')
);

-- Recalculate Lauren Samuel's record
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Lauren Samuel' 
    AND weight_class = '124'
    AND (result IN ('Win', 'W', 'win'))
  ),
  losses = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Lauren Samuel' 
    AND weight_class = '124'
    AND (result IN ('Loss', 'L', 'loss'))
  ),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND weight_class = '124' AND result IN ('Loss', 'L', 'loss')) >= 2 
    THEN 'All-American / 7th Place'
    ELSE 'All-American / 7th Place'
  END
WHERE name = 'Lauren Samuel' AND gender = 'Female';

-- Verify the update
SELECT name, wins, losses, bracket_status FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female';
