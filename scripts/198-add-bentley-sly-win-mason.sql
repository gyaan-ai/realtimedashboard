-- Add Bentley Sly's win over Mason Petersen (Fall 7-0 at 1:58)

-- Add the match with duplicate prevention
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  round,
  status
)
SELECT 
  'Bentley Sly',
  'Mason Petersen',
  'NE',
  '150',
  'W',
  'F',
  7,
  0,
  'Unknown',
  'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Bentley Sly'
    AND opponent_name = 'Mason Petersen'
    AND weight_class = '150'
);

-- Create win alert
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  score
)
SELECT 
  'Bentley Sly',
  'Mason Petersen',
  '150',
  'F',
  '7-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts
  WHERE wrestler_name = 'Bentley Sly'
    AND opponent_name = 'Mason Petersen'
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
