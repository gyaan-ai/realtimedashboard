-- Update 100 lbs women's seeded opponent matches
-- Jaclyn Bouzakis (NC) is the #1 seed at 100 lbs

-- Update Jaclyn Bouzakis's wins over seeded opponents
UPDATE live_matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Jaclyn Bouzakis'
AND opponent_name = 'Bella Manno'
AND weight_class = '100';

UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Jaclyn Bouzakis'
AND opponent_name = 'Peggy susan Dean'
AND weight_class = '100';

-- Update Yaleen Khang's loss to #5 seed
UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Yaleen Khang'
AND opponent_name = 'Peggy susan Dean'
AND weight_class = '100';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '100'
AND nc_wrestler_name IN ('Jaclyn Bouzakis', 'Yaleen Khang', 'Sydney Martin')
ORDER BY nc_wrestler_name, opponent_seed DESC NULLS LAST;
