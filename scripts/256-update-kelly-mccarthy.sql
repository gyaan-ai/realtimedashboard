-- Update Kelly McCarthy to 0-2 at 160 lbs
-- Losses to Esperanza Calvillo and Olivia Georges

-- Delete existing matches for Kelly McCarthy at 160 lbs
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Kelly McCarthy' 
AND weight_class = '160'
AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kelly McCarthy' AND gender = 'Female');

-- Add loss to Esperanza Calvillo
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Kelly McCarthy', 'Esperanza Calvillo', 'MN', '160', 0, 10, 'Loss', 'TF 10-0', 'Consolation', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kelly McCarthy' 
  AND opponent_name = 'Esperanza Calvillo' 
  AND weight_class = '160'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kelly McCarthy' AND gender = 'Female')
);

-- Add loss to Olivia Georges
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Kelly McCarthy', 'Olivia Georges', 'NJ', '160', 0, 4, 'Loss', 'Fall at 0:00', 'Consolation', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kelly McCarthy' 
  AND opponent_name = 'Olivia Georges' 
  AND weight_class = '160'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kelly McCarthy' AND gender = 'Female')
);

-- Recalculate Kelly McCarthy's record
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Kelly McCarthy' 
    AND weight_class = '160'
    AND (result IN ('Win', 'W', 'win'))
  ),
  losses = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Kelly McCarthy' 
    AND weight_class = '160'
    AND (result IN ('Loss', 'L', 'loss'))
  ),
  bracket_status = 'eliminated'
WHERE name = 'Kelly McCarthy' 
AND gender = 'Female'
AND weight_class = '160';

-- Show updated record
SELECT name, wins, losses, bracket_status, gender, weight_class 
FROM nc_roster 
WHERE name = 'Kelly McCarthy' 
AND gender = 'Female';
