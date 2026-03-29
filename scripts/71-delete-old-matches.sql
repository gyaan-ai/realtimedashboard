-- Delete matches older than 6 hours from live_matches
-- This clears old alerts while keeping recent matches for the ticker
DELETE FROM live_matches
WHERE created_at < NOW() - INTERVAL '6 hours';
