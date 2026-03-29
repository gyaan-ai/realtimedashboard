-- Remove Harrison Landon and Justice Collins from roster (did not make team)

-- Delete any matches for Harrison Landon
DELETE FROM live_matches 
WHERE nc_wrestler_name ILIKE '%Harrison Landon%';

-- Delete Harrison Landon from roster
DELETE FROM nc_roster 
WHERE name ILIKE '%Harrison Landon%';

-- Delete any matches for Justice Collins
DELETE FROM live_matches 
WHERE nc_wrestler_name ILIKE '%Justice Collins%';

-- Delete Justice Collins from roster
DELETE FROM nc_roster 
WHERE name ILIKE '%Justice Collins%';

-- Show confirmation
SELECT 'Removed Harrison Landon and Justice Collins from roster' as status;
