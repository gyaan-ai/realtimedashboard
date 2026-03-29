INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, status)
SELECT 'Bentley Sly', 'Brady Hand', 'VA', '150', 'W', 'MD', 8, 0, 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
  AND opponent_name = 'Brady Hand' 
  AND weight_class = '150'
);

-- Create win alert
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Brady Hand', '150', 'MD', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
  AND opponent_name = 'Brady Hand' 
  AND weight_class = '150'
);

-- Update Bentley Sly's record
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
