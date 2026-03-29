-- Fix Jaclyn Bouzakis name variations in database
-- Consolidates "Jaclyn TaylorBouzakis", "Jackly Bouzakis", and "Jaclyn Bouzakis" into one wrestler

-- Step 1: Find all Jaclyn variations in nc_roster
SELECT id, name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name ILIKE '%jaclyn%' OR name ILIKE '%jackly%'
ORDER BY name;

-- Step 2: Update all name variations to "Jaclyn Bouzakis"
UPDATE nc_roster
SET name = 'Jaclyn Bouzakis'
WHERE name ILIKE '%jaclyn%bouzakis%' OR name ILIKE '%jackly%bouzakis%';

-- Step 3: Update live_matches to use correct name
UPDATE live_matches
SET nc_wrestler_name = 'Jaclyn Bouzakis'
WHERE nc_wrestler_name ILIKE '%jaclyn%bouzakis%' OR nc_wrestler_name ILIKE '%jackly%bouzakis%';

-- Step 4: Update win_alerts to use correct name
UPDATE win_alerts
SET wrestler_name = 'Jaclyn Bouzakis'
WHERE wrestler_name ILIKE '%jaclyn%bouzakis%' OR wrestler_name ILIKE '%jackly%bouzakis%';

-- Step 5: Merge duplicate records if they exist
-- Find the wrestler with the most complete data
WITH jaclyn_records AS (
  SELECT 
    id,
    name,
    weight_class,
    wins,
    losses,
    bracket_status,
    seed,
    notable_win_count,
    ROW_NUMBER() OVER (ORDER BY wins DESC, notable_win_count DESC) as rn
  FROM nc_roster
  WHERE name = 'Jaclyn Bouzakis'
)
-- Keep the record with most wins, delete others
DELETE FROM nc_roster
WHERE id IN (
  SELECT id FROM jaclyn_records WHERE rn > 1
);

-- Step 6: Recalculate stats for Jaclyn Bouzakis from live_matches
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND result = 'loss'),
  notable_win_count = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND result = 'win' AND is_notable = true),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Jaclyn Bouzakis' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Jaclyn Bouzakis';

-- Step 7: Verify the fix
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  notable_win_count
FROM nc_roster
WHERE name = 'Jaclyn Bouzakis';
