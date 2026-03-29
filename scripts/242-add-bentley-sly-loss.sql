INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, nc_score, opponent_score, result, win_type, round, status)
SELECT 'Bentley Sly', 'Rocco Cassioppi', 'IL', '150', 0, 0, 'Loss', 'F', 'Unknown round', 'completed'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bentley Sly' 
  AND opponent_name = 'Rocco Cassioppi' 
  AND weight_class = '150'
);

UPDATE nc_roster SET wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND weight_class = '150' AND status = 'completed' AND (result = 'W' OR result = 'L' OR result = 'win' OR result = 'loss' OR result = 'Win' OR result = 'Loss') AND (result = 'W' OR result = 'win' OR result = 'Win')), losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND weight_class = '150' AND status = 'completed' AND (result = 'W' OR result = 'L' OR result = 'win' OR result = 'loss' OR result = 'Win' OR result = 'Loss') AND (result = 'L' OR result = 'loss' OR result = 'Loss')), bracket_status = CASE WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND weight_class = '150' AND status = 'completed' AND (result = 'L' OR result = 'loss' OR result = 'Loss')) >= 2 THEN 'eliminated' ELSE 'active' END WHERE name = 'Bentley Sly' AND weight_class = '150' AND gender = 'Male';

SELECT name, wins, losses, bracket_status FROM nc_roster WHERE name = 'Bentley Sly' AND weight_class = '150';
