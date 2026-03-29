-- Check if any NC wins are against seeded opponents
SELECT 
    lm.nc_wrestler_name,
    lm.opponent_name,
    lm.win_type,
    lm.weight_class,
    sw.seed,
    sw.state as opponent_state,
    sw.school as opponent_school
FROM live_matches lm
INNER JOIN seeded_wrestlers sw 
    ON (
        -- Try to match by last name and state
        (lm.opponent_name ILIKE '%' || sw.last_name || '%' AND lm.opponent_state = sw.state)
        OR
        -- Try to match by full name
        (lm.opponent_name ILIKE '%' || sw.first_name || '%' AND lm.opponent_name ILIKE '%' || sw.last_name || '%')
    )
    AND lm.weight_class = sw.weight_class
WHERE lm.result = 'win'
ORDER BY sw.seed;
