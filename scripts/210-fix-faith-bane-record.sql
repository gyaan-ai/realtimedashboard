-- Fix Faith Bane's record to match her actual match results (2-1)

-- Recalculate Faith Bane's record from her actual matches
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE LOWER(nc_wrestler_name) = LOWER('Faith Bane')
    AND result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE LOWER(nc_wrestler_name) = LOWER('Faith Bane')
    AND result = 'L'
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches 
      WHERE LOWER(nc_wrestler_name) = LOWER('Faith Bane')
      AND result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE LOWER(name) = LOWER('Faith Bane');

-- Show updated record
SELECT name, wins, losses, bracket_status
FROM nc_roster
WHERE LOWER(name) = LOWER('Faith Bane');
