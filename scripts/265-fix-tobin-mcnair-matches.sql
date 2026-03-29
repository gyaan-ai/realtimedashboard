-- Fix Tobin McNair's duplicate matches and add opponent seed information
-- This script removes duplicates and updates matches with proper seed data

-- First, let's see what we have
SELECT id, nc_wrestler_name, opponent_name, opponent_state, nc_score, opponent_score, result, win_type, round, opponent_seed, created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Tobin%McNair%'
ORDER BY created_at;

-- Delete duplicate matches (keep only the oldest record for each unique match)
DELETE FROM live_matches
WHERE id IN (
  SELECT id
  FROM (
    SELECT id,
           ROW_NUMBER() OVER (
             PARTITION BY nc_wrestler_name, opponent_name, weight_class, nc_score, opponent_score
             ORDER BY created_at ASC
           ) as row_num
    FROM live_matches
    WHERE nc_wrestler_name ILIKE '%Tobin%McNair%'
  ) t
  WHERE row_num > 1
);

-- Update Bradley Williams match with seed information (if he was seeded)
-- Note: Based on 157 lbs bracket, Bradley Williams was #6 seed
UPDATE live_matches
SET opponent_seed = 6,
    opponent_state = 'AL'
WHERE nc_wrestler_name ILIKE '%Tobin%McNair%'
  AND opponent_name ILIKE '%Bradley%Williams%'
  AND weight_class = '157';

-- Update Nolan Fellers match with seed information (if he was seeded)
-- Note: Based on 157 lbs bracket, Nolan Fellers was #3 seed
UPDATE live_matches
SET opponent_seed = 3,
    opponent_state = 'IA'
WHERE nc_wrestler_name ILIKE '%Tobin%McNair%'
  AND opponent_name ILIKE '%Nolan%Fellers%'
  AND weight_class = '157';

-- Verify the fixes
SELECT nc_wrestler_name, opponent_name, opponent_seed, opponent_state, nc_score, opponent_score, result, win_type, round
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Tobin%McNair%'
ORDER BY created_at;
