-- Find all wins by the 3 wrestlers who beat seeded opponents
-- and show which ones have opponent_seed populated

SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  opponent_seed,
  is_notable,
  CASE 
    WHEN opponent_seed IS NULL THEN '❌ MISSING SEED'
    ELSE '✅ HAS SEED'
  END as seed_status
FROM live_matches
WHERE result = 'win'
  AND nc_wrestler_name IN ('Cael Dunn', 'Bentley Sly', 'Aaron Ellison')
ORDER BY nc_wrestler_name, opponent_name;

-- Count by wrestler
SELECT 
  nc_wrestler_name,
  COUNT(*) as total_wins,
  COUNT(opponent_seed) as wins_with_seed,
  COUNT(*) - COUNT(opponent_seed) as wins_missing_seed
FROM live_matches
WHERE result = 'win'
  AND nc_wrestler_name IN ('Cael Dunn', 'Bentley Sly', 'Aaron Ellison')
GROUP BY nc_wrestler_name
ORDER BY nc_wrestler_name;
