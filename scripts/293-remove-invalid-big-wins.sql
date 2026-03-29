-- Remove invalid big wins from win_alerts table

-- 1. Remove Eli Horton's win over A. Campbell (GA) - Campbell is NOT seeded
-- Eli Horton is #34 seed, but his opponent A. Campbell is not seeded at 144 lbs
DELETE FROM win_alerts
WHERE wrestler_name = 'E. Horton'
  AND opponent_name = 'A. Campbell'
  AND weight_class = '144';

-- 2. Remove any duplicate entries that might still exist
-- Keep only the most complete record (with opponent_state and round info)

-- Remove Lorenzo Alston duplicate (without state)
DELETE FROM win_alerts
WHERE wrestler_name = 'L. Alston'
  AND opponent_name = 'D. Koch'
  AND opponent_state IS NULL;

-- Remove Mac Johnson duplicate (without state)
DELETE FROM win_alerts
WHERE wrestler_name = 'Mac Johnson'
  AND opponent_name = 'T. Ineman'
  AND opponent_state IS NULL;

-- Remove M. Johnson duplicate if it exists (keep the one with full name "Mac Johnson")
DELETE FROM win_alerts
WHERE wrestler_name = 'M. Johnson'
  AND opponent_name = 'T. Ineman'
  AND opponent_state IS NULL;

-- 3. Remove Cael Dunn duplicate (without state)
DELETE FROM win_alerts
WHERE wrestler_name = 'Cael Dunn'
  AND opponent_name = 'R. An'
  AND opponent_state IS NULL;

-- 4. Remove any Carter Brown entry for Cael Dunn (this was a LOSS, not a win)
DELETE FROM win_alerts
WHERE wrestler_name = 'Cael Dunn'
  AND opponent_name = 'Carter Brown';

-- Verify remaining big wins
SELECT 
  wrestler_name,
  weight_class,
  opponent_name,
  opponent_seed,
  opponent_state,
  win_type,
  score,
  is_seeded_win
FROM win_alerts
WHERE is_seeded_win = true
ORDER BY weight_class::integer, opponent_seed;
