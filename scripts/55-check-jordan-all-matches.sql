-- Check all of Jordan Miller's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    weight_class,
    created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jordan%' AND nc_wrestler_name ILIKE '%Miller%'
ORDER BY created_at;

-- Check his roster record
SELECT 
    name,
    weight_class,
    wins,
    losses
FROM nc_roster
WHERE name ILIKE '%Jordan%' AND name ILIKE '%Miller%';
