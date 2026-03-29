-- Check if the 3 seeded wins have opponent_seed populated and match the Notable Wins query

-- 1. Check the 3 specific seeded wins
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  opponent_rank,
  result,
  status,
  weight_class,
  win_type,
  is_notable
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Bentley Sly', 'Aaron Ellison')
  AND result = 'win'
ORDER BY nc_wrestler_name;

-- 2. Check ALL wins with opponent_seed or opponent_rank (this is what the dashboard queries)
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  opponent_rank,
  result,
  status,
  weight_class,
  win_type,
  is_notable
FROM live_matches
WHERE status = 'completed'
  AND result = 'win'
  AND (opponent_rank IS NOT NULL OR opponent_seed IS NOT NULL)
ORDER BY opponent_seed NULLS LAST, opponent_rank NULLS LAST;

-- 3. Count total notable wins (should be 3)
SELECT COUNT(*) as total_notable_wins
FROM live_matches
WHERE status = 'completed'
  AND result = 'win'
  AND (opponent_rank IS NOT NULL OR opponent_seed IS NOT NULL);

-- 4. Check if there are any issues with the data
SELECT 
  'Missing opponent_seed' as issue,
  COUNT(*) as count
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Bentley Sly', 'Aaron Ellison')
  AND result = 'win'
  AND opponent_seed IS NULL
UNION ALL
SELECT 
  'Status not completed' as issue,
  COUNT(*) as count
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Bentley Sly', 'Aaron Ellison')
  AND result = 'win'
  AND status != 'completed';
