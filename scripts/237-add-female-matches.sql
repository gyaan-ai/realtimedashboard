-- Add new matches for 6 female wrestlers with duplicate prevention

-- Jaclyn Bouzakis (100 lbs) - 1 new match
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaclyn Bouzakis', 'Bella Manno', 'NJ', '100', 11, 0, 'Win', 'TF 11-0 at 1:54', 'Finals', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND opponent_name = 'Bella Manno' AND weight_class = '100' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Jaclyn Bouzakis' AND gender = 'Female'));

-- Lauren Samuel (124 lbs) - 3 new matches
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Kandice Spry', 'OH', '124', 7, 2, 'Win', 'DEC 7-2', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND opponent_name = 'Kandice Spry' AND weight_class = '124' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female'));

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Rain Scott', 'IL', '124', 5, 4, 'Win', 'Fall at 1:04', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND opponent_name = 'Rain Scott' AND weight_class = '124' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female'));

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lauren Samuel', 'Kylee Kurszewski', 'WI', '124', 10, 0, 'Win', 'TF 10-0 at 2:20', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Lauren Samuel' AND opponent_name = 'Kylee Kurszewski' AND weight_class = '124' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND gender = 'Female'));

-- Isabella Hernandez (132 lbs) - 1 new match
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Isabella Hernandez', 'Chloe Wehry', 'MN', '132', 0, 7, 'Loss', 'DEC 7-0', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Isabella Hernandez' AND opponent_name = 'Chloe Wehry' AND weight_class = '132' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Isabella Hernandez' AND gender = 'Female'));

-- Faith Bane (148 lbs) - 3 new matches
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Jestinah Solomua', 'CA', '148', 7, 6, 'Win', 'DEC 7-6', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND opponent_name = 'Jestinah Solomua' AND weight_class = '148' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Faith Bane' AND gender = 'Female'));

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Layla Risler', 'WI', '148', 13, 2, 'Win', 'TF 13-2 at 3:58', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND opponent_name = 'Layla Risler' AND weight_class = '148' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Faith Bane' AND gender = 'Female'));

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Greta Brus', 'IA', '148', 2, 0, 'Win', 'DEC 2-0', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND opponent_name = 'Greta Brus' AND weight_class = '148' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Faith Bane' AND gender = 'Female'));

-- Taylor Williams (148 lbs) - 1 new match
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Taylor Williams', 'Greta Brus', 'IA', '148', 0, 11, 'Loss', 'TF 11-0 at 2:36', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND opponent_name = 'Greta Brus' AND weight_class = '148' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Taylor Williams' AND gender = 'Female'));

-- Savada Kitchen (200 lbs) - 2 new matches
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Savada Kitchen', 'Cambree Anderson', 'ND', '200', 2, 7, 'Loss', 'DEC 7-2', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND opponent_name = 'Cambree Anderson' AND weight_class = '200' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Savada Kitchen' AND gender = 'Female'));

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Savada Kitchen', 'Isabella Lorenzana', 'CA', '200', 0, 10, 'Loss', 'TF 10-0 at 0:41', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name = 'Savada Kitchen' AND opponent_name = 'Isabella Lorenzana' AND weight_class = '200' AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Savada Kitchen' AND gender = 'Female'));

-- Recalculate records for all 6 female wrestlers
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name IN ('Jaclyn Bouzakis', 'Lauren Samuel', 'Isabella Hernandez', 'Faith Bane', 'Taylor Williams', 'Savada Kitchen') AND gender = 'Female';

-- Show updated records
SELECT name, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name IN ('Jaclyn Bouzakis', 'Lauren Samuel', 'Isabella Hernandez', 'Faith Bane', 'Taylor Williams', 'Savada Kitchen') AND gender = 'Female' ORDER BY weight_class, name;
