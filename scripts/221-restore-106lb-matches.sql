-- Restore all 106 lb wrestler matches from Script 109 with EXACT original data
-- Ensures no duplicates with WHERE NOT EXISTS
-- Added gender='Male' check to prevent assigning to female wrestlers

-- Liam Myles matches (2 wins, 2 losses = 2-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Liam Myles', 'Stephano Calderon', 'SC', '106', NULL, NULL, 'Win', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Liam Myles' AND lm.opponent_name = 'Stephano Calderon' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Liam Myles', 'Alex Hall', 'MO', '106', NULL, NULL, 'Win', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Liam Myles' AND lm.opponent_name = 'Alex Hall' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Liam Myles', 'Branden Eisenhour', 'PA', '106', 2, 17, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Liam Myles' AND lm.opponent_name = 'Branden Eisenhour' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Liam Myles', 'Bryce Fiore', 'FL', '106', 4, 11, 'Loss', 'VPO1', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Liam Myles' AND lm.opponent_name = 'Bryce Fiore' AND r.gender='Male');

-- Jake Geist matches (0 wins, 2 losses = 0-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jake Geist', 'Carl Weidner', 'IL', '106', 0, 11, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Jake Geist' AND lm.opponent_name = 'Carl Weidner' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Jake Geist', 'Lawson Sparks', 'PA', '106', NULL, NULL, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Jake Geist' AND lm.opponent_name = 'Lawson Sparks' AND r.gender='Male');

-- Christopher Thomas matches (0 wins, 2 losses = 0-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Christopher Thomas', 'Evan Restivo', 'PA', '106', 2, 20, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Christopher Thomas' AND lm.opponent_name = 'Evan Restivo' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Christopher Thomas', 'Bryce Fiore', 'FL', '106', 2, 17, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Christopher Thomas' AND lm.opponent_name = 'Bryce Fiore' AND r.gender='Male');

-- Lennon Ogden matches (0 wins, 2 losses = 0-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lennon Ogden', 'Beau Fennick', 'PA', '106', 1, 16, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Lennon Ogden' AND lm.opponent_name = 'Beau Fennick' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Lennon Ogden', 'Jack Thrush', 'AZ', '106', NULL, NULL, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Lennon Ogden' AND lm.opponent_name = 'Jack Thrush' AND r.gender='Male');

-- Carson Raper matches (1 win, 2 losses = 1-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Carson Raper', 'Elijah Foltz', 'PA', '106', 1, 0, 'Win', 'VPO1', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Carson Raper' AND lm.opponent_name = 'Elijah Foltz' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Carson Raper', 'Cache Williams', 'OK', '106', 1, 14, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Carson Raper' AND lm.opponent_name = 'Cache Williams' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Carson Raper', 'Mark Ramirez', 'CA', '106', 5, 8, 'Loss', 'VPO1', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Carson Raper' AND lm.opponent_name = 'Mark Ramirez' AND r.gender='Male');

-- Kellen Gue matches (0 wins, 2 losses = 0-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Kellen Gue', 'Gavin Hoeft', 'MN', '106', NULL, NULL, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Kellen Gue' AND lm.opponent_name = 'Gavin Hoeft' AND r.gender='Male');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Kellen Gue', 'Zane Russell', 'OH', '106', 6, 18, 'Loss', 'VFA', 'Unknown round', 'completed'
WHERE NOT EXISTS (SELECT 1 FROM live_matches lm JOIN nc_roster r ON lm.nc_wrestler_name = r.name WHERE lm.nc_wrestler_name = 'Kellen Gue' AND lm.opponent_name = 'Zane Russell' AND r.gender='Male');

-- Added gender='Male' check to UPDATE statement
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND (result = 'W' OR result = 'Win' OR result = 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND (result = 'L' OR result = 'Loss' OR result = 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND (result = 'L' OR result = 'Loss' OR result = 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name IN ('Liam Myles', 'Jake Geist', 'Christopher Thomas', 'Lennon Ogden', 'Carson Raper', 'Kellen Gue') AND gender='Male';

SELECT name, weight_class, wins, losses, CONCAT(wins, '-', losses) as record, bracket_status FROM nc_roster WHERE name IN ('Liam Myles', 'Jake Geist', 'Christopher Thomas', 'Lennon Ogden', 'Carson Raper', 'Kellen Gue') AND gender='Male' ORDER BY wins DESC, losses ASC;
