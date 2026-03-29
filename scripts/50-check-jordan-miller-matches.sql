-- Diagnostic script to check Jordan Miller's matches and data

-- Check Jordan Miller in nc_roster
-- Removed city and state columns that don't exist in nc_roster
SELECT 
    id,
    name,
    weight_class,
    wins,
    losses,
    seed,
    bracket_status,
    placement
FROM nc_roster
WHERE name ILIKE '%Jordan%' AND name ILIKE '%Miller%';

-- Check all matches for Jordan Miller
-- Removed opponent_city column that doesn't exist in live_matches
SELECT 
    id,
    nc_wrestler_id,
    nc_wrestler_name,
    opponent_name,
    opponent_state,
    result,
    win_type,
    nc_score,
    opponent_score,
    weight_class,
    created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jordan%' AND nc_wrestler_name ILIKE '%Miller%'
ORDER BY created_at;

-- Check if there are matches with mismatched weight classes
SELECT 
    nc_wrestler_name,
    weight_class as match_weight,
    result,
    opponent_name
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jordan%' AND nc_wrestler_name ILIKE '%Miller%';

-- Check if nc_wrestler_id matches the roster
SELECT 
    lm.nc_wrestler_name,
    lm.nc_wrestler_id as match_wrestler_id,
    r.id as roster_id,
    r.name as roster_name,
    r.weight_class as roster_weight
FROM live_matches lm
LEFT JOIN nc_roster r ON lm.nc_wrestler_id = r.id
WHERE lm.nc_wrestler_name ILIKE '%Jordan%' AND lm.nc_wrestler_name ILIKE '%Miller%';
