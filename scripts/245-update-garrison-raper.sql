-- Update Garrison Raper to 0-2 with correct matches at 132 lbs

-- Delete existing matches for Garrison Raper at 132 lbs
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Garrison Raper' 
AND weight_class = '132'
AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Garrison Raper' AND gender = 'Male');

-- Add Match 1: Loss to Aiden White (NC) by MD 16-2
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Garrison Raper', 'Aiden White', 'NC', '132', 2, 16, 'Loss', 'MD', 'bout 5133', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Garrison Raper' 
  AND opponent_name = 'Aiden White' 
  AND weight_class = '132'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Garrison Raper' AND gender = 'Male')
);

-- Add Match 2: Loss to Liam Adlfinger (IA) by DEC 3-0
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Garrison Raper', 'Liam Adlfinger', 'IA', '132', 0, 3, 'Loss', 'DEC', 'bout 5024', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Garrison Raper' 
  AND opponent_name = 'Liam Adlfinger' 
  AND weight_class = '132'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Garrison Raper' AND gender = 'Male')
);

-- Recalculate Garrison Raper's record
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Garrison Raper' AND weight_class = '132' AND (result = 'Win' OR result = 'W' OR result = 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Garrison Raper' AND weight_class = '132' AND (result = 'Loss' OR result = 'L' OR result = 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Garrison Raper' AND weight_class = '132' AND (result = 'Loss' OR result = 'L' OR result = 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Garrison Raper' AND gender = 'Male' AND weight_class = '132';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name = 'Garrison Raper' AND gender = 'Male';
