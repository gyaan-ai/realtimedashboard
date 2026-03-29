-- URGENT: Fix Mac and Tye Johnson confusion
-- Tye has NOT wrestled yet (should be 0-0 with NO matches)
-- Mac has a loss by pin to Antonio Boni (should be 0-1)

-- First, find both brothers' IDs and current state
SELECT 
    id,
    name,
    weight_class,
    wins,
    losses
FROM nc_roster
WHERE name ILIKE '%Johnson%' AND (name ILIKE '%Mac%' OR name ILIKE '%Tye%')
ORDER BY name;

-- Find ALL matches for both brothers
SELECT 
    id,
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    created_at
FROM live_matches
WHERE (nc_wrestler_name ILIKE '%Mac%' AND nc_wrestler_name ILIKE '%Johnson%')
   OR (nc_wrestler_name ILIKE '%Tye%' AND nc_wrestler_name ILIKE '%Johnson%')
ORDER BY nc_wrestler_name, created_at;

-- Fixed syntax error by removing LIMIT from SELECT INTO
DO $$
DECLARE
    mac_id UUID;
    tye_id UUID;
BEGIN
    -- Get IDs (without LIMIT in SELECT INTO)
    SELECT id INTO mac_id FROM nc_roster WHERE name ILIKE '%Mac%' AND name ILIKE '%Johnson%';
    SELECT id INTO tye_id FROM nc_roster WHERE name ILIKE '%Tye%' AND name ILIKE '%Johnson%';
    
    RAISE NOTICE 'Mac ID: %, Tye ID: %', mac_id, tye_id;
    
    -- Delete ALL matches for Tye (he hasn't wrestled)
    DELETE FROM live_matches WHERE nc_wrestler_id = tye_id;
    DELETE FROM live_matches WHERE nc_wrestler_name ILIKE '%Tye%' AND nc_wrestler_name ILIKE '%Johnson%';
    
    -- Update ALL matches to be Mac's (in case any are still assigned to Tye)
    UPDATE live_matches
    SET 
        nc_wrestler_name = 'Mac Johnson',
        nc_wrestler_id = mac_id
    WHERE nc_wrestler_name ILIKE '%Johnson%' AND nc_wrestler_name ILIKE '%Tye%';
    
    -- Fix Mac's record: 0 wins, 1 loss
    UPDATE nc_roster SET wins = 0, losses = 1 WHERE id = mac_id;
    
    -- Fix Tye's record: 0 wins, 0 losses (hasn't wrestled)
    UPDATE nc_roster SET wins = 0, losses = 0 WHERE id = tye_id;
    
    RAISE NOTICE 'Fixed both brothers';
END $$;

-- Verify the fix
SELECT 
    name,
    weight_class,
    wins,
    losses
FROM nc_roster
WHERE name ILIKE '%Johnson%' AND (name ILIKE '%Mac%' OR name ILIKE '%Tye%')
ORDER BY name;

-- Verify Mac's match (should only be one)
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Mac%' AND nc_wrestler_name ILIKE '%Johnson%';

-- Verify Tye has NO matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Tye%' AND nc_wrestler_name ILIKE '%Johnson%';
