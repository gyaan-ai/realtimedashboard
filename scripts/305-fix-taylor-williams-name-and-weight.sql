-- Fix Taylor Williams name and weight class in win_alerts
-- She was incorrectly entered as "Tessa Williams" at 144 lbs
-- Correct name is "Taylor Williams" at 148 lbs

UPDATE win_alerts
SET 
  wrestler_name = 'Taylor Williams',
  weight_class = '148'
WHERE wrestler_name = 'Tessa Williams'
  AND weight_class = '144'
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
WHERE wrestler_name = 'Taylor Williams'
  AND gender = 'Female'
ORDER BY opponent_seed;
