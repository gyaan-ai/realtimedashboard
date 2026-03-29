-- Delete duplicate match for Colt Cambruzzi vs Joey Enzminger
-- Keeping the original match from 12:15:43, deleting the duplicate from 12:47:02

DELETE FROM live_matches
WHERE id = '21162964-e322-45e0-876b-dccc486a0d3f';

-- Verify the deletion - should only show one match against Joey Enzminger
SELECT 
    id,
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    round,
    created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Colt%Cambruzzi%'
ORDER BY created_at DESC;
