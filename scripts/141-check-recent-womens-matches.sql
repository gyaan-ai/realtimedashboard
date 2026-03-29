-- Check if the 5 recently uploaded women's matches exist in the database
-- and identify any name mismatches

-- 1. Check Jasmine Laing (132) vs Haley Smarsh
SELECT 'Jasmine Laing Match' as check_type, *
FROM live_matches
WHERE nc_wrestler_name ILIKE '%jasmine%laing%'
  AND weight_class = '132'
  AND opponent_name ILIKE '%haley%smarsh%';

-- 2. Check Iyanna Crawford (132) vs Lucia Crossken
SELECT 'Iyanna Crawford Match' as check_type, *
FROM live_matches
WHERE nc_wrestler_name ILIKE '%iyanna%crawford%'
  AND weight_class = '132'
  AND opponent_name ILIKE '%lucia%crossken%';

-- 3. Check Kierra Rush (138) vs Vivienne Gitke (note: might be "Kierra Korvink" in roster)
SELECT 'Kierra Rush Match' as check_type, *
FROM live_matches
WHERE (nc_wrestler_name ILIKE '%kierra%rush%' OR nc_wrestler_name ILIKE '%kierra%korvink%')
  AND weight_class = '138'
  AND opponent_name ILIKE '%vivienne%gitke%';

-- 4. Check Nola Walker (138) vs Morgan Lucio (note: might be "Nola Johnson" in roster)
SELECT 'Nola Walker Match' as check_type, *
FROM live_matches
WHERE (nc_wrestler_name ILIKE '%nola%walker%' OR nc_wrestler_name ILIKE '%nola%johnson%')
  AND weight_class = '138'
  AND opponent_name ILIKE '%morgan%lucio%';

-- 5. Check Rylie White (138) vs Savannah Chao (note: might be "Riley White" in roster)
SELECT 'Rylie White Match' as check_type, *
FROM live_matches
WHERE (nc_wrestler_name ILIKE '%rylie%white%' OR nc_wrestler_name ILIKE '%riley%white%')
  AND weight_class = '138'
  AND opponent_name ILIKE '%savannah%chao%';

-- Check roster for name variations
SELECT 'Roster Check' as check_type, name, weight_class, wins, losses
FROM nc_roster
WHERE gender = 'Female'
  AND weight_class IN ('132', '138')
  AND (
    name ILIKE '%jasmine%' OR
    name ILIKE '%iyanna%' OR
    name ILIKE '%kierra%' OR
    name ILIKE '%nola%' OR
    name ILIKE '%rylie%' OR
    name ILIKE '%riley%'
  )
ORDER BY weight_class, name;
