-- Fix all wrestlers with 2+ losses to be marked as eliminated
-- This updates Connor Reece, Kavan Wilson, Dominic Blue, Dominic Hittepole, and any others

UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE losses >= 2
  AND bracket_status != 'eliminated';

-- Show all wrestlers who were updated
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CASE 
    WHEN losses >= 2 THEN '✓ Fixed - Now Eliminated'
    ELSE 'No change needed'
  END as status
FROM nc_roster
WHERE losses >= 2
ORDER BY weight_class, name;

-- Summary
SELECT 
  'Total wrestlers with 2+ losses now marked ELIMINATED' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE losses >= 2 AND bracket_status = 'eliminated';
