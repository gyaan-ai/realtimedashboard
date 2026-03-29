-- Update Jesse Farnsworth to 0-2 at 132 lbs with correct matches

-- Delete existing matches for Jesse Farnsworth at 132 lbs
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Jesse Farnsworth' 
AND weight_class = '132';

-- Add Match 1: Loss to Cameron Massey (NC) by Fall at 2:35
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jesse Farnsworth', 'Cameron Massey', 'NC', '132', 0, 0, 'Loss', 'Fall at 2:35', 'bout 5126', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jesse Farnsworth' 
  AND opponent_name = 'Cameron Massey' 
  AND weight_class = '132'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Jesse Farnsworth' AND gender = 'Male')
);

-- Add Match 2: Loss to Aiden Baker (TX) by Fall at 2:27
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jesse Farnsworth', 'Aiden Baker', 'TX', '132', 0, 0, 'Loss', 'Fall at 2:27', 'bout 5017', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jesse Farnsworth' 
  AND opponent_name = 'Aiden Baker' 
  AND weight_class = '132'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Jesse Farnsworth' AND gender = 'Male')
);

-- Recalculate Jesse Farnsworth's record
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jesse Farnsworth' AND weight_class = '132' AND (result = 'Win' OR result = 'W' OR result = 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jesse Farnsworth' AND weight_class = '132' AND (result = 'Loss' OR result = 'L' OR result = 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jesse Farnsworth' AND weight_class = '132' AND (result = 'Loss' OR result = 'L' OR result = 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Jesse Farnsworth' AND weight_class = '132';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name = 'Jesse Farnsworth' AND weight_class = '132';
