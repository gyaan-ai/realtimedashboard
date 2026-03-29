-- URGENT: Move the latest match from Tye to Mac Johnson
-- This keeps happening because of a bug in the import system

DO $$
DECLARE
    mac_id UUID;
    tye_id UUID;
BEGIN
    -- Get IDs
    SELECT id INTO mac_id FROM nc_roster WHERE name ILIKE '%Mac Johnson%';
    SELECT id INTO tye_id FROM nc_roster WHERE name ILIKE '%Tye Johnson%';
    
    -- Move the most recent match from Tye to Mac
    UPDATE live_matches
    SET 
        nc_wrestler_name = 'Mac Johnson',
        nc_wrestler_id = mac_id
    WHERE nc_wrestler_id = tye_id
    AND created_at = (
        SELECT MAX(created_at) 
        FROM live_matches 
        WHERE nc_wrestler_id = tye_id
    );
    
    -- Recalculate Mac's record from his actual matches
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = mac_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = mac_id AND result = 'loss')
    WHERE id = mac_id;
    
    -- Ensure Tye stays at 0-0
    UPDATE nc_roster
    SET wins = 0, losses = 0
    WHERE id = tye_id;
END $$;

-- Verify
SELECT name, wins, losses FROM nc_roster WHERE name ILIKE '%Johnson%';
SELECT nc_wrestler_name, opponent_name, result FROM live_matches WHERE nc_wrestler_name ILIKE '%Johnson%' ORDER BY created_at;
