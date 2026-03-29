-- Update Faith Bane's bracket status to All-American / 6th Place
UPDATE nc_roster 
SET bracket_status = 'All-American / 6th Place'
WHERE name = 'Faith Bane' 
  AND weight_class = '148' 
  AND gender = 'Female';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status, gender
FROM nc_roster
WHERE name = 'Faith Bane' AND gender = 'Female';
