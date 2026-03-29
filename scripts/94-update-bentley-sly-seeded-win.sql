-- Update Bentley Sly's win against Ruble with seed #19

-- First, show Bentley Sly's current matches
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  opponent_seed,
  is_notable
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
ORDER BY created_at;

-- Update the match against Ruble to include seed #19
UPDATE live_matches
SET 
  opponent_seed = 19,
  is_notable = true
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name ILIKE '%Ruble%'
  AND result = 'win'
RETURNING nc_wrestler_name, opponent_name, opponent_seed, is_notable;

-- Create win alert for this seeded win (removed ON CONFLICT clause)
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  score,
  is_seeded_win
)
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  CONCAT(nc_score::text, '-', opponent_score::text),
  true
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name ILIKE '%Ruble%'
  AND result = 'win'
  AND opponent_seed = 19;

-- Show all seeded wins
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  is_notable
FROM live_matches
WHERE opponent_seed IS NOT NULL
  AND result = 'win'
ORDER BY opponent_seed;
