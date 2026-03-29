-- Remove Coy Deel from nc_roster

-- Delete Coy Deel
DELETE FROM nc_roster 
WHERE name = 'Coy Deel';

-- Verify deletion
SELECT 
  CASE 
    WHEN COUNT(*) = 0 THEN 'Coy Deel successfully removed'
    ELSE 'Coy Deel still exists in roster'
  END as status
FROM nc_roster 
WHERE name = 'Coy Deel';
