-- Emergency fix: Recalculate ALL wrestler records using correct result values
-- Men use: 'win', 'loss' (lowercase strings)
-- Some use: 'W', 'L' (uppercase letters)

-- Update all wrestlers with their actual win/loss counts
UPDATE nc_roster
SET 
  wins = COALESCE((
    SELECT COUNT(*)
    FROM live_matches
    WHERE nc_wrestler_name = nc_roster.name
    AND result IN ('W', 'w', 'win', 'Win', 'WIN')
  ), 0),
  losses = COALESCE((
    SELECT COUNT(*)
    FROM live_matches
    WHERE nc_wrestler_name = nc_roster.name
    AND result IN ('L', 'l', 'loss', 'Loss', 'LOSS')
  ), 0),
  bracket_status = CASE
    WHEN (
      SELECT COUNT(*)
      FROM live_matches
      WHERE nc_wrestler_name = nc_roster.name
      AND result IN ('L', 'l', 'loss', 'Loss', 'LOSS')
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END;

-- Show summary of updates
SELECT 
  gender,
  COUNT(*) as total_wrestlers,
  SUM(wins) as total_wins,
  SUM(losses) as total_losses,
  COUNT(*) FILTER (WHERE wins > 0 OR losses > 0) as wrestlers_with_matches,
  COUNT(*) FILTER (WHERE bracket_status = 'active') as active_wrestlers,
  COUNT(*) FILTER (WHERE bracket_status = 'eliminated') as eliminated_wrestlers
FROM nc_roster
GROUP BY gender
ORDER BY gender;
