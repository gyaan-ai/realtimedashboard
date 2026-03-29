-- Add Georgia Mcgee (138 lbs) and her WIN by VSU 10-0 vs Ema Durst (IL)

-- Check if Georgia Mcgee exists, if not create her
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Georgia Mcgee', '138', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Georgia Mcgee' AND weight_class = '138'
);

-- Add the match (WIN by VSU 10-0)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Georgia Mcgee', '138', 'win', 'Ema Durst', 'IL', 10, 0, 'VSU');

-- Create win alert
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score)
VALUES ('Georgia Mcgee', '138', 'Ema Durst', NULL, 'VSU', '10-0');

-- Update record to 1-0
UPDATE nc_roster
SET wins = 1, losses = 0, bracket_status = 'active'
WHERE name = 'Georgia Mcgee' AND weight_class = '138';

-- Verify
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Georgia Mcgee' AND weight_class = '138';
