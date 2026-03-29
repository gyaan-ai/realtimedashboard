-- Update 160 lbs women's seeded opponent matches
-- Based on Super 32 seed list for 160 lbs girls division

-- Update seeded opponent matches
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Kaylah Evans'
AND opponent_name = 'Ella Poalillo'
AND weight_class = '160'
AND gender = 'Female';

UPDATE live_matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Michaila Johnson'
AND opponent_name = 'Kaili Manuel'
AND weight_class = '160'
AND gender = 'Female';

UPDATE live_matches
SET opponent_seed = 3
WHERE nc_wrestler_name = 'Kelly Mccarthy'
AND opponent_name = 'Olivia Georges'
AND weight_class = '160'
AND gender = 'Female';

UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Emma Yopp'
AND opponent_name = 'Matilda Hruby'
AND weight_class = '160'
AND gender = 'Female';

UPDATE live_matches
SET opponent_seed = 13
WHERE nc_wrestler_name = 'Casey Dixon'
AND opponent_name = 'Esperanza Calvillo'
AND weight_class = '160'
AND gender = 'Female';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '160'
AND gender = 'Female'
AND opponent_seed IS NOT NULL
ORDER BY opponent_seed;
