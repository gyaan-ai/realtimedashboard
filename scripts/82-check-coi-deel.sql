-- Check if Coi/Coy Deel still exists in the roster
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name ILIKE '%deel%';

-- Also check the exact spelling
SELECT name
FROM nc_roster
WHERE name ILIKE 'coi%' OR name ILIKE 'coy%';
