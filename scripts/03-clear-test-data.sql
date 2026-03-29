-- Clear test roster data
DELETE FROM nc_roster;

-- Reset the sequence if needed
SELECT COUNT(*) as remaining_records FROM nc_roster;
