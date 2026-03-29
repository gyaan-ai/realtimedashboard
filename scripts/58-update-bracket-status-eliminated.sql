-- Update all wrestlers with 2 or more losses to 'eliminated' status
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE losses >= 2;

-- Verify the update
SELECT 
    name,
    weight_class,
    wins,
    losses,
    bracket_status
FROM nc_roster
WHERE losses >= 2
ORDER BY weight_class, name;

-- Show summary of bracket statuses
SELECT 
    bracket_status,
    COUNT(*) as wrestler_count
FROM nc_roster
GROUP BY bracket_status
ORDER BY bracket_status;
