-- Fix all athlete records by recalculating from actual match results
-- This addresses the 3 athletes with wrong records found in Script 211

-- Recalculate wins and losses for all athletes
UPDATE nc_roster
SET 
  wins = COALESCE((
    SELECT COUNT(*)
    FROM live_matches
    WHERE LOWER(nc_wrestler_name) = LOWER(nc_roster.name)
      AND result = 'W'
  ), 0),
  losses = COALESCE((
    SELECT COUNT(*)
    FROM live_matches
    WHERE LOWER(nc_wrestler_name) = LOWER(nc_roster.name)
      AND result = 'L'
  ), 0),
  bracket_status = CASE
    WHEN (
      SELECT COUNT(*)
      FROM live_matches
      WHERE LOWER(nc_wrestler_name) = LOWER(nc_roster.name)
        AND result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END;
-- Removed WHERE status = 'active' since status column doesn't exist, updating all athletes

-- Show summary of updates
SELECT 
  'Records Updated' as action,
  COUNT(*) as athletes_updated
FROM nc_roster;
-- Removed WHERE clause to count all athletes

-- Show athletes whose records were changed
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
ORDER BY weight_class, name;
-- Removed WHERE clause to show all athletes
