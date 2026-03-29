-- Add Riley Johnson loss to Ema Durst in Consolation round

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
  'Riley Johnson',
  'Ema Durst',
  'IL',
  '138',
  'L',
  'VFA',
  8,
  10,
  'Consolation round',
  'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Riley Johnson'
    AND opponent_name = 'Ema Durst'
    AND weight_class = '138'
    AND round = 'Consolation round'
);

-- Recalculate Riley Johnson's record
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Riley Johnson' 
      AND weight_class = '138'
      AND result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Riley Johnson' 
      AND weight_class = '138'
      AND result = 'L'
  ),
  bracket_status = 'eliminated'
WHERE name = 'Riley Johnson' 
  AND weight_class = '138'
  AND gender = 'Female';
