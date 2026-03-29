-- IMMEDIATE FIX: Update Colt Cambruzzi's record to 1-1

-- Direct update to nc_roster
UPDATE nc_roster
SET 
    wins = 1,
    losses = 1
WHERE name ILIKE '%Colt%' AND name ILIKE '%Cambruzzi%';

-- Verify the update
SELECT 
    name,
    weight_class,
    wins,
    losses
FROM nc_roster
WHERE name ILIKE '%Colt%' AND name ILIKE '%Cambruzzi%';
