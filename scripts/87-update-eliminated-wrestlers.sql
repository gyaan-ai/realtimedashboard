-- Updated to mark ALL wrestlers with 2+ losses as eliminated, not just 0-2
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE losses >= 2;

-- Show which wrestlers were updated
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE losses >= 2
ORDER BY weight_class, name;

-- Show summary
SELECT 
  bracket_status,
  COUNT(*) as count
FROM nc_roster
GROUP BY bracket_status;
