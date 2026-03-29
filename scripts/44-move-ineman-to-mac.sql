-- Move Tyler Ineman match from Tye to Mac Johnson
-- Mac should be 2-1 (wins: Strayer, Ineman; loss: Boni)
-- Tye should be 0-0 (hasn't wrestled)

DO $$
DECLARE
    mac_id UUID;
    tye_id UUID;
BEGIN
    -- Get IDs
    SELECT id INTO mac_id FROM nc_roster WHERE name ILIKE '%Mac Johnson%';
    SELECT id INTO tye_id FROM nc_roster WHERE name ILIKE '%Tye Johnson%';
    
    -- Move Tyler Ineman match to Mac
    UPDATE live_matches
    SET 
        nc_wrestler_name = 'Mac Johnson',
        nc_wrestler_id = mac_id
    WHERE opponent_name ILIKE '%Tyler Ineman%'
    AND nc_wrestler_name ILIKE '%Johnson%';
    
    -- Update Mac's record to 2-1
    UPDATE nc_roster
    SET wins = 2, losses = 1
    WHERE id = mac_id;
    
    -- Update Tye's record to 0-0
    UPDATE nc_roster
    SET wins = 0, losses = 0
    WHERE id = tye_id;
    
    RAISE NOTICE 'Moved Ineman match to Mac. Mac: 2-1, Tye: 0-0';
END $$;

-- Verify
SELECT nc_wrestler_name, opponent_name, result 
FROM live_matches 
WHERE nc_wrestler_name ILIKE '%Johnson%'
ORDER BY nc_wrestler_name, created_at;

SELECT name, wins, losses 
FROM nc_roster 
WHERE name ILIKE '%Johnson%'
ORDER BY name;
