SELECT 
    r.name as roster_name,
    r.weight_class as roster_weight,
    r.wins,
    r.losses,
    COUNT(m.id) as total_matches,
    SUM(CASE WHEN m.result = 'win' THEN 1 ELSE 0 END) as match_wins,
    SUM(CASE WHEN m.result = 'loss' THEN 1 ELSE 0 END) as match_losses
FROM nc_roster r
LEFT JOIN live_matches m ON m.nc_wrestler_id = r.id
WHERE r.name ILIKE '%Jesse%' AND r.name ILIKE '%Farnsworth%'
GROUP BY r.id, r.name, r.weight_class, r.wins, r.losses;

-- Show all Jesse's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    weight_class,
    created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jesse%' AND nc_wrestler_name ILIKE '%Farnsworth%'
ORDER BY created_at;
