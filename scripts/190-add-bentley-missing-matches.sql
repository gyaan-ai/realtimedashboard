-- Add Bentley Sly's 7 missing matches (excluding Brady Hand which already exists)

-- WIN 1: Gregory Harkey - Fall 3:48
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Gregory Harkey', 'VA', '150', 'W', 'F', 0, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gregory Harkey' 
    AND weight_class = '150'
);

-- WIN 2: Gunnar Gossett - Fall 1:43
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Gunnar Gossett', 'TN', '150', 'W', 'F', 0, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gunnar Gossett' 
    AND weight_class = '150'
);

-- WIN 3: Chance Ruble - Fall 1:00
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Chance Ruble', 'OH', '150', 'W', 'F', 0, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Chance Ruble' 
    AND weight_class = '150'
);

-- WIN 4: Brooklyn Pickett - Fall 1:30
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Brooklyn Pickett', 'GA', '150', 'W', 'F', 0, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Brooklyn Pickett' 
    AND weight_class = '150'
);

-- WIN 5: Dominic Wilson - Tech Fall 16-1
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Dominic Wilson', 'PA', '150', 'W', 'TF', 16, 1, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Dominic Wilson' 
    AND weight_class = '150'
);

-- WIN 6: Colin Rutlin - Decision 7-2
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Colin Rutlin', 'IL', '150', 'W', 'DEC', 7, 2, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Colin Rutlin' 
    AND weight_class = '150'
);

-- LOSS: Joseph Joyce - Decision 2-5
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Joseph Joyce', 'OH', '150', 'L', 'DEC', 2, 5, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Joseph Joyce' 
    AND weight_class = '150'
);

-- Create win alerts for the 6 wins (excluding Brady Hand which should already have one)
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Gregory Harkey', '150', 'F', 'Fall 3:48'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND opponent_name = 'Gregory Harkey');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Gunnar Gossett', '150', 'F', 'Fall 1:43'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND opponent_name = 'Gunnar Gossett');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Chance Ruble', '150', 'F', 'Fall 1:00'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND opponent_name = 'Chance Ruble');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Brooklyn Pickett', '150', 'F', 'Fall 1:30'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND opponent_name = 'Brooklyn Pickett');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Dominic Wilson', '150', 'TF', '16-1'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND opponent_name = 'Dominic Wilson');

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Colin Rutlin', '150', 'DEC', '7-2'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Bentley Sly' AND opponent_name = 'Colin Rutlin');

-- Recalculate Bentley's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'L'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'L') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Bentley Sly' AND weight_class = '150';

-- Show final result
SELECT name, weight_class, wins, losses, bracket_status 
FROM nc_roster 
WHERE name = 'Bentley Sly' AND weight_class = '150';
