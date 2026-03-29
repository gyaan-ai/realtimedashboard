SELECT 
  name,
  weight_class,
  gender,
  wins,
  losses
FROM nc_roster
WHERE weight_class IN ('106', '113', '120', '126', '132')
ORDER BY weight_class, name;
