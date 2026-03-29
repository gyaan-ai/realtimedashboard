-- Add all men's big wins from Super 32 tournament
-- Total: 12 big wins across 6 weight classes

-- 106 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Liam Myles', 'A. Hall', 17, 'MO', '106', 'DEC', '5-4', 'Round of 64', NULL, true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 132 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('M. Johnson', 'T. Ineman', 31, 'OH', '132', 'DEC', '2-1', 'Consolation Round of 64 #2', '5241', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 144 lbs (2 big wins)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('A. Ellison', 'K. Garvey', 25, 'CA', '144', 'DEC', '10-4', 'Round of 256', '9002', true, 'Male', NOW()),
('E. Horton', 'A. Campbell', 34, 'GA', '144', 'TF', '15-0 at 2:23', 'Consolation Round of 64 #2', '9223', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 150 lbs (6 big wins - all Bentley Sly!)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Bentley Sly', 'C. Ruble', 19, 'MO', '150', 'Fall', '7-3 at 4:49', 'Round of 32', '242', true, 'Male', NOW()),
('Bentley Sly', 'B. Pickett', 21, 'MD', '150', 'Fall', '11-0 at 2:50', 'Consolation Round of 16 #2', '361', true, 'Male', NOW()),
('Bentley Sly', 'D. Wilson', 6, 'TX', '150', 'DEC', '4-1', 'Consolation Round of 8 #1', '1061', true, 'Male', NOW()),
('Bentley Sly', 'C. Rutlin', 12, 'MO', '150', 'MD', '8-0', 'Consolation Round of 8 #2', '1141', true, 'Male', NOW()),
('Bentley Sly', 'B. Hand', 9, 'VA', '150', 'MD', '8-0', 'Consolation Round of 4', '1199', true, 'Male', NOW()),
('Bentley Sly', 'M. Petersen', 11, 'NE', '150', 'Fall', '7-0 at 1:58', 'Consolation Semi-Finals', '1239', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 157 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('L. Alston', 'D. Koch', 6, 'WI', '157', 'MD', '11-3', 'Consolation Round of 16 #2', '7272', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 215 lbs (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('C. Dunn', 'R. An', 3, 'GA', '215', 'DEC', '2-1', 'Round of 16', '9189', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- Summary
SELECT 
  'Big Wins Added' as status,
  COUNT(*) as total_big_wins,
  COUNT(DISTINCT wrestler_name) as unique_wrestlers,
  COUNT(DISTINCT weight_class) as weight_classes_with_big_wins
FROM win_alerts
WHERE is_seeded_win = true AND gender = 'Male';
