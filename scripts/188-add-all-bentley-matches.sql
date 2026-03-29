INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Gregory Harkey', 'IL', '150', 'W', 'MD', 8, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gregory Harkey' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Gunnar Gossett', 'OH', '150', 'W', 'DEC', 5, 3, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gunnar Gossett' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Chance Ruble', 'MO', '150', 'W', 'F', NULL, NULL, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Chance Ruble' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Joseph Joyce', 'RI', '150', 'L', 'F', NULL, NULL, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Joseph Joyce' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Brooklyn Pickett', 'MD', '150', 'W', 'F', NULL, NULL, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Brooklyn Pickett' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Dominic Wilson', 'TX', '150', 'W', 'DEC', 4, 1, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Dominic Wilson' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Colin Rutlin', 'MO', '150', 'W', 'MD', 8, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Colin Rutlin' 
    AND weight_class = '150'
);

INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Brady Hand', 'VA', '150', 'W', 'MD', 8, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Brady Hand' 
    AND weight_class = '150'
);

-- Create win alerts for all 7 wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Gregory Harkey', '150', 'MD', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gregory Harkey' 
    AND weight_class = '150'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Gunnar Gossett', '150', 'DEC', '5-3'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gunnar Gossett' 
    AND weight_class = '150'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Chance Ruble', '150', 'F', '4:49'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Chance Ruble' 
    AND weight_class = '150'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Brooklyn Pickett', '150', 'F', '2:50'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Brooklyn Pickett' 
    AND weight_class = '150'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Dominic Wilson', '150', 'DEC', '4-1'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Dominic Wilson' 
    AND weight_class = '150'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Colin Rutlin', '150', 'MD', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Colin Rutlin' 
    AND weight_class = '150'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Brady Hand', '150', 'MD', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Brady Hand' 
    AND weight_class = '150'
);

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

-- Show updated record
SELECT name, weight_class, wins, losses, bracket_status 
FROM nc_roster 
WHERE name = 'Bentley Sly' AND weight_class = '150';
