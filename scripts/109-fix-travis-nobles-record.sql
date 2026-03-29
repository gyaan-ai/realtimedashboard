-- Fix Travis Nobles' record by recalculating from actual matches
-- He has 2 losses but nc_roster shows 0-1

-- First, show current state
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name = 'Travis Nobles';

-- Count actual matches
SELECT 
  nc_wrestler_name,
  COUNT(*) FILTER (WHERE result = 'win') as actual_wins,
  COUNT(*) FILTER (WHERE result = 'loss') as actual_losses
FROM live_matches
WHERE nc_wrestler_name = 'Travis Nobles'
  AND weight_class = '157'
GROUP BY nc_wrestler_name;

-- Update nc_roster with correct record
UPDATE nc_roster
SET 
  losses = (
    SELECT COUNT(*)
    FROM live_matches
    WHERE nc_wrestler_name = 'Travis Nobles'
      AND weight_class = '157'
      AND result = 'loss'
  ),
  wins = (
    SELECT COUNT(*)
    FROM live_matches
    WHERE nc_wrestler_name = 'Travis Nobles'
      AND weight_class = '157'
      AND result = 'win'
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*)
      FROM live_matches
      WHERE nc_wrestler_name = 'Travis Nobles'
        AND weight_class = '157'
        AND result = 'loss'
    ) >= 2 THEN 'eliminated'
    ELSE bracket_status
  END
WHERE name = 'Travis Nobles'
  AND weight_class = '157';

-- Show updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CASE 
    WHEN wins + losses = 0 THEN 0
    ELSE ROUND((wins::numeric / (wins + losses)) * 100)
  END as win_percentage
FROM nc_roster
WHERE name = 'Travis Nobles';
