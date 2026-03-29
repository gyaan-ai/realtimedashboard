SELECT nc_wrestler_name, opponent_name, result, win_type, nc_score, opponent_score, round, status, created_at
FROM live_matches
WHERE nc_wrestler_name = 'Lauren Samuel'
ORDER BY created_at DESC;
