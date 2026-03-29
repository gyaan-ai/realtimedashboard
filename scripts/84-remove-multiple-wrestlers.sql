DELETE FROM nc_roster 
WHERE name IN (
  'Coy Deel',
  'Hayden Smith',
  'Dominic Avvisato',
  'Beck McNeer',
  'Isaiah Mewborn',
  'Tripp Sullivan',
  'Max McNeer',
  'Drew Teeter',
  'Keilan Adams',
  'Jude Acuff',
  'Brayden Smith',
  'Jack Harty',
  'Ronith Suda',
  'Aaron Ruiz-Angel'
);

-- Verify deletions
SELECT 
  COUNT(*) as wrestlers_removed,
  'Wrestlers removed from roster' as status
FROM nc_roster
WHERE name IN (
  'Coy Deel',
  'Hayden Smith',
  'Dominic Avvisato',
  'Beck McNeer',
  'Isaiah Mewborn',
  'Tripp Sullivan',
  'Max McNeer',
  'Drew Teeter',
  'Keilan Adams',
  'Jude Acuff',
  'Brayden Smith',
  'Jack Harty',
  'Ronith Suda',
  'Aaron Ruiz-Angel'
);

-- Show remaining roster count
SELECT 
  COUNT(*) as total_wrestlers_remaining,
  'Total wrestlers in roster' as status
FROM nc_roster;
