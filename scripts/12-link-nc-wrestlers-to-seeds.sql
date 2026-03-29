-- Update NC roster with seed information from seeded_wrestlers table
UPDATE nc_roster nr
SET seed = sw.seed
FROM seeded_wrestlers sw
WHERE nr.name = (sw.first_name || ' ' || sw.last_name)
  AND nr.weight_class = sw.weight_class
  AND sw.is_nc = true;

-- Show NC wrestlers who are seeded
SELECT 
  nr.name,
  nr.weight_class,
  nr.seed,
  sw.rank,
  sw.school,
  sw.commit
FROM nc_roster nr
JOIN seeded_wrestlers sw ON nr.name = (sw.first_name || ' ' || sw.last_name)
WHERE nr.seed IS NOT NULL
ORDER BY nr.seed;
