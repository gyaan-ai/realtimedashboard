-- Remove Mitchell Rowland and Coi Deel from the roster

-- Delete Mitchell Rowland
DELETE FROM nc_roster 
WHERE name = 'Mitchell Rowland';

-- Delete Coi Deel
DELETE FROM nc_roster 
WHERE name = 'Coi Deel';

-- Verify deletions
SELECT 
  'Wrestlers removed' as status,
  COUNT(*) as remaining_wrestlers
FROM nc_roster;

-- Show that they're gone
SELECT name 
FROM nc_roster 
WHERE name IN ('Mitchell Rowland', 'Coi Deel');
