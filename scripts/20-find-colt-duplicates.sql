-- Find duplicate matches for Colt Cambruzzi
SELECT 
    id,
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    round,
    weight_class,
    created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Colt%Cambruzzi%'
ORDER BY created_at DESC;

-- Find exact duplicates (same opponent, result, score)
SELECT 
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    round,
    COUNT(*) as duplicate_count,
    ARRAY_AGG(id) as match_ids
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Colt%Cambruzzi%'
GROUP BY opponent_name, result, win_type, nc_score, opponent_score, round
HAVING COUNT(*) > 1;
