-- Update 112 lbs women's seeded opponent matches

-- Zainab Hijawi lost to #1 Morgan Turner (IL)
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Zainab Hijawi'
  AND opponent_name = 'Morgan Turner'
  AND weight_class = '112';

-- Savannah Kerr lost to #6 Killian Evans (MO)
UPDATE live_matches
SET opponent_seed = 6
WHERE nc_wrestler_name = 'Savannah Kerr'
  AND opponent_name = 'Killian Evans'
  AND weight_class = '112';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '112'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
