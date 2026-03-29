-- Auto-match ALL opponents in live_matches against seeded_wrestlers table
-- This backfills opponent_seed for all historical matches

-- Step 1: Show current state
SELECT 
  'Before Update' as status,
  COUNT(*) as total_wins,
  COUNT(opponent_seed) as wins_with_seed,
  COUNT(*) - COUNT(opponent_seed) as wins_missing_seed
FROM live_matches
WHERE result = 'win';

-- Step 2: Update all matches by matching opponent names to seeded_wrestlers
UPDATE live_matches lm
SET 
  opponent_seed = sw.seed,
  is_notable = true
FROM seeded_wrestlers sw
WHERE 
  lm.result = 'win'
  AND lm.opponent_seed IS NULL
  AND lm.weight_class = sw.weight_class
  AND (
    -- Exact match
    LOWER(lm.opponent_name) = LOWER(sw.full_name)
    OR
    -- Partial match (opponent name contains seeded wrestler name)
    LOWER(lm.opponent_name) LIKE '%' || LOWER(sw.full_name) || '%'
    OR
    -- Reverse partial match (seeded wrestler name contains opponent name)
    LOWER(sw.full_name) LIKE '%' || LOWER(lm.opponent_name) || '%'
  );

-- Step 3: Show updated state
SELECT 
  'After Update' as status,
  COUNT(*) as total_wins,
  COUNT(opponent_seed) as wins_with_seed,
  COUNT(*) - COUNT(opponent_seed) as wins_missing_seed
FROM live_matches
WHERE result = 'win';

-- Step 4: Show all seeded wins by wrestler
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type
FROM live_matches
WHERE result = 'win' AND opponent_seed IS NOT NULL
ORDER BY opponent_seed ASC, nc_wrestler_name;

-- Step 5: Show summary
SELECT 
  'Total Seeded Wins (Notable Wins)' as metric,
  COUNT(*) as count
FROM live_matches
WHERE result = 'win' AND opponent_seed IS NOT NULL;
