UPDATE nc_roster 
SET bracket_status = 'All American / 8th Place' 
WHERE name = 'Savada Kitchen' AND gender = 'Female';

UPDATE nc_roster 
SET bracket_status = 'All American / 7th Place' 
WHERE name = 'Lauren Samuel' AND gender = 'Female';

UPDATE nc_roster 
SET bracket_status = 'All American / 6th Place' 
WHERE name = 'Faith Bane' AND gender = 'Female';

-- Verify updates
SELECT name, weight_class, bracket_status 
FROM nc_roster 
WHERE name IN ('Savada Kitchen', 'Lauren Samuel', 'Faith Bane') 
AND gender = 'Female';
