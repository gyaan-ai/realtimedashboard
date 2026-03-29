-- Remove duplicate Cael Dunn big win entry
-- Keep the entry with complete information (opponent_state = 'GA', round info)
-- Delete the entry with incomplete information (opponent_state is NULL or empty)

DELETE FROM win_alerts
WHERE wrestler_name = 'Cael Dunn'
  AND weight_class = '215'
  AND opponent_name LIKE '%An%'
  AND (opponent_state IS NULL OR opponent_state = '')
  AND opponent_seed = 3;

-- Verify the remaining entry
SELECT 
  wrestler_name,
  weight_class,
  opponent_name,
  opponent_seed,
  win_type,
  score,
  is_seeded_win
FROM win_alerts
WHERE wrestler_name = 'Cael Dunn'
ORDER BY created_at DESC;
