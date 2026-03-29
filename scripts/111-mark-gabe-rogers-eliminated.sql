-- Update Gabe Rogers to eliminated status (has 2 losses)

UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE name = 'Gabe Rogers'
  AND losses >= 2
  AND bracket_status != 'eliminated';

-- Show updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name = 'Gabe Rogers';
