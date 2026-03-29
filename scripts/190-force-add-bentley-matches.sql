INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
VALUES 
  ('Bentley Sly', 'Gregory Harkey', 'VA', '150', 'W', 'F', NULL, NULL, 'completed'),
  ('Bentley Sly', 'Gunnar Gossett', 'GA', '150', 'W', 'F', NULL, NULL, 'completed'),
  ('Bentley Sly', 'Chance Ruble', 'OH', '150', 'W', 'DEC', 5, 2, 'completed'),
  ('Bentley Sly', 'Brooklyn Pickett', 'TX', '150', 'W', 'F', NULL, NULL, 'completed'),
  ('Bentley Sly', 'Dominic Wilson', 'PA', '150', 'W', 'F', NULL, NULL, 'completed'),
  ('Bentley Sly', 'Colin Rutlin', 'PA', '150', 'W', 'F', NULL, NULL, 'completed'),
  ('Bentley Sly', 'Joseph Joyce', 'PA', '150', 'L', 'DEC', 2, 3, 'completed');

-- Create win alerts for the 6 wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES 
  ('Bentley Sly', 'Gregory Harkey', '150', 'F', 'Fall'),
  ('Bentley Sly', 'Gunnar Gossett', '150', 'F', 'Fall'),
  ('Bentley Sly', 'Chance Ruble', '150', 'DEC', '5-2'),
  ('Bentley Sly', 'Brooklyn Pickett', '150', 'F', 'Fall'),
  ('Bentley Sly', 'Dominic Wilson', '150', 'F', 'Fall'),
  ('Bentley Sly', 'Colin Rutlin', '150', 'F', 'Fall');

-- Force update Bentley's record to 7-1
UPDATE nc_roster
SET wins = 7,
    losses = 1,
    bracket_status = 'active'
WHERE name = 'Bentley Sly' AND weight_class = '150';

-- Show final result
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly' AND weight_class = '150';
