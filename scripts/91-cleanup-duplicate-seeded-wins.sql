-- Check all matches for Cael Dunn and Aaron Ellison to identify duplicates
SELECT 
  id,
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Aaron Ellison')
ORDER BY nc_wrestler_name, created_at;

-- Delete the duplicate matches created by Script 90
-- (These are the ones with opponent_seed populated that were just created)
DELETE FROM live_matches
WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Ronan An'
  AND opponent_seed = 3;

DELETE FROM live_matches
WHERE nc_wrestler_name = 'Aaron Ellison' 
  AND opponent_name = 'Jayden Stone'
  AND opponent_seed = 25;

-- Show remaining matches after cleanup
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  result
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Aaron Ellison')
ORDER BY nc_wrestler_name;
