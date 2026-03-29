-- Fix Riley Paden's bracket_status from 'championship' to 'active'
UPDATE nc_roster
SET bracket_status = 'active'
WHERE name = 'Riley Paden' AND weight_class = '148';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Riley Paden';
