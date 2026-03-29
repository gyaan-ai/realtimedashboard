-- Update 118 lbs women's seeded opponent matches

-- Veronika Wilson lost to #7 Kendal Haynie (FL)
UPDATE live_matches
SET opponent_seed = 7
WHERE nc_wrestler_name = 'Veronika Wilson'
AND opponent_name = 'Kendal Haynie'
AND weight_class = '118';

-- Jiselle Riley lost to #9 Olivia Kearns (PA)
UPDATE live_matches
SET opponent_seed = 9
WHERE nc_wrestler_name = 'Jiselle Riley'
AND opponent_name = 'Olivia Kearns'
AND weight_class = '118';

-- Layla Abdenbi lost to #5 Winter West (WA)
UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Layla Abdenbi'
AND opponent_name = 'Winter West'
AND weight_class = '118';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '118'
AND opponent_seed IS NOT NULL
ORDER BY opponent_seed;
