-- Check all active athletes for record discrepancies
-- Compares stored records in nc_roster with actual match results in live_matches

-- Restructured to avoid CTE scope issues by repeating CTEs for each query

-- Main query: Show athletes with record discrepancies
WITH actual_records AS (
  SELECT 
    nc_wrestler_name,
    COUNT(CASE WHEN result = 'W' THEN 1 END) as actual_wins,
    COUNT(CASE WHEN result = 'L' THEN 1 END) as actual_losses,
    COUNT(*) as total_matches
  FROM live_matches
  WHERE status = 'completed'
    AND nc_wrestler_name IS NOT NULL
  GROUP BY nc_wrestler_name
),
stored_records AS (
  SELECT 
    name,
    wins as stored_wins,
    losses as stored_losses,
    bracket_status
  FROM nc_roster
  WHERE bracket_status = 'active'
)
SELECT 
  sr.name,
  sr.stored_wins,
  COALESCE(ar.actual_wins, 0) as actual_wins,
  sr.stored_losses,
  COALESCE(ar.actual_losses, 0) as actual_losses,
  COALESCE(ar.total_matches, 0) as total_matches,
  CASE 
    WHEN ar.actual_wins IS NULL THEN '⚠️ NO MATCHES'
    WHEN sr.stored_wins != ar.actual_wins OR sr.stored_losses != ar.actual_losses 
    THEN '❌ MISMATCH'
    ELSE '✓ OK'
  END as status,
  (ABS(sr.stored_wins - COALESCE(ar.actual_wins, 0)) + ABS(sr.stored_losses - COALESCE(ar.actual_losses, 0))) as discrepancy_count
FROM stored_records sr
LEFT JOIN actual_records ar ON LOWER(sr.name) = LOWER(ar.nc_wrestler_name)
WHERE sr.stored_wins != COALESCE(ar.actual_wins, 0)
   OR sr.stored_losses != COALESCE(ar.actual_losses, 0)
ORDER BY discrepancy_count DESC, sr.name;

-- Repeat CTEs for summary query to avoid scope issues
-- Summary of issues
WITH actual_records AS (
  SELECT 
    nc_wrestler_name,
    COUNT(CASE WHEN result = 'W' THEN 1 END) as actual_wins,
    COUNT(CASE WHEN result = 'L' THEN 1 END) as actual_losses
  FROM live_matches
  WHERE status = 'completed'
    AND nc_wrestler_name IS NOT NULL
  GROUP BY nc_wrestler_name
),
stored_records AS (
  SELECT 
    name,
    wins as stored_wins,
    losses as stored_losses
  FROM nc_roster
  WHERE bracket_status = 'active'
)
SELECT 
  COUNT(*) as total_athletes_with_issues,
  SUM(CASE WHEN ar.actual_wins IS NULL THEN 1 ELSE 0 END) as athletes_with_no_matches,
  SUM(CASE WHEN ar.actual_wins IS NOT NULL AND (sr.stored_wins != ar.actual_wins OR sr.stored_losses != ar.actual_losses) THEN 1 ELSE 0 END) as athletes_with_wrong_records
FROM stored_records sr
LEFT JOIN actual_records ar ON LOWER(sr.name) = LOWER(ar.nc_wrestler_name)
WHERE sr.stored_wins != COALESCE(ar.actual_wins, 0)
   OR sr.stored_losses != COALESCE(ar.actual_losses, 0);
