-- Fix Mac and Tye Johnson weight classes
-- Mac should be 132 lbs (not 126)
-- Tye should be 138 lbs (not 132)

UPDATE nc_roster
SET weight_class = '132'
WHERE name ILIKE '%Mac%' AND name ILIKE '%Johnson%';

UPDATE nc_roster
SET weight_class = '138'
WHERE name ILIKE '%Tye%' AND name ILIKE '%Johnson%';

-- Verify the fix
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Johnson%'
ORDER BY name;
