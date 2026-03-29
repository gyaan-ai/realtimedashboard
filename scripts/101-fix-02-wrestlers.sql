-- Find and fix all wrestlers with exactly 0 wins and 2 losses who are still marked as active
-- These should be eliminated

-- First, show the problem wrestlers
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE wins = 0 
  AND losses = 2 
  AND bracket_status = 'active'
ORDER BY weight_class, name;

-- Update them to eliminated
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE wins = 0 
  AND losses = 2 
  AND bracket_status = 'active'
RETURNING name, weight_class, wins, losses, bracket_status;

-- Verify the fix
SELECT 
  'After Fix: 0-2 wrestlers still marked ACTIVE' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE wins = 0 AND losses = 2 AND bracket_status = 'active'
UNION ALL
SELECT 
  'After Fix: 0-2 wrestlers correctly marked ELIMINATED' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE wins = 0 AND losses = 2 AND bracket_status = 'eliminated';
