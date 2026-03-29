-- Find and mark Aiden White's win over Heck (#26 seed) as notable

-- Update the match with opponent_seed
UPDATE live_matches
SET 
  opponent_seed = 26,
  is_notable = true
WHERE nc_wrestler_name = 'Aiden White'
  AND result = 'win'
  AND opponent_name ILIKE '%Heck%'
  AND status = 'completed';

-- Create win alert
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  score,
  opponent_seed,
  is_seeded_win
)
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  COALESCE(nc_score::text || '-' || opponent_score::text, 'N/A') as score,
  26,
  true
FROM live_matches
WHERE nc_wrestler_name = 'Aiden White'
  AND result = 'win'
  AND opponent_name ILIKE '%Heck%'
  AND status = 'completed'
  AND NOT EXISTS (
    SELECT 1 FROM win_alerts 
    WHERE wrestler_name = 'Aiden White' 
    AND opponent_name ILIKE '%Heck%'
  );

-- Show updated notable wins count
SELECT 
  'Total Notable Wins' as metric,
  COUNT(*) as count
FROM live_matches
WHERE result = 'win'
  AND opponent_seed IS NOT NULL
  AND status = 'completed';
