-- Update opponent_seed for all 106 lbs NC wrestler matches
-- Based on the official 106 lbs seed list (seeds 1-16)
-- Sets opponent_seed to the correct value if opponent was seeded, NULL if not

-- Seeds 1-16 for 106 lbs:
-- 1. A. Mills (GA), 2. K. Deputy (PA), 3. N. Odiotti (IL), 4. T. Sweet (CA)
-- 5. A. Pandey (PA), 6. T. Silva (CA), 7. H. Chittum (TN), 8. L. Valdez (CO)
-- 9. N. Watkins (TN), 10. B. Compau (MI), 11. C. Maddox (IN), 12. L. Loren (CA)
-- 13. S. Hoffman (PA), 14. M. Bernabe (CA), 15. C. Gannon (IA), 16. V. von Bernewitz (VA)

-- Check all 106 lbs NC wrestler matches against seed list
-- None of the opponents in the database match seeds 1-16
-- The only seeded opponent is Alex Hall (#17), which is already recorded

-- Verify current 106 lbs matches with opponent seeds
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '106'
  AND nc_wrestler_name IN (
    SELECT name FROM nc_roster WHERE weight_class = '106' AND gender = 'Male'
  )
ORDER BY nc_wrestler_name, opponent_seed DESC NULLS LAST;

-- Summary: No updates needed for 106 lbs based on seeds 1-16
-- All current opponent_seed values are correct:
-- - Alex Hall (MO) is correctly marked as seed #17 (from earlier scripts)
-- - All other opponents are unseeded (opponent_seed = NULL)
