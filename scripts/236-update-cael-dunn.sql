-- Delete existing Cael Dunn matches at 215 lbs
DELETE FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND weight_class = '215';

-- Insert updated Cael Dunn matches (2-2 record)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status) VALUES
('Cael Dunn', 'Carter Brown', 'MO', '215', 0, 0, 'Loss', 'F at 2:39', 'Unknown round', 'completed'),
('Cael Dunn', 'Daniel (mick) Moylan', 'CA', '215', 0, 5, 'Loss', 'DEC 5-0', 'Unknown round', 'completed'),
('Cael Dunn', 'Xavier Bitner', 'IL', '215', 0, 0, 'Win', 'F at 1:15', 'Unknown round', 'completed'),
('Cael Dunn', 'Ronan An', 'GA', '215', 2, 1, 'Win', 'DEC 2-1 UTB', 'Unknown round', 'completed');

-- Recalculate Cael Dunn's record
UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND weight_class = '215' AND LOWER(result) IN ('w', 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND weight_class = '215' AND LOWER(result) IN ('l', 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND weight_class = '215' AND LOWER(result) IN ('l', 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Cael Dunn' AND weight_class = '215' AND gender = 'Male';

-- Verify Cael Dunn's updated record
SELECT name, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name = 'Cael Dunn' AND weight_class = '215' AND gender = 'Male';
