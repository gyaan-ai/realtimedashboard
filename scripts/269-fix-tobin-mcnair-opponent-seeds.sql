-- Fix the incorrect seed numbers for Tobin McNair's opponents at 157 lbs
-- Bradley Williams is #11 seed (not #6)
-- Nolan Fellers is #12 seed (not #3)

-- Fixed column name from wrestler_name to nc_wrestler_name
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

-- Verify the corrections
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result
FROM live_matches
WHERE nc_wrestler_name IN ('Tobin McNair', 'Tobin Mcnair')
ORDER BY created_at;
