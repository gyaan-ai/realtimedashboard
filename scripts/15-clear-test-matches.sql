-- Clear all test match data before tournament starts
DELETE FROM match_updates;
DELETE FROM live_matches;

-- Verify all test data is cleared
SELECT COUNT(*) as remaining_matches FROM live_matches;
SELECT COUNT(*) as remaining_updates FROM match_updates;

-- Show system is ready for real matches
SELECT 'System ready for live tournament data' as status;
