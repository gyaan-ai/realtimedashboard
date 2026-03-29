-- Update Lauren Samuel's bracket status to All-American / 7th Place
UPDATE nc_roster
SET bracket_status = 'All-American / 7th Place'
WHERE name = 'Lauren Samuel' AND weight_class = '124' AND gender = 'Female';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status, gender
FROM nc_roster
WHERE name = 'Lauren Samuel' AND gender = 'Female';
