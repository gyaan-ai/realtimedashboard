UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE weight_class IN ('106', '113', '120', '126', '132')
AND losses >= 2;
