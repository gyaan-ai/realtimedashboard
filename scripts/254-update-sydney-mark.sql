-- Delete existing matches for Sydney Mark at 118 lbs
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Sydney Mark' 
AND weight_class = '118'
AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Sydney Mark' AND gender = 'Female');

-- Add Sydney Mark's 3 matches (1 win, 2 losses)
-- Loss to Nevaeh Colon (PA) by Fall
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sydney Mark', 'Nevaeh Colon', 'PA', '118', 4, 4, 'Loss', 'Fall', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Nevaeh Colon' 
  AND weight_class = '118'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Sydney Mark' AND gender = 'Female')
);

-- Win vs Nova Estrada (FL) by DEC 9-2
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sydney Mark', 'Nova Estrada', 'FL', '118', 9, 2, 'Win', 'DEC 9-2', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Nova Estrada' 
  AND weight_class = '118'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Sydney Mark' AND gender = 'Female')
);

-- Loss to Sophia Lee (TN) by Fall
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sydney Mark', 'Sophia Lee', 'TN', '118', 0, 7, 'Loss', 'Fall', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Sophia Lee' 
  AND weight_class = '118'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Sydney Mark' AND gender = 'Female')
);

-- Recalculate Sydney Mark's record
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Sydney Mark' 
    AND weight_class = '118'
    AND (result IN ('Win', 'W', 'win'))
  ),
  losses = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Sydney Mark' 
    AND weight_class = '118'
    AND (result IN ('Loss', 'L', 'loss'))
  ),
  bracket_status = 'eliminated'
WHERE name = 'Sydney Mark' 
AND gender = 'Female';

-- Show final record
SELECT name, wins, losses, bracket_status, gender, weight_class 
FROM nc_roster 
WHERE name = 'Sydney Mark' 
AND gender = 'Female';
