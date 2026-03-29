-- Add Iyanna Crawford's loss to Faye Schachtner (WI) by injury default
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, round, status)
SELECT 'Iyanna Crawford', 'Faye Schachtner', 'WI', '132', 'Loss', 'INJ', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Iyanna Crawford' 
  AND opponent_name = 'Faye Schachtner' 
  AND weight_class = '132'
);

-- Recalculate Iyanna Crawford's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Iyanna Crawford' AND weight_class = '132' AND gender = 'Female' AND (result = 'Win' OR result = 'W' OR result = 'win')),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Iyanna Crawford' AND weight_class = '132' AND gender = 'Female' AND (result = 'Loss' OR result = 'L' OR result = 'loss')),
  bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Iyanna Crawford' AND weight_class = '132' AND gender = 'Female' AND (result = 'Loss' OR result = 'L' OR result = 'loss')) >= 2 THEN 'eliminated' ELSE bracket_status END
WHERE name = 'Iyanna Crawford' AND weight_class = '132' AND gender = 'Female';

-- Verify the update
SELECT name, wins, losses, bracket_status FROM nc_roster WHERE name = 'Iyanna Crawford' AND weight_class = '132';
