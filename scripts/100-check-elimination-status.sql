-- Check if all wrestlers with 2+ losses are marked as eliminated

-- Show wrestlers with 2+ losses and their current bracket_status
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CASE 
    WHEN losses >= 2 AND bracket_status = 'active' THEN '❌ Should be eliminated'
    WHEN losses >= 2 AND bracket_status = 'eliminated' THEN '✅ Correctly eliminated'
    ELSE '✅ Active (< 2 losses)'
  END as status_check
FROM nc_roster
WHERE losses >= 2
ORDER BY bracket_status, losses DESC, name;

-- Summary counts
SELECT 
  'Wrestlers with 2+ losses still marked ACTIVE' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE losses >= 2 AND bracket_status = 'active'
UNION ALL
SELECT 
  'Wrestlers with 2+ losses correctly marked ELIMINATED' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE losses >= 2 AND bracket_status = 'eliminated';
