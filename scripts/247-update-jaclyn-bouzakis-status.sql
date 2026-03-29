UPDATE nc_roster
SET bracket_status = 'All American - Gold'
WHERE name = 'Jaclyn Bouzakis'
AND gender = 'Female'
AND weight_class = '100';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status, gender
FROM nc_roster
WHERE name = 'Jaclyn Bouzakis';
