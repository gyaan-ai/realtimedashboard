-- Update 138 lbs women's seeded opponent matches

-- Nola Walker lost to #3 Morgan Lucio (AZ)
UPDATE live_matches
SET opponent_seed = 3
WHERE nc_wrestler_name = 'Nola Walker'
AND opponent_name = 'Morgan Lucio'
AND weight_class = '138';

-- Mia Lavigne lost to #11 Jordyn Parker (TX)
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name = 'Mia Lavigne'
AND opponent_name = 'Jordyn Parker'
AND weight_class = '138';

-- Kierra Rush lost to #9 Vivienne Gitke (CO)
UPDATE live_matches
SET opponent_seed = 9
WHERE nc_wrestler_name = 'Kierra Rush'
AND opponent_name = 'Vivienne Gitke'
AND weight_class = '138';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '138'
AND opponent_seed IS NOT NULL
ORDER BY opponent_seed;
