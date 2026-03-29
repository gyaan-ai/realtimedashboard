-- Clear all old match results from live_matches table
-- This will remove all existing matches so you can start fresh

DELETE FROM live_matches;

-- Reset the sequence if needed
-- This ensures new matches start with clean IDs
