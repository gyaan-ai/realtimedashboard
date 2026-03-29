-- Update 190 lbs seeded opponent matches

-- Brieon Mayfield lost to #1 Lucas Ricketts (KY)
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Brieon Mayfield'
  AND opponent_name = 'Lucas Ricketts'
  AND weight_class = '190';

-- Logan Mumy lost to #24 Elijah Hawes (UT)
UPDATE live_matches
SET opponent_seed = 24
WHERE nc_wrestler_name = 'Logan Mumy'
  AND opponent_name = 'Elijah Hawes'
  AND weight_class = '190';

-- Deyari El-amin lost to #20 Tad Forsyth (KS)
UPDATE live_matches
SET opponent_seed = 20
WHERE nc_wrestler_name = 'Deyari El-amin'
  AND opponent_name = 'Tad Forsyth'
  AND weight_class = '190';

-- Dominic Hittepole lost to #25 Holden Hoiness (MT)
UPDATE live_matches
SET opponent_seed = 25
WHERE nc_wrestler_name = 'Dominic Hittepole'
  AND opponent_name = 'Holden Hoiness'
  AND weight_class = '190';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '190'
  AND opponent_seed IS NOT NULL
ORDER BY opponent_seed;
