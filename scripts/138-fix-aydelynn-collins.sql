-- Fix Riley Collins name to Aydelynn Collins and add her match

-- First, check if Riley Collins exists and update to Aydelynn Collins
UPDATE nc_roster
SET name = 'Aydelynn Collins'
WHERE name = 'Riley Collins' 
  AND gender = 'Female'
  AND weight_class = '138';

-- Update any existing matches for Riley Collins to Aydelynn Collins
UPDATE live_matches
SET nc_wrestler_name = 'Aydelynn Collins'
WHERE nc_wrestler_name = 'Riley Collins'
  AND weight_class = '138';

-- Update any win alerts for Riley Collins to Aydelynn Collins
UPDATE win_alerts
SET wrestler_name = 'Aydelynn Collins'
WHERE wrestler_name = 'Riley Collins'
  AND weight_class = '138';

-- Now insert the match if it doesn't exist
INSERT INTO live_matches (
  nc_wrestler_name,
  weight_class,
  result,
  opponent_name,
  opponent_state,
  nc_score,
  opponent_score,
  win_type,
  is_notable,
  opponent_seed
)
SELECT 
  'Aydelynn Collins',
  '138',
  'loss',
  'Alanna Smith',
  'OH',
  0,
  4,
  'VFA',
  false,
  NULL
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Aydelynn Collins'
    AND opponent_name = 'Alanna Smith'
    AND weight_class = '138'
);

-- Update Aydelynn's record in nc_roster
UPDATE nc_roster
SET 
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Aydelynn Collins' 
      AND result = 'loss'
  ),
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Aydelynn Collins' 
      AND result = 'win'
  ),
  bracket_status = CASE
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Aydelynn Collins' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Aydelynn Collins';

-- Show the updated wrestler
SELECT * FROM nc_roster WHERE name = 'Aydelynn Collins';
