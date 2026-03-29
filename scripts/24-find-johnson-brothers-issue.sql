-- URGENT: Find Mac and Tye Johnson's current records to identify the mix-up
-- Mac Johnson should have a loss by pin
-- Tye Johnson should have no matches yet

-- Check nc_roster for both
SELECT 
    name,
    weight_class,
    wins,
    losses,
    gender
FROM nc_roster
WHERE name ILIKE '%Johnson%' AND (name ILIKE '%Mac%' OR name ILIKE '%Tye%')
ORDER BY name;

-- Check all matches for both wrestlers
SELECT 
    id,
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    round,
    created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Mac%Johnson%' OR nc_wrestler_name ILIKE '%Tye%Johnson%'
ORDER BY created_at DESC;

-- If Mac's loss is showing under Tye, we'll need to:
-- 1. Update the match to have Mac's name instead of Tye's
-- 2. Update Mac's roster record to show the loss
-- 3. Update Tye's roster record to show 0-0
