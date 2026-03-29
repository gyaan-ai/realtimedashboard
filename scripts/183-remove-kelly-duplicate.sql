-- Remove duplicate Kelly McCarthy entries, keeping only one with correct record

-- First, check for duplicates
SELECT name, weight_class, gender, wins, losses, COUNT(*) as count
FROM nc_roster
WHERE name = 'Kelly Mccarthy' AND weight_class = '160' AND gender = 'Female'
GROUP BY name, weight_class, gender, wins, losses;

-- Delete duplicate entries, keeping the one with id that appears first
DELETE FROM nc_roster
WHERE id IN (
  SELECT id
  FROM (
    SELECT id, ROW_NUMBER() OVER (PARTITION BY name, weight_class, gender ORDER BY id) as rn
    FROM nc_roster
    WHERE name = 'Kelly Mccarthy' AND weight_class = '160' AND gender = 'Female'
  ) t
  WHERE rn > 1
);

-- Verify only one Kelly McCarthy remains
SELECT name, weight_class, gender, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Kelly Mccarthy' AND weight_class = '160' AND gender = 'Female';

-- Update her record to 0-2 and eliminated status
UPDATE nc_roster
SET wins = 0, losses = 2, bracket_status = 'eliminated'
WHERE name = 'Kelly Mccarthy' AND weight_class = '160' AND gender = 'Female';
