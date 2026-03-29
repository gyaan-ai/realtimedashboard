-- Restore 113 lb wrestler matches with duplicate prevention
-- 23 matches for 9 wrestlers

-- Daniel Mcdermott (1-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Daniel Mcdermott', 'Jax Vang', 'CA', '113', 0, 3, 'Loss', 'FOR', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Daniel Mcdermott' AND opponent_name='Jax Vang');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Daniel Mcdermott', 'Aiden Meeks', 'WV', '113', NULL, NULL, 'Win', 'Fall 3:16', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Daniel Mcdermott' AND opponent_name='Aiden Meeks');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Daniel Mcdermott', 'Gable Hargrove', 'GA', '113', 1, 14, 'Loss', 'MD', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Daniel Mcdermott' AND opponent_name='Gable Hargrove');

-- Jaxon Thomas (4-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaxon Thomas', 'Cooper Smith', 'KS', '113', 4, 1, 'Win', 'DEC', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Jaxon Thomas' AND opponent_name='Cooper Smith');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaxon Thomas', 'Keagan Mesina', 'FL', '113', 0, 5, 'Loss', 'DEC', 'Round of 32', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Jaxon Thomas' AND opponent_name='Keagan Mesina');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaxon Thomas', 'Ryland Aston', 'GA', '113', NULL, NULL, 'Win', 'Fall 2:55', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Jaxon Thomas' AND opponent_name='Ryland Aston');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaxon Thomas', 'Aiken Smith', 'PA', '113', 4, 2, 'Win', 'DEC', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Jaxon Thomas' AND opponent_name='Aiken Smith');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jaxon Thomas', 'Hayden Black', 'VA', '113', NULL, NULL, 'Loss', 'Fall 0:25', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Jaxon Thomas' AND opponent_name='Hayden Black');

-- Sam Boltes (0-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sam Boltes', 'Koa Fetters', 'WA', '113', 1, 18, 'Loss', 'TF 2:41', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Sam Boltes' AND opponent_name='Koa Fetters');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sam Boltes', 'Moose Reichow', 'VA', '113', 0, 15, 'Loss', 'TF 1:51', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Sam Boltes' AND opponent_name='Moose Reichow');

-- Aiden Gallegos (0-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Aiden Gallegos', 'Preston Morrison', 'IL', '113', NULL, NULL, 'Loss', 'Fall 1:29', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Aiden Gallegos' AND opponent_name='Preston Morrison');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Aiden Gallegos', 'Evan Baker', 'TX', '113', NULL, NULL, 'Loss', 'Fall 2:36', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Aiden Gallegos' AND opponent_name='Evan Baker');

-- Aiden Burkholder (1-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Aiden Burkholder', 'Julian Zargo', 'NJ', '113', 3, 16, 'Loss', 'MD', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Aiden Burkholder' AND opponent_name='Julian Zargo');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Aiden Burkholder', 'Shawnley Clervoyant', 'FL', '113', 5, 3, 'Win', 'DEC', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Aiden Burkholder' AND opponent_name='Shawnley Clervoyant');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Aiden Burkholder', 'Tahrik Bailey', 'GA', '113', 3, 7, 'Loss', 'DEC', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Aiden Burkholder' AND opponent_name='Tahrik Bailey');

-- Sander Tran (0-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sander Tran', 'Cooper Sandoval', 'NV', '113', NULL, NULL, 'Loss', 'Fall 3:57', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Sander Tran' AND opponent_name='Cooper Sandoval');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Sander Tran', 'Benito Barnhart', 'FL', '113', NULL, NULL, 'Loss', 'Fall 0:46', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Sander Tran' AND opponent_name='Benito Barnhart');

-- Alexander Moody (0-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Alexander Moody', 'Blake Mauch', 'UT', '113', 0, 16, 'Loss', 'TF 4:30', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Alexander Moody' AND opponent_name='Blake Mauch');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Alexander Moody', 'Gabe Oberheim', 'PA', '113', 1, 19, 'Loss', 'TF 2:38', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Alexander Moody' AND opponent_name='Gabe Oberheim');

-- Denzel Benton (0-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Denzel Benton', 'Gary Mendez', 'FL', '113', 3, 22, 'Loss', 'TF 4:03', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Denzel Benton' AND opponent_name='Gary Mendez');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Denzel Benton', 'Shiloh Joyce', 'NJ', '113', 1, 17, 'Loss', 'TF 2:26', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Denzel Benton' AND opponent_name='Shiloh Joyce');

-- Ryder Menard (0-2)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Ryder Menard', 'Jorje Rios', 'CA', '113', 2, 18, 'Loss', 'TF 3:44', 'Round of 64', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Ryder Menard' AND opponent_name='Jorje Rios');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Ryder Menard', 'Cruz Orueta', 'IN', '113', NULL, NULL, 'Loss', 'Fall 2:56', 'Consolation', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches WHERE nc_wrestler_name='Ryder Menard' AND opponent_name='Cruz Orueta');

-- Recalculate records for all 113 lb wrestlers
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name IN ('Daniel Mcdermott', 'Jaxon Thomas', 'Sam Boltes', 'Aiden Gallegos', 'Aiden Burkholder', 'Sander Tran', 'Alexander Moody', 'Denzel Benton', 'Ryder Menard') AND gender='Male';

-- Verify results
SELECT name, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name IN ('Daniel Mcdermott', 'Jaxon Thomas', 'Sam Boltes', 'Aiden Gallegos', 'Aiden Burkholder', 'Sander Tran', 'Alexander Moody', 'Denzel Benton', 'Ryder Menard') AND gender='Male' ORDER BY wins DESC, losses ASC;
