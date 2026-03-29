-- Update 132 lbs women's seeded opponent matches

-- Lilyann Blair lost to #1 L. VonGonten (TX)
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Lilyann Blair'
AND opponent_name = 'Landri Vongonten'
AND weight_class = '132';

-- Kate Hayes lost to #2 C. Mcnulty (MA)
UPDATE live_matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Kate Hayes'
AND opponent_name = 'Corynne Mcnulty'
AND weight_class = '132';

-- Julia Mcgee lost to #4 C. Hilton (TN)
UPDATE live_matches
SET opponent_seed = 4
WHERE nc_wrestler_name = 'Julia Mcgee'
AND opponent_name = 'Caroline Hilton'
AND weight_class = '132';

-- Isabella Hernandez beat #11 J. Hernandez (NY) - confirm seed
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name = 'Isabella Hernandez'
AND opponent_name = 'Julianna Hernandez'
AND weight_class = '132';

-- Show results
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '132'
AND nc_wrestler_name IN ('Lilyann Blair', 'Kate Hayes', 'Julia Mcgee', 'Isabella Hernandez')
AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
