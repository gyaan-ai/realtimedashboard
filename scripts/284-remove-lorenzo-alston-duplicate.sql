-- Remove duplicate Lorenzo Alston vs Koch match
-- Keep the entry with full name "Declan Koch", delete the one with just "Koch"

DELETE FROM live_matches
WHERE nc_wrestler_name = 'Lorenzo Alston'
  AND opponent_name = 'Koch'
  AND weight_class = '157';

-- Verify the cleanup
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  opponent_state,
  result,
  win_type
FROM live_matches
WHERE nc_wrestler_name = 'Lorenzo Alston'
  AND weight_class = '157'
ORDER BY opponent_name;
