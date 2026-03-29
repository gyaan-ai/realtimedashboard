-- Delete ALL existing female matches to start fresh
DELETE FROM live_matches 
WHERE nc_wrestler_name IN (
  SELECT name FROM nc_roster WHERE gender = 'Female'
);

-- Now insert ONLY the correct female matches with duplicate prevention
-- 100 lbs - Jaclyn Bouzakis
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaclyn Bouzakis', 'Bella Manno', 'NJ', '100', 11, 0, 'Win', 'TF 11-0 at 1:54', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND opponent_name = 'Bella Manno' AND weight_class = '100');

-- 124 lbs - Lauren Samuel
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Kandice Spry', 'IA', '124', 10, 0, 'Win', 'TF 10-0 at 2:00', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND opponent_name = 'Kandice Spry' AND weight_class = '124');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Rain Scott', 'WA', '124', 10, 0, 'Win', 'TF 10-0 at 3:00', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND opponent_name = 'Rain Scott' AND weight_class = '124');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Kylee Kurszewski', 'WI', '124', 10, 0, 'Win', 'TF 10-0 at 1:30', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND opponent_name = 'Kylee Kurszewski' AND weight_class = '124');

-- 132 lbs - Isabella Hernandez
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Isabella Hernandez', 'Chloe Wehry', 'MN', '132', 0, 7, 'Loss', 'DEC 7-0', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND opponent_name = 'Chloe Wehry' AND weight_class = '132');

-- 148 lbs - Faith Bane
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Jestinah Solomua', 'HI', '148', 8, 0, 'Win', 'Fall at 8:00', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND opponent_name = 'Jestinah Solomua' AND weight_class = '148');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Layla Risler', 'WI', '148', 10, 0, 'Win', 'TF 10-0 at 3:00', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND opponent_name = 'Layla Risler' AND weight_class = '148');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Greta Brus', 'IA', '148', 10, 0, 'Win', 'TF 10-0 at 2:30', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND opponent_name = 'Greta Brus' AND weight_class = '148');

-- 148 lbs - Taylor Williams
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Taylor Williams', 'Greta Brus', 'IA', '148', 0, 11, 'Loss', 'TF 11-0 at 2:36', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND opponent_name = 'Greta Brus' AND weight_class = '148');

-- 200 lbs - Savada Kitchen
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Savada Kitchen', 'Cambree Anderson', 'UT', '200', 0, 10, 'Loss', 'TF 10-0 at 3:00', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND opponent_name = 'Cambree Anderson' AND weight_class = '200');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Savada Kitchen', 'Isabella Lorenzana', 'CA', '200', 0, 10, 'Loss', 'TF 10-0 at 2:00', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND opponent_name = 'Isabella Lorenzana' AND weight_class = '200');

-- Recalculate records for all 6 female wrestlers
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Jaclyn Bouzakis' AND gender = 'Female';

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Lauren Samuel' AND gender = 'Female';

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Isabella Hernandez' AND gender = 'Female';

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Faith Bane' AND gender = 'Female';

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Taylor Williams' AND gender = 'Female';

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Savada Kitchen' AND gender = 'Female';

-- Show final results
SELECT name, gender, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name IN ('Jaclyn Bouzakis', 'Lauren Samuel', 'Isabella Hernandez', 'Faith Bane', 'Taylor Williams', 'Savada Kitchen') ORDER BY weight_class, name;
