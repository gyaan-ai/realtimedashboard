-- Delete ALL of Bentley Sly's matches to start fresh
DELETE FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND weight_class = '150';

-- Delete all his win alerts
DELETE FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND weight_class = '150';

-- Add his 7 WINS with correct result = 'W'
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Gregory Harkey', 'VA', '150', 'W', 'F', 0, 0, 'Round of 64', 'completed');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Gunnar Gossett', 'VA', '150', 'W', 'DEC', 9, 3, 'Round of 32', 'completed');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Chance Ruble', 'VA', '150', 'W', 'F', 0, 0, 'Round of 16', 'completed');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Brooklyn Pickett', 'VA', '150', 'W', 'F', 0, 0, 'Quarter-Finals', 'completed');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Dominic Wilson', 'VA', '150', 'W', 'DEC', 4, 1, 'Semi-Finals', 'completed');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Colin Rutlin', 'VA', '150', 'W', 'F', 0, 0, 'Finals', 'completed');

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Brady Hand', 'VA', '150', 'W', 'MD', 8, 0, 'Consi Round 1', 'completed');

-- Add his 1 LOSS with correct result = 'L'
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
VALUES ('Bentley Sly', 'Joseph Joyce', 'PA', '150', 'L', 'DEC', 2, 3, 'Championship', 'completed');

-- Create win alerts for all 7 wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Gregory Harkey', '150', 'Fall', '3:48');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Gunnar Gossett', '150', 'Decision', '9-3');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Chance Ruble', '150', 'Fall', '0-0');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Brooklyn Pickett', '150', 'Fall', '0-0');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Dominic Wilson', '150', 'Decision', '4-1');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Colin Rutlin', '150', 'Fall', '0-0');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES ('Bentley Sly', 'Brady Hand', '150', 'Major Decision', '8-0');

-- Update his record to 7-1
UPDATE nc_roster 
SET wins = 7, losses = 1, bracket_status = 'active'
WHERE name = 'Bentley Sly' AND weight_class = '150';

-- Show final result
SELECT name, weight_class, wins, losses, bracket_status 
FROM nc_roster 
WHERE name = 'Bentley Sly' AND weight_class = '150';
