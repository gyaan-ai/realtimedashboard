-- Update opponent_seed for all 150 lbs matches where opponent was seeded
-- Bentley Sly (NC) is the #14 seed at 150 lbs

-- Royce Espinoza lost to #9 Brady Hand (VA)
UPDATE live_matches
SET opponent_seed = 9
WHERE nc_wrestler_name = 'Royce Espinoza'
  AND opponent_name = 'Brady Hand'
  AND weight_class = '150'
  AND opponent_state = 'VA';

-- Samuel Mcqueen lost to #5 Davis Parrow (MN)
UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Samuel Mcqueen'
  AND opponent_name = 'Davis Parrow'
  AND weight_class = '150'
  AND opponent_state = 'MN';

-- Khalif Rhodes lost to #17 Hudson Hohman (PA)
UPDATE live_matches
SET opponent_seed = 17
WHERE nc_wrestler_name = 'Khalif Rhodes'
  AND opponent_name = 'Hudson Hohman'
  AND weight_class = '150'
  AND opponent_state = 'PA';

-- Khalif Rhodes lost to #18 Travis Cardenas (AZ)
UPDATE live_matches
SET opponent_seed = 18
WHERE nc_wrestler_name = 'Khalif Rhodes'
  AND opponent_name = 'Travis Cardenas'
  AND weight_class = '150'
  AND opponent_state = 'AZ';

-- Bentley Sly's matches (he is #14 seed)
-- Beat #19 Chance Ruble (MO) - BIG WIN already recorded
UPDATE live_matches
SET opponent_seed = 19
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Chance Ruble'
  AND weight_class = '150'
  AND opponent_state = 'MO';

-- Lost to #3 Joseph Joyce (RI)
UPDATE live_matches
SET opponent_seed = 3
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Joseph Joyce'
  AND weight_class = '150'
  AND opponent_state = 'RI';

-- Beat #21 Brooklyn Pickett (MD) - BIG WIN already recorded
UPDATE live_matches
SET opponent_seed = 21
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Brooklyn Pickett'
  AND weight_class = '150'
  AND opponent_state = 'MD';

-- Beat #6 Dominic Wilson (TX) - BIG WIN already recorded
UPDATE live_matches
SET opponent_seed = 6
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Dominic Wilson'
  AND weight_class = '150'
  AND opponent_state = 'TX';

-- Beat #12 Colin Rutlin (MO) - BIG WIN already recorded
UPDATE live_matches
SET opponent_seed = 12
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Colin Rutlin'
  AND weight_class = '150'
  AND opponent_state = 'MO';

-- Beat #9 Brady Hand (VA) - BIG WIN already recorded
UPDATE live_matches
SET opponent_seed = 9
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Brady Hand'
  AND weight_class = '150'
  AND opponent_state = 'VA';

-- Beat #11 Mason Petersen (NE) - BIG WIN already recorded
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Mason Petersen'
  AND weight_class = '150'
  AND opponent_state = 'NE';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '150'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
