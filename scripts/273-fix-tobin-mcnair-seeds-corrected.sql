-- Fix Tobin McNair's opponent seeds at 157 lbs
-- Bradley Williams = #11 seed, Nolan Fellers = #12 seed

UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name IN ('Tobin McNair', 'Tobin Mcnair')
  AND opponent_name = 'Bradley Williams'
  AND weight_class = 157;

UPDATE live_matches
SET opponent_seed = 12
WHERE nc_wrestler_name IN ('Tobin McNair', 'Tobin Mcnair')
  AND opponent_name = 'Nolan Fellers'
  AND weight_class = 157;

SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result
FROM live_matches
WHERE nc_wrestler_name IN ('Tobin McNair', 'Tobin Mcnair')
ORDER BY created_at;
