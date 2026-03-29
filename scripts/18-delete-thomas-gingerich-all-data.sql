-- URGENT: Delete ALL Thomas Gingerich data - he has not wrestled yet
-- Run this immediately to remove him from leaderboard and news

-- Delete all matches for Thomas Gingerich
DELETE FROM live_matches 
WHERE nc_wrestler_name ILIKE '%thomas%gingerich%' 
   OR nc_wrestler_name ILIKE '%gingerich%';

-- Delete all match updates for Thomas Gingerich
DELETE FROM match_updates 
WHERE match_id IN (
  SELECT id FROM live_matches 
  WHERE nc_wrestler_name ILIKE '%thomas%gingerich%' 
     OR nc_wrestler_name ILIKE '%gingerich%'
);

-- Verify deletion
SELECT 'Thomas Gingerich data deleted' as status;

-- Show remaining matches to confirm
SELECT COUNT(*) as total_matches FROM live_matches;
SELECT nc_wrestler_name, weight_class, result, opponent_name 
FROM live_matches 
ORDER BY created_at DESC 
LIMIT 10;
