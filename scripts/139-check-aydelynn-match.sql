-- Check if Aydelynn Collins' match against Alanna Smith exists
SELECT 
  id,
  nc_wrestler_name,
  weight_class,
  result,
  opponent_name,
  opponent_state,
  nc_score,
  opponent_score,
  win_type,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Aydelynn%'
  OR nc_wrestler_name ILIKE '%Collins%'
ORDER BY created_at DESC;

-- If the match doesn't exist, insert it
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
  null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Aydelynn Collins'
    AND opponent_name = 'Alanna Smith'
    AND weight_class = '138'
);

-- Update her record
UPDATE nc_roster
SET 
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Aydelynn Collins' AND result = 'loss'),
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Aydelynn Collins' AND result = 'win'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Aydelynn Collins' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END,
  updated_at = NOW()
WHERE name = 'Aydelynn Collins';
