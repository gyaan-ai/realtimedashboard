-- Check what matches exist for Bentley Sly
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
ORDER BY created_at;

-- Count his actual wins and losses
SELECT 
  COUNT(CASE WHEN result = 'W' THEN 1 END) as actual_wins,
  COUNT(CASE WHEN result = 'L' THEN 1 END) as actual_losses
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly';

-- Force update his record to match the matches in the database
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'L'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'L') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Bentley Sly' AND weight_class = '150';

-- Show final record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly' AND weight_class = '150';
