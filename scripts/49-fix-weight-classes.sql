-- Fix incorrect weight classes for multiple wrestlers

-- Jesse Farnsworth: 126 → 132 lbs
UPDATE nc_roster
SET weight_class = '132'
WHERE name ILIKE '%Jesse%' AND name ILIKE '%Farnsworth%';

-- Jordan Miller: 120 → 126 lbs
UPDATE nc_roster
SET weight_class = '126'
WHERE name ILIKE '%Jordan%' AND name ILIKE '%Miller%';

-- Jekai Sedgwick: 120 → 126 lbs
UPDATE nc_roster
SET weight_class = '126'
WHERE name ILIKE '%Jekai%' AND name ILIKE '%Sedgwick%';

-- Verify the changes
SELECT name, weight_class
FROM nc_roster
WHERE name ILIKE '%Farnsworth%'
   OR name ILIKE '%Jordan%Miller%'
   OR name ILIKE '%Sedgwick%'
ORDER BY weight_class, name;
