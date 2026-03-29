-- Recalculate ALL female wrestler records based on actual matches in live_matches
-- Checks for ALL result formats: 'W', 'L', 'win', 'loss', 'Win', 'Loss'

UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE live_matches.nc_wrestler_name = nc_roster.name 
    AND LOWER(live_matches.result) IN ('w', 'win')
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE live_matches.nc_wrestler_name = nc_roster.name 
    AND LOWER(live_matches.result) IN ('l', 'loss')
  ),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE live_matches.nc_wrestler_name = nc_roster.name AND LOWER(live_matches.result) IN ('l', 'loss')) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE gender = 'Female';

-- Show updated female wrestler records
SELECT name, weight_class, wins, losses, bracket_status, gender FROM nc_roster WHERE gender = 'Female' AND (wins > 0 OR losses > 0) ORDER BY weight_class::integer, wins DESC, losses ASC;
