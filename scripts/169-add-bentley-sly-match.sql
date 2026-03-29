-- Add Bentley Sly's win over Colin Rutlin (MO) by MD 8-0

-- Add the match
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type, opponent_state)
SELECT 'Bentley Sly', '150', 'win', 'Colin Rutlin', 8, 0, 'MD', 'MO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
  AND opponent_name = 'Colin Rutlin'
);

-- Create win alert
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Bentley Sly', 'Colin Rutlin', '150', 'MD', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Bentley Sly' 
  AND opponent_name = 'Colin Rutlin'
);

-- Recalculate Bentley's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'loss') >= 2 THEN 'eliminated'
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'loss') = 0 THEN 'active'
    ELSE 'active'
  END
WHERE name = 'Bentley Sly';

-- Removed title column and added severity field
-- Create breaking news entry
INSERT INTO breaking_news (message, is_active, severity)
VALUES (
  '🔥 BENTLEY SLY WINS! Bentley Sly (NC) defeats Colin Rutlin (MO) by Major Decision, 8-0 at 150 lbs!',
  true,
  'high'
);

-- Show Bentley's updated record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly';
