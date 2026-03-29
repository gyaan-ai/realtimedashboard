-- Fix Lauren Samuel's weight class from 127 to 124 in win_alerts table

-- Update the win_alerts entry for Lauren Samuel
UPDATE win_alerts
SET weight_class = '124'
WHERE wrestler_name = 'Lauren Samuel'
  AND opponent_name = 'V. Carbonaro'
  AND weight_class = '127'
  AND gender = 'Female';

-- Verify the fix
SELECT 
  wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  score,
  round
FROM win_alerts 
WHERE wrestler_name = 'Lauren Samuel'
  AND gender = 'Female';
