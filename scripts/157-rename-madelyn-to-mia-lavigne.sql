-- Rename Madelyn Lavigne to Mia Lavigne and add her match

-- Update name in roster
UPDATE nc_roster
SET name = 'Mia Lavigne'
WHERE name = 'Madelyn Lavigne' AND weight_class = '138';

-- Update name in any existing matches
UPDATE live_matches
SET nc_wrestler_name = 'Mia Lavigne'
WHERE nc_wrestler_name = 'Madelyn Lavigne' AND weight_class = '138';

-- Update name in any existing win alerts
UPDATE win_alerts
SET wrestler_name = 'Mia Lavigne'
WHERE wrestler_name = 'Madelyn Lavigne' AND weight_class = '138';

-- Add the new match (loss to Jordyn Parker)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Mia Lavigne', '138', 'loss', 'Jordyn Parker', 'TX', 0, 4, 'VFA');

-- Recalculate Mia Lavigne's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Mia Lavigne' AND weight_class = '138' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Mia Lavigne' AND weight_class = '138' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Mia Lavigne' AND weight_class = '138' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Mia Lavigne' AND weight_class = '138';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Mia Lavigne' AND weight_class = '138';
