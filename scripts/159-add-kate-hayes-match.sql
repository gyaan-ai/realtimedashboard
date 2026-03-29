-- Add Kate Hayes (132 lbs) and her WIN vs Corynne Mcnulty (MA)

-- Check if Kate Hayes exists, create if not
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Kate Hayes', '132', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Kate Hayes' AND weight_class = '132'
);

-- Add the match (WIN by VSU 10-0)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Kate Hayes', '132', 'win', 'Corynne Mcnulty', 'MA', 10, 0, 'VSU');

-- Create win alert
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score)
VALUES ('Kate Hayes', '132', 'Corynne Mcnulty', NULL, 'VSU', '10-0');

-- Recalculate Kate Hayes' record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Kate Hayes' AND weight_class = '132' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Kate Hayes' AND weight_class = '132' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Kate Hayes' AND weight_class = '132' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Kate Hayes' AND weight_class = '132';

-- Verify
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Kate Hayes' AND weight_class = '132';
