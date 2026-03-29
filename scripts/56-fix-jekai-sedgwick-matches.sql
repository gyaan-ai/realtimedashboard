-- Fix Jekai Sedgwick's matches - clear all and add correct 4 matches
-- Should be 2-2 (2 wins, 2 losses) at 126 lbs

-- Get Jekai's ID
DO $$
DECLARE
    jekai_id UUID;
BEGIN
    SELECT id INTO jekai_id FROM nc_roster WHERE name ILIKE '%Jekai%Sedgwick%';
    
    -- Delete all existing matches for Jekai
    DELETE FROM live_matches WHERE nc_wrestler_id = jekai_id;
    
    -- Add LOSS #1: Tech Fall to Emilio Albanese (3-19)
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class,
        status
    ) VALUES (
        jekai_id,
        'Jekai Sedgwick',
        'Emilio Albanese',
        'PA',
        'loss',
        'TF',
        3,
        19,
        '126',
        'completed'
    );
    
    -- Add WIN #1: Tech Fall over Brayden Bunting (17-2)
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class,
        status
    ) VALUES (
        jekai_id,
        'Jekai Sedgwick',
        'Brayden Bunting',
        'VA',
        'win',
        'TF',
        17,
        2,
        '126',
        'completed'
    );
    
    -- Add WIN #2: Decision over Cooper Carling (10-7)
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class,
        status
    ) VALUES (
        jekai_id,
        'Jekai Sedgwick',
        'Cooper Carling',
        'CA',
        'win',
        'DEC',
        10,
        7,
        '126',
        'completed'
    );
    
    -- Add LOSS #2: Tech Fall to Elijah Hattaway (0-17)
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class,
        status
    ) VALUES (
        jekai_id,
        'Jekai Sedgwick',
        'Elijah Hattaway',
        'GA',
        'loss',
        'TF',
        0,
        17,
        '126',
        'completed'
    );
    
    -- Update Jekai's record to 2-2
    UPDATE nc_roster
    SET wins = 2, losses = 2
    WHERE id = jekai_id;
    
    RAISE NOTICE 'Fixed Jekai Sedgwick: 2-2 record with 4 matches';
END $$;

-- Verify Jekai's record
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Jekai%Sedgwick%';

-- Verify Jekai's matches
SELECT nc_wrestler_name, opponent_name, result, win_type, nc_score, opponent_score
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jekai%Sedgwick%'
ORDER BY created_at;
