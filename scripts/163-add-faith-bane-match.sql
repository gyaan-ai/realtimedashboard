-- Add Faith Bane (148 lbs) and her WIN vs Kimberly Munoz

-- Check if Faith Bane exists, if not create her
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Faith Bane', '148', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE name = 'Faith Bane' AND weight_class = '148'
);

-- Add the match: WIN by VFA, 8-2 vs Kimberly Munoz (PA)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Faith Bane', '148', 'win', 'Kimberly Munoz', 'PA', 8, 2, 'VFA');

-- Create win alert
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score)
VALUES ('Faith Bane', '148', 'Kimberly Munoz', NULL, 'VFA', '8-2');

-- Recalculate Faith Bane's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Faith Bane' AND weight_class = '148';

-- Verify
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Faith Bane' AND weight_class = '148';
