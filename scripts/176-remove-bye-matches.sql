-- Remove any BYE matches from live_matches table
-- BYE matches should not count as wins or losses

DELETE FROM live_matches 
WHERE UPPER(opponent_name) = 'BYE';

-- Recalculate records for all women wrestlers after removing BYE matches
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE UPPER(nc_wrestler_name) = UPPER(nc_roster.name) 
    AND weight_class = nc_roster.weight_class 
    AND result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE UPPER(nc_wrestler_name) = UPPER(nc_roster.name) 
    AND weight_class = nc_roster.weight_class 
    AND result = 'L'
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches 
      WHERE UPPER(nc_wrestler_name) = UPPER(nc_roster.name) 
      AND weight_class = nc_roster.weight_class 
      AND result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE gender = 'women';
