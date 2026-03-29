-- Update 95 lbs women's seeded opponent matches

-- Bella Johnson lost to #7 Lily Enos (IL)
UPDATE live_matches
SET opponent_seed = 7
WHERE nc_wrestler_name = 'Bella Johnson'
  AND opponent_name = 'Lily Enos'
  AND weight_class = '95';

-- Bella Johnson lost to #8 Katelyn Rowles (IN)
UPDATE live_matches
SET opponent_seed = 8
WHERE nc_wrestler_name = 'Bella Johnson'
  AND opponent_name = 'Katelyn Rowles'
  AND weight_class = '95';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '95'
  AND nc_wrestler_name = 'Bella Johnson'
ORDER BY opponent_seed;
