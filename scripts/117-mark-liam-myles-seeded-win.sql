-- Find Liam Myles' existing win over Hall and mark it as notable with seed #17

-- Update the match with opponent_seed and mark as notable
UPDATE live_matches
SET 
  opponent_seed = 17,
  is_notable = true
WHERE nc_wrestler_name = 'Liam Myles'
  AND result = 'win'
  AND opponent_name ILIKE '%Hall%'
  AND status = 'completed';

-- Create win alert for the seeded win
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
  COALESCE(nc_score::text || '-' || opponent_score::text, 'N/A'),
  17,
  true
FROM live_matches
WHERE nc_wrestler_name = 'Liam Myles'
  AND result = 'win'
  AND opponent_name ILIKE '%Hall%'
  AND status = 'completed'
  AND NOT EXISTS (
    SELECT 1 FROM win_alerts 
    WHERE wrestler_name = 'Liam Myles' 
    AND opponent_name ILIKE '%Hall%'
  );

-- Show updated notable wins count
SELECT 'Total Notable Wins' as metric, COUNT(*) as count
FROM live_matches
WHERE result = 'win'
  AND opponent_seed IS NOT NULL
  AND is_notable = true
  AND status = 'completed';
