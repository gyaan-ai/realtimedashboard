-- Update Lilyann Blair to 1-2 at 132 lbs
-- Wins: Landri Vongonten
-- Losses: Myla Good, Madelynn Purdy

-- Delete existing matches for Lilyann Blair at 132 lbs
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Lilyann Blair' 
AND weight_class = '132';

-- Add Loss to Myla Good (PA) by DEC 3-3
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lilyann Blair', 'Myla Good', 'PA', '132', 3, 3, 'Loss', 'DEC 3-3', 'Consolation', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lilyann Blair' 
  AND opponent_name = 'Myla Good' 
  AND weight_class = '132'
);

-- Add Loss to Madelynn Purdy (SC) by Fall at 8-0
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lilyann Blair', 'Madelynn Purdy', 'SC', '132', 0, 8, 'Loss', 'Fall', 'Consolation', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lilyann Blair' 
  AND opponent_name = 'Madelynn Purdy' 
  AND weight_class = '132'
);

-- Add Win vs Landri Vongonten (TX) by Fall at 4-0
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lilyann Blair', 'Landri Vongonten', 'TX', '132', 4, 0, 'Win', 'Fall', 'Consolation', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lilyann Blair' 
  AND opponent_name = 'Landri Vongonten' 
  AND weight_class = '132'
);

-- Recalculate Lilyann Blair's record
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Lilyann Blair' 
    AND weight_class = '132'
    AND (result = 'Win' OR result = 'W' OR result = 'win')
  ),
  losses = (
    SELECT COUNT(*) FROM live_matches 
    WHERE nc_wrestler_name = 'Lilyann Blair' 
    AND weight_class = '132'
    AND (result = 'Loss' OR result = 'L' OR result = 'loss')
  ),
  bracket_status = 'eliminated'
WHERE name = 'Lilyann Blair' AND weight_class = '132' AND gender = 'Female';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status 
FROM nc_roster 
WHERE name = 'Lilyann Blair' AND weight_class = '132';
