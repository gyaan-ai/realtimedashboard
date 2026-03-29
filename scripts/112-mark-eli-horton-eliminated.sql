-- Mark Eli Horton as eliminated (has 2 losses)
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE name = 'Eli Horton'
AND losses >= 2;

-- Show updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name = 'Eli Horton';
