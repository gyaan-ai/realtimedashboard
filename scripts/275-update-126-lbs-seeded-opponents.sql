-- Update 126 lbs matches with seeded opponents

-- Jekai Sedgwick lost to #18 E. Albanese (PA)
UPDATE live_matches
SET opponent_seed = 18
WHERE nc_wrestler_name = 'Jekai Sedgwick'
  AND opponent_name = 'Emilio Albanese'
  AND weight_class = '126';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result
FROM live_matches
WHERE weight_class = '126'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name;
