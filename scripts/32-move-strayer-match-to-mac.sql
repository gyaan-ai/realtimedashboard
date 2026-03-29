-- URGENT: Move Colin Strayer match from Tye to Mac Johnson

DO $$
DECLARE
    mac_id UUID;
    tye_id UUID;
BEGIN
    -- Get IDs
    SELECT id INTO mac_id FROM nc_roster WHERE name = 'Mac Johnson';
    SELECT id INTO tye_id FROM nc_roster WHERE name = 'Tye Johnson';
    
    -- Move the Colin Strayer match to Mac
    UPDATE live_matches
    SET 
        nc_wrestler_name = 'Mac Johnson',
        nc_wrestler_id = mac_id
    WHERE opponent_name ILIKE '%Strayer%'
    AND (nc_wrestler_name ILIKE '%Johnson%')
    AND created_at > NOW() - INTERVAL '5 minutes';
    
    -- Recalculate Mac's record from actual matches
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = mac_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = mac_id AND result = 'loss')
    WHERE id = mac_id;
    
    -- Ensure Tye stays 0-0
    UPDATE nc_roster
    SET wins = 0, losses = 0
    WHERE id = tye_id;
END $$;

-- Verify
SELECT name, wins, losses FROM nc_roster WHERE name ILIKE '%Johnson%' ORDER BY name;
SELECT nc_wrestler_name, opponent_name, result FROM live_matches WHERE nc_wrestler_name ILIKE '%Johnson%';
