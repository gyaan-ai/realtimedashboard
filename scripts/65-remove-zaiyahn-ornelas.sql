-- Remove Zaiyahn Ornelas from roster and matches (did not make team)

-- Delete any matches for Zaiyahn Ornelas
DELETE FROM live_matches
WHERE nc_wrestler_name ILIKE '%Zaiyahn%' AND nc_wrestler_name ILIKE '%Ornelas%';

-- Delete from roster
DELETE FROM nc_roster
WHERE name ILIKE '%Zaiyahn%' AND name ILIKE '%Ornelas%';
