-- Recalculate all women's records based on their matches in live_matches

-- Update wins and losses for all women wrestlers based on their matches
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*)
    FROM live_matches
    WHERE live_matches.nc_wrestler_name = nc_roster.name
    AND live_matches.result = 'W'
  ),
  losses = (
    SELECT COUNT(*)
    FROM live_matches
    WHERE live_matches.nc_wrestler_name = nc_roster.name
    AND live_matches.result = 'L'
  ),
  bracket_status = CASE
    WHEN (
      SELECT COUNT(*)
      FROM live_matches
      WHERE live_matches.nc_wrestler_name = nc_roster.name
      AND live_matches.result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE gender = 'Female';

-- Show updated records
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE gender = 'Female'
ORDER BY weight_class, name;
