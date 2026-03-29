-- Update 120 lbs matches with seeded opponents

-- Matthew Akins lost to #8 A. Dodd (OH)
UPDATE live_matches
SET opponent_seed = 8
WHERE nc_wrestler_name = 'Matthew Akins'
  AND opponent_name = 'Ayden Dodd'
  AND weight_class = '120';

-- Anthony Barney lost to #18 J. Burke (NJ)
UPDATE live_matches
SET opponent_seed = 18
WHERE nc_wrestler_name = 'Anthony Barney'
  AND opponent_name = 'Jojo Burke'
  AND weight_class = '120';

-- Dino Lambos lost to #12 S. Wolford (PA)
UPDATE live_matches
SET opponent_seed = 12
WHERE nc_wrestler_name = 'Dino Lambos'
  AND opponent_name = 'Samuel Wolford'
  AND weight_class = '120';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result
FROM live_matches
WHERE weight_class = '120'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name;
