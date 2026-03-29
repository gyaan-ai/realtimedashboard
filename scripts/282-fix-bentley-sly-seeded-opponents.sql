-- Fix Bentley Sly's seeded opponent matches
-- The opponent_state values in the database are incorrect, so we update based on opponent_name only
-- and also correct the opponent_state values to match the actual seed list

-- Update Chance Ruble (database shows VA, should be MO) - #19 seed
UPDATE live_matches
SET opponent_seed = 19,
    opponent_state = 'MO'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Chance Ruble'
  AND weight_class = '150';

-- Update Brooklyn Pickett (database shows VA, should be MD) - #21 seed
UPDATE live_matches
SET opponent_seed = 21,
    opponent_state = 'MD'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Brooklyn Pickett'
  AND weight_class = '150';

-- Update Dominic Wilson (database shows VA, should be TX) - #6 seed
UPDATE live_matches
SET opponent_seed = 6,
    opponent_state = 'TX'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Dominic Wilson'
  AND weight_class = '150';

-- Update Colin Rutlin (database shows VA, should be MO) - #12 seed
UPDATE live_matches
SET opponent_seed = 12,
    opponent_state = 'MO'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Colin Rutlin'
  AND weight_class = '150';

-- Update Joseph Joyce (database shows PA, should be RI) - #3 seed (loss)
UPDATE live_matches
SET opponent_seed = 3,
    opponent_state = 'RI'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND opponent_name = 'Joseph Joyce'
  AND weight_class = '150';

-- Verify all updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND weight_class = '150'
ORDER BY opponent_seed NULLS LAST, opponent_name;
