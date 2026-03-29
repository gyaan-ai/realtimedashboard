DELETE FROM live_matches 
WHERE nc_wrestler_name ILIKE '%Trevelian%' AND nc_wrestler_name ILIKE '%Hall%';

DELETE FROM nc_roster 
WHERE name ILIKE '%Trevelian%' AND name ILIKE '%Hall%';
