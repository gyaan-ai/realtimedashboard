-- Add all women's big wins to the database

-- 106 lbs - Jaclyn Bouzakis (2 big wins)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Jaclyn Bouzakis', 'P. Dean', 5, 'CO', '106', 'VFA', '8-0 at 1:31', 'Semi-Finals', '9705', true, 'Female', NOW()),
('Jaclyn Bouzakis', 'B. Manno', 2, 'NJ', '106', 'VSU', '11-0 at 1:54', 'Finals', '9780', true, 'Female', NOW());

-- 127 lbs - Lauren Samuel (1 big win)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES ('Lauren Samuel', 'V. Carbonaro', 4, 'NJ', '127', 'VIN', '6-6 at 2:33', 'Round of 32', '9209', true, 'Female', NOW());

-- 132 lbs - Isabella Hernandez and Iyanna Crawford (3 big wins)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Isabella Hernandez', 'J. Hernandez', 11, 'NY', '132', 'VPO', '9-0', 'Round of 32', '9230', true, 'Female', NOW()),
('Iyanna Crawford', 'K. Doughty', 3, 'CO', '132', 'VPO1', '13-6', 'Round of 16', '9485', true, 'Female', NOW()),
('Isabella Hernandez', 'K. Doughty', 3, 'CO', '132', 'VSU1', '14-4 at 4:00', 'Consi of 8 #1', '9632', true, 'Female', NOW());

-- 144 lbs - Faith Bane, Tessa Williams, A. Pranka (6 big wins)
INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES 
('Tessa Williams', 'A. Rogotzke', 11, 'MN', '144', 'VPO1', '10-4', 'Round of 32', '9262', true, 'Female', NOW()),
('Tessa Williams', 'A. Briggs', 6, 'FL', '144', 'VPO1', '8-3', 'Round of 16', '9518', true, 'Female', NOW()),
('A. Pranka', 'A. Rogotzke', 11, 'MN', '144', 'VFA', '4-2 at 0:53', 'Consi of 32 #2', '9384', true, 'Female', NOW()),
('Faith Bane', 'D. Collins', 13, 'WI', '144', 'VFA', '8-0 at 1:22', 'Consi of 16 #2', '9592', true, 'Female', NOW()),
('Faith Bane', 'L. Risler', 7, 'WI', '144', 'VSU1', '13-2 at 3:58', 'Consi of 8 #2', '9670', true, 'Female', NOW()),
('Faith Bane', 'G. Brus', 5, 'IA', '144', 'VPO', '2-0', 'Consi of 4', '9735', true, 'Female', NOW());

-- Verify the data
SELECT 
  wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  round,
  gender
FROM win_alerts 
WHERE is_seeded_win = true AND gender = 'Female'
ORDER BY weight_class, opponent_seed DESC;
