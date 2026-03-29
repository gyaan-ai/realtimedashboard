INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Faith Bane', 'Ryen Hickey', 'CO', '148', 3, 4, 'Loss', 'DEC 4-3', 'Consolation Finals', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Faith Bane' 
  AND opponent_name = 'Ryen Hickey' 
  AND weight_class = '148'
  AND EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Faith Bane' AND gender = 'Female')
);

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND weight_class = '148' AND (result ILIKE 'W' OR result ILIKE 'win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND weight_class = '148' AND (result ILIKE 'L' OR result ILIKE 'loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Faith Bane' AND weight_class = '148' AND (result ILIKE 'L' OR result ILIKE 'loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Faith Bane' AND gender = 'Female';

SELECT name, wins, losses, bracket_status FROM nc_roster WHERE name = 'Faith Bane' AND gender = 'Female';
