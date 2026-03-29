-- Update 132 lbs matches with seeded opponents

-- Aiden White's seeded opponent matches
UPDATE live_matches 
SET opponent_seed = 4
WHERE nc_wrestler_name = 'Aiden White' 
  AND opponent_name = 'Dale Corbin' 
  AND weight_class = '132';

UPDATE live_matches 
SET opponent_seed = 26
WHERE nc_wrestler_name = 'Aiden White' 
  AND opponent_name = 'Marcus Heck' 
  AND weight_class = '132';

UPDATE live_matches 
SET opponent_seed = 33
WHERE nc_wrestler_name = 'Aiden White' 
  AND opponent_name = 'Mason Goelz' 
  AND weight_class = '132';

-- Tiaj Thao's seeded opponent match
UPDATE live_matches 
SET opponent_seed = 14
WHERE nc_wrestler_name = 'Tiaj Thao' 
  AND opponent_name = 'Angel Cejudo jr.' 
  AND weight_class = '132';

-- Cameron Gue's seeded opponent match
UPDATE live_matches 
SET opponent_seed = 31
WHERE nc_wrestler_name = 'Cameron Gue' 
  AND opponent_name = 'Tyler Ineman' 
  AND weight_class = '132';

-- Gavin Castillo's seeded opponent match
UPDATE live_matches 
SET opponent_seed = 24
WHERE nc_wrestler_name = 'Gavin Castillo' 
  AND opponent_name = 'Wyatt Lees' 
  AND weight_class = '132';

-- Cameron Massey's seeded opponent match
UPDATE live_matches 
SET opponent_seed = 17
WHERE nc_wrestler_name = 'Cameron Massey' 
  AND opponent_name = 'Mason Carlson' 
  AND weight_class = '132';

-- Mac Johnson's seeded opponent matches
UPDATE live_matches 
SET opponent_seed = 28
WHERE nc_wrestler_name = 'Mac Johnson' 
  AND opponent_name = 'Antonio Boni' 
  AND weight_class = '132';

UPDATE live_matches 
SET opponent_seed = 31
WHERE nc_wrestler_name = 'Mac Johnson' 
  AND opponent_name = 'Tyler Ineman' 
  AND weight_class = '132';

-- Fixed INSERT to match win_alerts table structure
-- Add Mac Johnson's big win over #31 T. Ineman to win_alerts
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  score,
  is_seeded_win
)
VALUES (
  'Mac Johnson',
  'T. Ineman',
  31,
  '132',
  'DEC',
  '2-1',
  true
)
ON CONFLICT DO NOTHING;

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '132'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
