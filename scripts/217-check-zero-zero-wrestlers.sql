-- Check if wrestlers showing 0-0 actually have matches in the database
SELECT 
  nc_wrestler_name,
  opponent_name,
  result,
  status,
  win_type,
  round,
  nc_score,
  opponent_score
FROM live_matches
WHERE nc_wrestler_name IN (
  'Jake Geist',
  'Kellen Gue',
  'Christopher Thomas',
  'Carson Raper',
  'Liam Myles',
  'Lennon Ogden',
  'Colt Cambruzzi',
  'Gael Guerrero',
  'Garrison Raper',
  'Gavin Castillo'
)
ORDER BY nc_wrestler_name, round;
