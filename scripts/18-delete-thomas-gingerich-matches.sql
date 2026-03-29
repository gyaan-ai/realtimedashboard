-- Delete incorrect Thomas Gingerich matches (he's 165 lbs, not 106/113)
-- These were created by incorrect name matching

DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Thomas Gingerich' 
AND weight_class IN ('106', '113');

-- Verify deletion
SELECT * FROM live_matches WHERE nc_wrestler_name ILIKE '%gingerich%';
