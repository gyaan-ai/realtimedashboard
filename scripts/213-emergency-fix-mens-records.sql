-- EMERGENCY FIX: Recalculate all records checking for both 'W'/'L' and 'win'/'loss' formats

-- First, check what result values actually exist
SELECT DISTINCT result, COUNT(*) as count
FROM live_matches
GROUP BY result;

-- Recalculate records for ALL wrestlers using both result formats
UPDATE nc_roster
SET 
  wins = COALESCE((
    SELECT COUNT(*)
    FROM live_matches
    WHERE LOWER(nc_wrestler_name) = LOWER(nc_roster.name)
    AND (result = 'W' OR result = 'win')
  ), 0),
  losses = COALESCE((
    SELECT COUNT(*)
    FROM live_matches
    WHERE LOWER(nc_wrestler_name) = LOWER(nc_roster.name)
    AND (result = 'L' OR result = 'loss')
  ), 0),
  bracket_status = CASE
    WHEN COALESCE((
      SELECT COUNT(*)
      FROM live_matches
      WHERE LOWER(nc_wrestler_name) = LOWER(nc_roster.name)
      AND (result = 'L' OR result = 'loss')
    ), 0) >= 2 THEN 'eliminated'
    ELSE 'active'
  END;

-- Show summary of what was fixed
SELECT 
  gender,
  COUNT(*) as total_wrestlers,
  SUM(wins) as total_wins,
  SUM(losses) as total_losses,
  COUNT(*) FILTER (WHERE wins > 0 OR losses > 0) as wrestlers_with_matches
FROM nc_roster
GROUP BY gender;
