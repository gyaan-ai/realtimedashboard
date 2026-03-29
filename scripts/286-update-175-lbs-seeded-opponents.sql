-- Update 175 lbs seeded opponent matches

-- Fares Alkurdasi lost to #2 Waylon Cressell (IA)
UPDATE live_matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Fares Alkurdasi'
  AND opponent_name = 'Waylon Cressell'
  AND weight_class = '175';

-- Andrew Meadows lost to #9 Brennan Warwick (OH)
UPDATE live_matches
SET opponent_seed = 9
WHERE nc_wrestler_name = 'Andrew Meadows'
  AND opponent_name = 'Brennan Warwick'
  AND weight_class = '175';

-- Andrew Meadows lost to #23 Casey Liess (NY)
UPDATE live_matches
SET opponent_seed = 23
WHERE nc_wrestler_name = 'Andrew Meadows'
  AND opponent_name = 'Casey Liess'
  AND weight_class = '175';

-- Cameron Perryman lost to #12 Noah Tucker (MD)
UPDATE live_matches
SET opponent_seed = 12
WHERE nc_wrestler_name = 'Cameron Perryman'
  AND opponent_name = 'Noah Tucker'
  AND weight_class = '175';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '175'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
