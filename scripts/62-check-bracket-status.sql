SELECT 
    name,
    weight_class,
    wins,
    losses,
    bracket_status
FROM nc_roster
WHERE losses >= 2
ORDER BY weight_class, name;
