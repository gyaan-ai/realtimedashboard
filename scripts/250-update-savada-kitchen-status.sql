UPDATE nc_roster 
SET bracket_status = 'All-American / 8th Place'
WHERE name = 'Savada Kitchen' 
  AND weight_class = '200'
  AND gender = 'Female';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status, gender
FROM nc_roster
WHERE name = 'Savada Kitchen' AND gender = 'Female';
