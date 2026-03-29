DO $$
DECLARE
    alexander_id UUID;
BEGIN
    -- Get Alexander Moody's ID
    SELECT id INTO alexander_id 
    FROM nc_roster 
    WHERE name ILIKE '%Alexander%Moody%';
    
    -- Add first missing match: LOSS - TF to Blake Mauch, 16-0 at 4:30
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class
    ) VALUES (
        alexander_id,
        'Alexander Moody',
        'Blake Mauch',
        'UT',
        'loss',
        'TF',
        0,
        16,
        '113'
    );
    
    -- Add second missing match: LOSS - TF to Gabe Oberheim, 19-1 at 2:38
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class
    ) VALUES (
        alexander_id,
        'Alexander Moody',
        'Gabe Oberheim',
        'PA',
        'loss',
        'TF',
        1,
        19,
        '113'
    );
    
    -- Recalculate Alexander's record
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = alexander_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = alexander_id AND result = 'loss')
    WHERE id = alexander_id;
    
    RAISE NOTICE 'Added both Alexander Moody matches and updated record to 0-2';
END $$;

-- Verify Alexander's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Alexander%Moody%'
ORDER BY created_at;

-- Verify Alexander's record
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Alexander%Moody%';
