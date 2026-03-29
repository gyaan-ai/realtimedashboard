-- Remove JuliaKate Mcgee from roster and all associated data

-- Delete win alerts
DELETE FROM win_alerts 
WHERE wrestler_name ILIKE '%Julia%Mcgee%' OR wrestler_name ILIKE '%JuliaKate%Mcgee%';

-- Delete matches
DELETE FROM live_matches 
WHERE nc_wrestler_name ILIKE '%Julia%Mcgee%' OR nc_wrestler_name ILIKE '%JuliaKate%Mcgee%';

-- Delete from roster
DELETE FROM nc_roster 
WHERE name ILIKE '%Julia%Mcgee%' OR name ILIKE '%JuliaKate%Mcgee%';

-- Show confirmation
SELECT 'JuliaKate Mcgee removed successfully' as status;
