-- Remove Rylie Blair from roster and all associated data

-- Delete win alerts for Rylie Blair
DELETE FROM win_alerts 
WHERE wrestler_name = 'Rylie Blair';

-- Delete matches for Rylie Blair
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Rylie Blair';

-- Delete Rylie Blair from roster
DELETE FROM nc_roster 
WHERE name = 'Rylie Blair';

-- Verify deletion
SELECT 'Rylie Blair deleted' as status;
