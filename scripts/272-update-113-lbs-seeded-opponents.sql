-- Update 113 lbs matches with seeded opponents

-- Daniel Mcdermott lost to #17 J. Vang (CA)
UPDATE live_matches
SET opponent_seed = 17
WHERE nc_wrestler_name = 'Daniel Mcdermott'
  AND opponent_name = 'Jax Vang'
  AND weight_class = '113';

-- Denzel Benton lost to #23 S. Joyce (NJ)
UPDATE live_matches
SET opponent_seed = 23
WHERE nc_wrestler_name = 'Denzel Benton'
  AND opponent_name = 'Shiloh Joyce'
  AND weight_class = '113';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type,
  round
FROM live_matches
WHERE weight_class = '113'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
