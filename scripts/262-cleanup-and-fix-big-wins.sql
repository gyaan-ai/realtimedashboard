-- Clean up and fix big wins data
-- This script removes all existing big wins and re-inserts only the correct 12 men's big wins

-- First, delete all existing big wins
DELETE FROM win_alerts WHERE is_seeded_win = true;

-- Insert the 12 correct men's big wins with proper data

-- 106 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES ('Liam Myles', 'A. Hall', 17, 'MO', '106', 'DEC', '5-4', 'Round of 64', NULL, true, 'Male', NOW());

-- 132 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES ('M. Johnson', 'T. Ineman', 31, 'OH', '132', 'DEC', '2-1', 'Consi of 64 #2', NULL, true, 'Male', NOW());

-- 144 lbs (2 big wins)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Aaron Ellison', 'K. Garvey', 25, 'CA', '144', 'DEC', '10-4', 'Round of 256', NULL, true, 'Male', NOW()),
('E. Horton', 'A. Campbell', 34, 'GA', '144', 'TF', '15-0 at 2:23', 'Consi of 64 #2', NULL, true, 'Male', NOW());

-- 150 lbs (6 big wins - all Bentley Sly)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Bentley Sly', 'C. Ruble', 19, 'MO', '150', 'Fall', '7-3 at 4:49', 'Round of 32', NULL, true, 'Male', NOW()),
('Bentley Sly', 'B. Pickett', 21, 'MD', '150', 'Fall', '11-0 at 2:50', 'Consi of 16 #2', NULL, true, 'Male', NOW()),
('Bentley Sly', 'D. Wilson', 6, 'TX', '150', 'DEC', '4-1', 'Consi of 8 #1', NULL, true, 'Male', NOW()),
('Bentley Sly', 'C. Rutlin', 12, 'MO', '150', 'MD', '8-0', 'Consi of 8 #2', NULL, true, 'Male', NOW()),
('Bentley Sly', 'B. Hand', 9, 'VA', '150', 'MD', '8-0', 'Consi of 4', NULL, true, 'Male', NOW()),
('Bentley Sly', 'M. Petersen', 11, 'NE', '150', 'Fall', '7-0 at 1:58', 'Consi-Semis', NULL, true, 'Male', NOW());

-- 157 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES ('Lorenzo Alston', 'D. Koch', 6, 'WI', '157', 'MD', '11-3', 'Consi of 16 #2', NULL, true, 'Male', NOW());

-- 215 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES ('Cael Dunn', 'R. An', 3, 'GA', '215', 'DEC', '2-1', 'Round of 16', NULL, true, 'Male', NOW());

-- Verify the data
SELECT 
  wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  score,
  round,
  gender
FROM win_alerts 
WHERE is_seeded_win = true 
ORDER BY weight_class::integer, opponent_seed;
