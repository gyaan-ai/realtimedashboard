-- Update 285 lbs seeded opponent matches

-- Zack Knott lost to #5 Logan Tollison (MI)
UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Zack Knott'
  AND opponent_name = 'Logan Tollison'
  AND weight_class = '285';

-- Zack Knott lost to #11 Leland Day (CO)
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name = 'Zack Knott'
  AND opponent_name = 'Leland Day'
  AND weight_class = '285';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE nc_wrestler_name = 'Zack Knott'
  AND weight_class = '285'
ORDER BY opponent_seed;
