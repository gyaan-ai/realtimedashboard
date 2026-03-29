-- DELETE THOMAS GINGERICH MATCHES - HE HAS NOT WRESTLED YET
-- These matches were incorrectly created by the parser

-- Delete all matches for Thomas Gingerich
DELETE FROM live_matches 
WHERE nc_wrestler_name ILIKE '%gingerich%';

-- Delete any match updates for Thomas Gingerich
DELETE FROM match_updates 
WHERE match_id IN (
  SELECT id FROM live_matches WHERE nc_wrestler_name ILIKE '%gingerich%'
);

-- Verify deletion
SELECT 'Thomas Gingerich matches deleted' as status;

-- Show remaining matches to confirm
SELECT COUNT(*) as total_matches FROM live_matches;
