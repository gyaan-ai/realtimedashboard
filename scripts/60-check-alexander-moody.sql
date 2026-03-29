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
WHERE nc_wrestler_name ILIKE '%Alexander%' AND nc_wrestler_name ILIKE '%Moody%'
ORDER BY created_at;

-- Show his roster record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name ILIKE '%Alexander%' AND name ILIKE '%Moody%';
