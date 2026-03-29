-- FINAL FIX: Johnson Brothers
-- Mac has 2 matches (1-1 record)
-- Tye has NOT wrestled (0-0, no matches)

-- Step 1: Delete ALL matches for Tye Johnson
DELETE FROM live_matches
WHERE nc_wrestler_name ILIKE '%Tye%Johnson%' 
   OR (nc_wrestler_name ILIKE '%Tye%' AND nc_wrestler_name ILIKE '%Johnson%');

-- Step 2: Count Mac's actual wins and losses, then update his record
WITH mac_stats AS (
    SELECT 
        COUNT(*) FILTER (WHERE result = 'win') as win_count,
        COUNT(*) FILTER (WHERE result = 'loss') as loss_count
    FROM live_matches
    WHERE nc_wrestler_name ILIKE '%Mac%Johnson%'
       OR (nc_wrestler_name ILIKE '%Mac%' AND nc_wrestler_name ILIKE '%Johnson%')
)
UPDATE nc_roster
SET 
    wins = (SELECT win_count FROM mac_stats),
    losses = (SELECT loss_count FROM mac_stats)
WHERE name ILIKE '%Mac%' AND name ILIKE '%Johnson%';

-- Step 3: Set Tye to 0-0
UPDATE nc_roster
SET wins = 0, losses = 0
WHERE name ILIKE '%Tye%' AND name ILIKE '%Johnson%';

-- Verify Mac's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Mac%' AND nc_wrestler_name ILIKE '%Johnson%'
ORDER BY created_at;

-- Verify Mac's record
SELECT name, wins, losses FROM nc_roster WHERE name ILIKE '%Mac%' AND name ILIKE '%Johnson%';

-- Verify Tye has no matches
SELECT COUNT(*) as tye_match_count FROM live_matches WHERE nc_wrestler_name ILIKE '%Tye%' AND nc_wrestler_name ILIKE '%Johnson%';

-- Verify Tye's record
SELECT name, wins, losses FROM nc_roster WHERE name ILIKE '%Tye%' AND name ILIKE '%Johnson%';
