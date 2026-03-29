UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE losses >= 2 
  AND bracket_status = 'active';

-- Show what was updated
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE losses >= 2
ORDER BY weight_class, name;

-- Summary
SELECT 
  bracket_status,
  COUNT(*) as count
FROM nc_roster
GROUP BY bracket_status;
