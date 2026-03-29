-- Clean up duplicate win_alerts entries
-- Keep the most complete record for each wrestler/opponent combination

-- Delete duplicate Aaron Ellison entries, keeping the one with round and opponent_state
DELETE FROM win_alerts
WHERE id IN (
  'f4f600bc-a87e-4a05-b169-55029ecf6be4',
  '51a8ee20-2df2-4af6-835b-c94803ce67f9'
);

-- Verify remaining win_alerts
SELECT 
  wrestler_name,
  opponent_name,
  opponent_seed,
  win_type,
  score,
  round,
  opponent_state,
  created_at
FROM win_alerts
WHERE wrestler_name = 'Aaron Ellison'
ORDER BY created_at DESC;
