-- Add Taylor Williams (148 lbs) and her match result

-- Check if Taylor Williams exists, if not create her
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Taylor Williams', '148', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE name = 'Taylor Williams' AND weight_class = '148'
);

-- Add the match: LOSS by VPO1 (decision) 4-10 to Audrey Rogotzke (MN)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Taylor Williams', '148', 'loss', 'Audrey Rogotzke', 'MN', 4, 10, 'VPO1');

-- Recalculate Taylor Williams' record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND weight_class = '148' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND weight_class = '148' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND weight_class = '148' AND result = 'loss') >= 2 THEN 'eliminated'
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND weight_class = '148' AND result = 'loss') = 1 THEN 'consolation'
    ELSE 'championship'
  END
WHERE name = 'Taylor Williams' AND weight_class = '148';

-- Verify the result
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Taylor Williams' AND weight_class = '148';
