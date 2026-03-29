-- URGENT FIX: Correct Mac and Tye Johnson mix-up
-- Tye has NOT wrestled yet, Mac has the loss by pin

-- Step 1: Get Mac and Tye's IDs
DO $$
DECLARE
    mac_id UUID;
    tye_id UUID;
BEGIN
    -- Get Mac's ID
    SELECT id INTO mac_id
    FROM nc_roster
    WHERE name ILIKE '%Mac%' AND name ILIKE '%Johnson%'
    LIMIT 1;
    
    -- Get Tye's ID
    SELECT id INTO tye_id
    FROM nc_roster
    WHERE name ILIKE '%Tye%' AND name ILIKE '%Johnson%'
    LIMIT 1;
    
    -- Step 2: Update the match to belong to Mac instead of Tye
    UPDATE live_matches
    SET 
        nc_wrestler_name = 'Mac Johnson',
        nc_wrestler_id = mac_id
    WHERE id = 'eefbbb77-e3d9-42bf-a893-14dd4fa90e11';
    
    -- Step 3: Fix the roster records
    -- Mac should be 0-1 (one loss)
    UPDATE nc_roster
    SET wins = 0, losses = 1
    WHERE id = mac_id;
    
    -- Tye should be 0-0 (no matches)
    UPDATE nc_roster
    SET wins = 0, losses = 0
    WHERE id = tye_id;
    
    RAISE NOTICE 'Fixed: Match reassigned to Mac Johnson, records updated';
END $$;

-- Verify the fix
SELECT 
    r.name,
    r.weight_class,
    r.wins,
    r.losses
FROM nc_roster r
WHERE r.name ILIKE '%Johnson%' AND (r.name ILIKE '%Mac%' OR r.name ILIKE '%Tye%')
ORDER BY r.name;

-- Verify Mac's match
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type
FROM live_matches
WHERE id = 'eefbbb77-e3d9-42bf-a893-14dd4fa90e11';
