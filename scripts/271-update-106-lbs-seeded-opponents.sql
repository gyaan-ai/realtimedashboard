-- Update 106 lbs matches with correct opponent seeds based on full seed list

-- Fixed column name from wrestler_name to nc_wrestler_name
-- Christopher Thomas lost to #21 E. Restivo (PA)
UPDATE live_matches
SET opponent_seed = 21
WHERE nc_wrestler_name = 'Christopher Thomas'
  AND opponent_name = 'Evan Restivo'
  AND weight_class = '106';

-- Liam Myles beat #17 A. Hall (MO) - verify this is already set
UPDATE live_matches
SET opponent_seed = 17
WHERE nc_wrestler_name = 'Liam Myles'
  AND opponent_name = 'Alex Hall'
  AND weight_class = '106';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  result,
  win_type,
  round
FROM live_matches
WHERE weight_class = '106'
  AND nc_wrestler_name IN ('Liam Myles', 'Christopher Thomas')
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
