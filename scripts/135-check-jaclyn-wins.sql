-- Check Jaclyn Bouzakis's matches and win alerts

-- 1. Check all matches for Jaclyn
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  result,
  is_notable,
  weight_class,
  round
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jaclyn%' OR nc_wrestler_name ILIKE '%Bouzakis%'
ORDER BY created_at DESC;

-- 2. Check win alerts for Jaclyn
SELECT 
  wrestler_name,
  opponent_name,
  opponent_seed,
  is_seeded_win,
  weight_class,
  created_at
FROM win_alerts
WHERE wrestler_name ILIKE '%Jaclyn%' OR wrestler_name ILIKE '%Bouzakis%'
ORDER BY created_at DESC;

-- 3. Check Jaclyn's roster entry
SELECT 
  name,
  wins,
  losses,
  notable_wins,
  notable_win_count,
  weight_class,
  gender,
  bracket_status
FROM nc_roster
WHERE name ILIKE '%Jaclyn%' OR name ILIKE '%Bouzakis%';

-- 4. Check if opponent is seeded
SELECT 
  lm.nc_wrestler_name,
  lm.opponent_name,
  lm.opponent_seed,
  lm.is_notable,
  sw.full_name as seeded_opponent,
  sw.seed as actual_seed
FROM live_matches lm
LEFT JOIN seeded_wrestlers sw ON 
  sw.weight_class = lm.weight_class 
  AND (
    sw.full_name ILIKE lm.opponent_name 
    OR sw.last_name ILIKE '%' || SPLIT_PART(lm.opponent_name, ' ', 2) || '%'
  )
WHERE lm.nc_wrestler_name ILIKE '%Jaclyn%' OR lm.nc_wrestler_name ILIKE '%Bouzakis%';
