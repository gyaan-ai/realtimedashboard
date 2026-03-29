-- Review all big wins for integrity
-- Check all entries in win_alerts table

SELECT 
  wrestler_name,
  weight_class,
  opponent_name,
  opponent_seed,
  opponent_state,
  win_type,
  score,
  round,
  is_seeded_win,
  created_at
FROM win_alerts
WHERE is_seeded_win = true
ORDER BY weight_class::integer, opponent_seed;
