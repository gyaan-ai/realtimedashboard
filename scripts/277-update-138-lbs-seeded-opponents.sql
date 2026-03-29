-- Update 138 lbs matches with seeded opponent information
-- Based on Super 32 seed list for 138 lbs weight class

-- Update Samuel Gantt's loss to #1 T. Dekraker (FL)
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Samuel Gantt'
  AND opponent_name = 'Tyler Dekraker'
  AND weight_class = '138';

-- Update Aidan Szewczyk's loss to #13 V. Popadiuc (NM)
UPDATE live_matches
SET opponent_seed = 13
WHERE nc_wrestler_name = 'Aidan Szewczyk'
  AND opponent_name = 'Valentine Popadiuc'
  AND weight_class = '138';

-- Update Josh Brezac's loss to #14 A. Ellis (UT)
UPDATE live_matches
SET opponent_seed = 14
WHERE nc_wrestler_name = 'Josh Brezac'
  AND opponent_name = 'Austin Ellis'
  AND weight_class = '138';

-- Update Gabe Rogers's loss to #2 S. Herring (PA)
UPDATE live_matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Gabe Rogers'
  AND opponent_name = 'Sam Herring'
  AND weight_class = '138';

-- Update Gabe Rogers's loss to #12 C. Borge (MO)
UPDATE live_matches
SET opponent_seed = 12
WHERE nc_wrestler_name = 'Gabe Rogers'
  AND opponent_name LIKE '%Borge'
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
  AND nc_wrestler_name IN ('Samuel Gantt', 'Aidan Szewczyk', 'Josh Brezac', 'Gabe Rogers')
ORDER BY nc_wrestler_name, opponent_seed;
