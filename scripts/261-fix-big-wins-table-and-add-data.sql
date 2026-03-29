-- Fix win_alerts table structure and add all men's big wins

-- Step 1: Add missing columns to win_alerts table
ALTER TABLE win_alerts 
ADD COLUMN IF NOT EXISTS round TEXT,
ADD COLUMN IF NOT EXISTS opponent_state TEXT,
ADD COLUMN IF NOT EXISTS bout_number TEXT,
ADD COLUMN IF NOT EXISTS gender TEXT DEFAULT 'Male';

-- Step 2: Create indexes for faster queries
CREATE INDEX IF NOT EXISTS idx_win_alerts_seeded ON win_alerts(is_seeded_win) WHERE is_seeded_win = true;
CREATE INDEX IF NOT EXISTS idx_win_alerts_gender ON win_alerts(gender);

-- Step 3: Insert all men's big wins

-- 106 lbs
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Liam Myles', 'A. Hall', 17, 'MO', '106', 'DEC', '5-4', 'Round of 64', '5002', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 132 lbs
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('M. Johnson', 'T. Ineman', 31, 'OH', '132', 'DEC', '2-1', 'Consi of 64 #2', '5241', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 144 lbs
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('A. Ellison', 'K. Garvey', 25, 'CA', '144', 'DEC', '10-4', 'Round of 256', '9002', true, 'Male', NOW()),
('E. Horton', 'A. Campbell', 34, 'GA', '144', 'TF', '15-0 at 2:23', 'Consi of 64 #2', '9223', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 150 lbs - Bentley Sly's 6 big wins
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Bentley Sly', 'C. Ruble', 19, 'MO', '150', 'Fall', '7-3 at 4:49', 'Round of 32', '242', true, 'Male', NOW()),
('Bentley Sly', 'B. Pickett', 21, 'MD', '150', 'Fall', '11-0 at 2:50', 'Consi of 16 #2', '361', true, 'Male', NOW()),
('Bentley Sly', 'D. Wilson', 6, 'TX', '150', 'DEC', '4-1', 'Consi of 8 #1', '1061', true, 'Male', NOW()),
('Bentley Sly', 'C. Rutlin', 12, 'MO', '150', 'MD', '8-0', 'Consi of 8 #2', '1141', true, 'Male', NOW()),
('Bentley Sly', 'B. Hand', 9, 'VA', '150', 'MD', '8-0', 'Consi of 4', '1199', true, 'Male', NOW()),
('Bentley Sly', 'M. Petersen', 11, 'NE', '150', 'Fall', '7-0 at 1:58', 'Consi-Semis', '1239', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 157 lbs
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('L. Alston', 'D. Koch', 6, 'WI', '157', 'MD', '11-3', 'Consi of 16 #2', '7272', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- 215 lbs
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('C. Dunn', 'R. An', 3, 'GA', '215', 'DEC', '2-1', 'Round of 16', '9189', true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- Verify the data was inserted
SELECT 
  COUNT(*) as total_big_wins,
  COUNT(CASE WHEN gender = 'Male' THEN 1 END) as male_big_wins,
  COUNT(CASE WHEN gender = 'Female' THEN 1 END) as female_big_wins
FROM win_alerts 
WHERE is_seeded_win = true;
