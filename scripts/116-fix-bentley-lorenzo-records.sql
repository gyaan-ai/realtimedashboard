-- Fix Bentley Sly and Lorenzo Alston records back to 4-1
-- and mark their existing seeded wins as notable

-- Step 1: Fix Bentley Sly's record back to 4-1
UPDATE nc_roster
SET wins = 4, losses = 1
WHERE name = 'Bentley Sly';

-- Step 2: Find and mark Bentley's win over Pickett (#21 seed) as notable
UPDATE live_matches
SET opponent_seed = 21, is_notable = true
WHERE nc_wrestler_name = 'Bentley Sly'
  AND result = 'win'
  AND opponent_name ILIKE '%Pickett%'
  AND status = 'completed';

-- Step 3: Fix Lorenzo Alston's record back to 4-1
UPDATE nc_roster
SET wins = 4, losses = 1
WHERE name = 'Lorenzo Alston';

-- Step 4: Find and mark Lorenzo's win over Koch (#6 seed) as notable
UPDATE live_matches
SET opponent_seed = 6, is_notable = true
WHERE nc_wrestler_name = 'Lorenzo Alston'
  AND result = 'win'
  AND opponent_name ILIKE '%Koch%'
  AND status = 'completed';

-- Step 5: Create win alerts for both seeded wins (if they don't exist)
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score, opponent_seed, is_seeded_win)
SELECT 
  lm.nc_wrestler_name,
  lm.opponent_name,
  lm.weight_class,
  lm.win_type,
  COALESCE(lm.nc_score::text || '-' || lm.opponent_score::text, 'N/A'),
  lm.opponent_seed,
  true
FROM live_matches lm
WHERE lm.nc_wrestler_name IN ('Bentley Sly', 'Lorenzo Alston')
  AND lm.result = 'win'
  AND lm.opponent_seed IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM win_alerts wa
    WHERE wa.wrestler_name = lm.nc_wrestler_name
      AND wa.opponent_name = lm.opponent_name
  );

-- Step 6: Show final records
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name IN ('Bentley Sly', 'Lorenzo Alston')
ORDER BY name;

-- Step 7: Show their notable wins
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  is_notable
FROM live_matches
WHERE nc_wrestler_name IN ('Bentley Sly', 'Lorenzo Alston')
  AND result = 'win'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;
