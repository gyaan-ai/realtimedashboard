-- Add 3 women's matches: Lauren Samuel (WIN), Abby Milbery (LOSS), Julia Mcgee (LOSS)

-- Check if wrestlers exist and create if missing
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Lauren Samuel', '124', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND weight_class = '124'
);

INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Abby Milbery', '124', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Abby Milbery' AND weight_class = '124'
);

INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Julia Mcgee', '132', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Julia Mcgee' AND weight_class = '132'
);

-- Add Lauren Samuel's WIN (Injury Win)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Lauren Samuel', '124', 'win', 'Victoria Carbonaro', 'NJ', 6, 6, 'VIN');

-- Add Abby Milbery's LOSS
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Abby Milbery', '124', 'loss', 'Nahenahe Kalamau', 'HI', 0, 10, 'VSU');

-- Add Julia Mcgee's LOSS
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
VALUES ('Julia Mcgee', '132', 'loss', 'Caroline Hilton', 'TN', 0, 10, 'VSU');

-- Create win alert for Lauren Samuel's injury win
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score)
VALUES ('Lauren Samuel', '124', 'Victoria Carbonaro', NULL, 'VIN', '6-6');

-- Recalculate records for all 3 wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND result = 'loss')
WHERE name = 'Lauren Samuel' AND weight_class = '124';

UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Abby Milbery' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Abby Milbery' AND result = 'loss')
WHERE name = 'Abby Milbery' AND weight_class = '124';

UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Julia Mcgee' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Julia Mcgee' AND result = 'loss')
WHERE name = 'Julia Mcgee' AND weight_class = '132';

-- Show final records
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Lauren Samuel', 'Abby Milbery', 'Julia Mcgee')
ORDER BY weight_class, name;
