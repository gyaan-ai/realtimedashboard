-- Remove duplicate matches for Tobin McNair
-- Keep the records with proper name capitalization "Tobin McNair" (capital N)
-- Delete the duplicates with "Tobin Mcnair" (lowercase n) and "Unknown round"

DELETE FROM live_matches
WHERE nc_wrestler_name = 'Tobin Mcnair'
  AND opponent_name IN ('Bradley Williams', 'Nolan Fellers')
  AND round = 'Unknown round';

-- Verify the cleanup
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  opponent_state,
  nc_score,
  opponent_score,
  result,
  win_type,
  round
FROM live_matches
WHERE nc_wrestler_name ILIKE '%tobin%mcnair%'
ORDER BY opponent_name;
