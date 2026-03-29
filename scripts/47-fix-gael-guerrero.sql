-- Fix Gael Guerrero's matches - should be 1-2, not 2-3
-- Delete all existing matches for Gael
DELETE FROM live_matches WHERE nc_wrestler_name ILIKE '%Gael%' AND nc_wrestler_name ILIKE '%Guerrero%';

-- Get Gael's ID
DO $$
DECLARE
    gael_id UUID;
BEGIN
    SELECT id INTO gael_id FROM nc_roster WHERE name ILIKE '%Gael%' AND name ILIKE '%Guerrero%';
    
    -- Insert the 3 correct matches
    -- Match 1: Loss by Tech Fall to Will Atkinson (15-0)
    INSERT INTO live_matches (
        nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
        result, win_type, nc_score, opponent_score, weight_class, created_at
    ) VALUES (
        gael_id, 'Gael Guerrero', 'Will Atkinson', 'AL',
        'loss', 'TF', 0, 15, '132', NOW()
    );
    
    -- Match 2: Win by Decision over Isaac Eidle (4-1)
    INSERT INTO live_matches (
        nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
        result, win_type, nc_score, opponent_score, weight_class, created_at
    ) VALUES (
        gael_id, 'Gael Guerrero', 'Isaac Eidle', 'PA',
        'win', 'DEC', 4, 1, '132', NOW()
    );
    
    -- Match 3: Loss by Fall to Liam Montgomery
    INSERT INTO live_matches (
        nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
        result, win_type, nc_score, opponent_score, weight_class, created_at
    ) VALUES (
        gael_id, 'Gael Guerrero', 'Liam Montgomery', 'OH',
        'loss', 'F', NULL, NULL, '132', NOW()
    );
    
    -- Update Gael's record to 1-2
    UPDATE nc_roster
    SET wins = 1, losses = 2
    WHERE id = gael_id;
    
    RAISE NOTICE 'Fixed Gael Guerrero: 1 win, 2 losses';
END $$;

-- Verify Gael's record
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Gael%' AND name ILIKE '%Guerrero%';

-- Verify Gael's matches
SELECT nc_wrestler_name, opponent_name, result, win_type, nc_score, opponent_score
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Gael%' AND nc_wrestler_name ILIKE '%Guerrero%'
ORDER BY created_at;
