-- Update Bentley Sly's bracket status to All American / 4th Place
UPDATE nc_roster
SET bracket_status = 'All American / 4th Place'
WHERE name = 'Bentley Sly' 
  AND weight_class = '150'
  AND gender = 'Male';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly';
