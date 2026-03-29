-- Update 124 lbs women's seeded opponent matches

-- Lauren Samuel beat #4 V. Carbonaro (NJ) - Big win already in win_alerts
UPDATE live_matches
SET opponent_seed = 4
WHERE nc_wrestler_name = 'Lauren Samuel'
AND opponent_name = 'Victoria Carbonaro'
AND weight_class = '124';

-- Claire Ballard lost to #1 E. Elison (CA)
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Claire Ballard'
AND opponent_name = 'Epenesa Elison'
AND weight_class = '124';

-- Abby Milbery lost to #3 N. Kalamau (HI)
UPDATE live_matches
SET opponent_seed = 3
WHERE nc_wrestler_name = 'Abby Milbery'
AND opponent_name = 'Nahenahe Kalamau'
AND weight_class = '124';

-- Verify updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '124'
AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name;
