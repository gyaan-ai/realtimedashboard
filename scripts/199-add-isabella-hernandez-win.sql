-- Add Isabella Hernandez WIN vs Myla Good (PA) - VSU 10-0 at 0:41 - Consolation round
-- Record: 3-1

-- Add the match if it doesn't exist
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
  'Isabella Hernandez',
  'Myla Good',
  'PA',
  '132',
  'W',
  'VSU',
  10,
  0,
  'Consolation round',
  'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Isabella Hernandez'
    AND opponent_name = 'Myla Good'
    AND weight_class = '132'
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
  'Isabella Hernandez',
  'Myla Good',
  '132',
  'VSU 10-0 at 0:41',
  '10-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts
  WHERE wrestler_name = 'Isabella Hernandez'
    AND opponent_name = 'Myla Good'
    AND weight_class = '132'
);

-- Recalculate Isabella Hernandez's record
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Isabella Hernandez' 
      AND weight_class = '132'
      AND result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Isabella Hernandez' 
      AND weight_class = '132'
      AND result = 'L'
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches 
      WHERE nc_wrestler_name = 'Isabella Hernandez' 
        AND weight_class = '132'
        AND result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Isabella Hernandez'
  AND weight_class = '132'
  AND gender = 'F';
